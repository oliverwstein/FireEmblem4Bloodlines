"""Layer 2: 65816 mechanical & combat unit tests using the Mesen 2 Lua RPC harness."""
import os
import struct
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tests.harness.fe4_structs import (  # noqa: E402
    CHARACTERS,
    CHAR_RAM_CONSTANT,
    CHAR_RAM_EXTENDED,
    CHAR_RAM_PERSONAL,
    CONST_HOLY_BLOOD1,
    CONST_SKILLS1,
    CONST_SKILLS2,
    CONST_SKILLS3,
    EXT_CLASS,
    EXT_RES,
    ITEMS,
    PERS_CURRENT_HP,
    PERS_STATUS,
    SKILLS,
    decode_battle_rounds,
)
from tests.harness.labels import cpu_to_rom_offset, rom_under_test  # noqa: E402
from tests.harness.mesen_runner import JobBuilder, MesenBatchRunner  # noqa: E402

# Prologue idle-map live deployment slots (verified against boot savestate):
SIGURD_DEPLOY = 0x8E    # slot 71, Chalphy
SIGURD_RAM = 0x29D4
NAOISE_DEPLOY = 0x8C    # slot 70
NAOISE_RAM = 0x29BB
BRIGAND_DEPLOY = 0x5C   # slot 46, pos=(47, 11)
BRIGAND_RAM = 0x2970

# Units whose skills a test changes get a patched copy of their constant data in WRAM
# (their ConstantData pointer is pointed at it). The copies go in aAITargetList, which
# only enemy-phase AI fills; the forecast and rounds calls watch the copies so a test
# fails if player-phase battle code ever writes there.
SCRATCH_SLOT = 0x20  # one structCharacterConstantData copy (22 bytes) per slot
SCRATCH_SIZE = 2 * SCRATCH_SLOT

ITEM_SLEEP_SWORD = 12
ITEM_EARTH_SWORD = 16
ITEM_ARMORSLAYER = 23
ITEM_NOSFERATU = 78
ITEM_HEL = 83


def _scratch_base(labels):
    return labels['wAITargetCounter'] + 2  # aAITargetList: a .brept, so it has no label


def _scratch_watch(labels):
    return (_scratch_base(labels), _scratch_base(labels) + SCRATCH_SIZE - 1)


def _set_unit_skills(j, ram_ptr, scratch_slot, base_const_bytes, *, s1=0, s2=0, s3=0, hb1=None):
    scratch_addr = _scratch_base(j.labels) + scratch_slot * SCRATCH_SLOT
    buf = bytearray(base_const_bytes)
    buf[CONST_SKILLS1] = s1
    buf[CONST_SKILLS2] = s2
    buf[CONST_SKILLS3] = s3
    if hb1 is not None:
        struct.pack_into('<H', buf, CONST_HOLY_BLOOD1, hb1)
    j.poke_bytes(scratch_addr, bytes(buf))
    j.poke_bytes(ram_ptr + CHAR_RAM_CONSTANT, scratch_addr.to_bytes(3, 'little'))


def _combat_setup_job(job_id, labels, *, rns=None, defender_deploy=BRIGAND_DEPLOY, pre_pokes=None):
    """Return a JobBuilder with Sigurd placed adjacent to defender and RNs seeded."""
    j = JobBuilder(job_id, labels)
    # Move Sigurd to (47, 12) adjacent to Brigand at (47, 11); if defender is Naoise, put Naoise at (47, 11) as enemy.
    j.poke_word(labels['aDeploymentTable:_XTilePosition'] + SIGURD_DEPLOY, 47)
    j.poke_word(labels['aDeploymentTable:_YTilePosition'] + SIGURD_DEPLOY, 12)
    if defender_deploy == NAOISE_DEPLOY:
        j.poke_word(labels['aDeploymentTable:_XTilePosition'] + NAOISE_DEPLOY, 47)
        j.poke_word(labels['aDeploymentTable:_YTilePosition'] + NAOISE_DEPLOY, 11)
        j.poke_word(labels['aDeploymentTable:_State'] + NAOISE_DEPLOY, 0x0081)  # Alive | AllegianceEnemy
    if pre_pokes:
        pre_pokes(j)
    j.poke_word('wSelectedInventorySlot', 1)
    # rlGetRandomNumber returns (entry - 1), so 1 -> 0 (guaranteed hit/proc), 100 -> 99.
    j.set_rns(rns if rns is not None else [1] * 55)
    j.poke_word('wR0', SIGURD_DEPLOY)
    j.poke_word('wR1', defender_deploy)
    j.poke_word('wR2', 0)
    j.poke_word('wR3', 0)
    j.call('forecast', 'rlActionStructGetBattleStats', ps=0x00, watch_writes=_scratch_watch(labels))
    return j


def _run_rounds(j, labels, name='rounds'):
    j.poke_byte('wBattleType', 0)
    j.poke_word('wActiveUnitDeploymentOffset', SIGURD_DEPLOY)
    j.poke_word('wSelectedUnitDataRAMPointer', SIGURD_RAM)
    j.call(name, 'rlActionStructBuildBattleRounds', ps=0x00, stop_at='rlActionStructBuildBattleRounds:_NoSpecialCrit',
           max_frames=30, watch_writes=_scratch_watch(labels))
    j.read('rounds_raw', 'aBattleRoundsData', 164)
    j.read('unit1', 'aActionStructUnit1', 64)
    j.read('unit2', 'aActionStructUnit2', 64)
    j.read('crit_type', 'wBattleCriticalType', 2)
    return j


class TestFaithfulMechanics(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.runner = MesenBatchRunner(rom_under_test())
        L = cls.runner.labels
        with open(cls.runner.rom_path, 'rb') as f:
            rom = f.read()

        probe = (
            JobBuilder('probe', L)
            .read('sigurd_ram', SIGURD_RAM, 19)
            .read('naoise_ram', NAOISE_RAM, 19)
            .read('brigand_ram', BRIGAND_RAM, 19)
            .read('ram_ptrs', 'aDeploymentTable:_UnitRAMPointer', 0x90)
            .read('xs', 'aDeploymentTable:_XTilePosition', 0x90)
            .read('ys', 'aDeploymentTable:_YTilePosition', 0x90)
        )
        pres = cls.runner.run([probe])['probe']
        cls._check_boot_units(pres, L)
        sigurd_pers = struct.unpack_from('<H', pres.reads['sigurd_ram'], CHAR_RAM_PERSONAL)[0]
        sigurd_const = int.from_bytes(pres.reads['sigurd_ram'][CHAR_RAM_CONSTANT:CHAR_RAM_CONSTANT + 3], 'little')
        naoise_pers = struct.unpack_from('<H', pres.reads['naoise_ram'], CHAR_RAM_PERSONAL)[0]
        naoise_ext = struct.unpack_from('<H', pres.reads['naoise_ram'], CHAR_RAM_EXTENDED)[0]
        naoise_const = int.from_bytes(pres.reads['naoise_ram'][CHAR_RAM_CONSTANT:CHAR_RAM_CONSTANT + 3], 'little')
        brigand_pers = struct.unpack_from('<H', pres.reads['brigand_ram'], CHAR_RAM_PERSONAL)[0]

        sigurd_const_off = cpu_to_rom_offset(sigurd_const, len(rom))
        sigurd_const_bytes = bytes(rom[sigurd_const_off:sigurd_const_off + 22])
        naoise_const_off = cpu_to_rom_offset(naoise_const, len(rom))
        naoise_const_bytes = bytes(rom[naoise_const_off:naoise_const_off + 22])

        jobs = []

        # 1. rlInitRNArray ABI & seeding (16-bit vs 8-bit, different frame counters).
        jobs.append(
            JobBuilder('rn_init_16', L)
            .poke_byte('bFrameCounterByOnes', 0x05)
            .call('init', 'rlInitRNArray', ps=0x00)
            .read('rn', 'aRNArray', 16)
        )
        jobs.append(
            JobBuilder('rn_init_8', L)
            .poke_byte('bFrameCounterByOnes', 0x05)
            .call('init', 'rlInitRNArray', ps=0x30)
            .read('rn', 'aRNArray', 16)
        )
        jobs.append(
            JobBuilder('rn_init_seed2', L)
            .poke_byte('bFrameCounterByOnes', 0x17)
            .call('init', 'rlInitRNArray', ps=0x00)
            .read('rn', 'aRNArray', 16)
        )

        # 2. rlGetItemEffectiveness & rlGetClassWeakness flag preservation.
        armorslayer_ptr = L['aItemData:ArmorslayerItemDataEntry'] & 0xFFFF
        jobs.append(
            JobBuilder('eff_flags', L)
            .poke_word('wCurrentItemDataROMPointer', armorslayer_ptr)
            .call('item_eff', 'rlGetItemEffectiveness', ps=0x01)
            .poke_word('wSelectedUnitDataRAMPointer', SIGURD_RAM)
            .call('cls_weak', 'rlGetClassWeakness', ps=0x01)
        )

        # 3. Holy blood weapon rank: Minor Baldr + Major Odo (Sword B -> ★) on Naoise (Cavalier).
        j_hb = JobBuilder('holy_blood_rank', L)
        _set_unit_skills(j_hb, NAOISE_RAM, 1, naoise_const_bytes, hb1=0x0201)
        j_hb.poke_word('wSelectedUnitDataRAMPointer', NAOISE_RAM)
        j_hb.call('rank', 'rlGetSelectedUnitWeaponRank', a=ITEMS['WeaponTypeSword'], ps=0x00)
        jobs.append(j_hb)

        # 4. Baseline battle forecast (Sigurd vs Brigand).
        jobs.append(_combat_setup_job('forecast_base', L)
                    .read('weapon', 'aActionStructUnit1:WeaponID', 2)
                    .read('might', 'aActionStructUnit1:BattleMight', 2))

        # 5. Status sword at Res 29, 30, 31, 40 (using Naoise as defender for Res lookup).
        for res_val in (29, 30, 31, 40):
            def _prep_res(jb, rv=res_val):
                jb.poke_byte(naoise_ext + EXT_RES, rv)
                jb.poke_byte(naoise_pers + PERS_STATUS, 0)
                jb.poke_byte(naoise_pers + PERS_CURRENT_HP, 60)
            j = _combat_setup_job(f'status_res_{res_val}', L, rns=[1] * 55,
                                  defender_deploy=NAOISE_DEPLOY, pre_pokes=_prep_res)
            j.poke_word('aActionStructUnit1:WeaponID', ITEM_SLEEP_SWORD)
            j.poke_word('aActionStructUnit1:WeaponType', ITEMS['WeaponTypeSword'])
            j.poke_word('aActionStructUnit1:BattleHit', 100)
            j.poke_word('aActionStructUnit2:BattleAvoid', 0)
            j.poke_word('aActionStructUnit2:BattleDefense', 15)
            j.poke_word('aActionStructUnit2:WeaponID', 0xFFFF)
            j.poke_word('aActionStructUnit2:WeaponInventorySlot', 0xFFFF)
            _run_rounds(j, L)
            j.read('def_status', naoise_pers + PERS_STATUS, 1)
            jobs.append(j)

        # 6. Adept with negative Attack Speed (-25) must not hang.
        j = _combat_setup_job(
            'adept_neg_as', L, rns=[1] * 55,
            pre_pokes=lambda jb: _set_unit_skills(jb, SIGURD_RAM, 0, sigurd_const_bytes,
                                                  s1=CHARACTERS['UnitSkill1Adept']),
        )
        j.poke_word('aActionStructUnit1:BattleAttackSpeed', 0xFFE7)  # -25
        _run_rounds(j, L)
        jobs.append(j)

        # 7. Wrath HP threshold (20/40 vs 21/40) and mid-battle heal disabling Wrath.
        for label, hp_val in (('wrath_half', 20), ('wrath_above', 21)):
            j = _combat_setup_job(
                label, L, rns=[1, 100] * 25,
                pre_pokes=lambda jb, hp=hp_val: (
                    _set_unit_skills(jb, SIGURD_RAM, 0, sigurd_const_bytes,
                                     s1=CHARACTERS['UnitSkill1Wrath']),
                    jb.poke_byte(sigurd_pers + PERS_CURRENT_HP, hp),
                ),
            )
            j.poke_word('aActionStructUnit1:BattleCrit', 0)
            j.poke_word('aActionStructUnit1:CurrentHP', hp_val)
            j.poke_word('aActionStructUnit1:MaxHP', 40)
            _run_rounds(j, L)
            jobs.append(j)

        # Wrath + Sol + Pursuit: starts at 18/40, crits + heals above 20 on strike 1, strike 2 must NOT Wrath-crit.
        # With BattleCrit=0 and rns=[1]*55: Sol (RN=0) is guaranteed on strike 1, normal crit (0%) is impossible.
        j = _combat_setup_job(
            'wrath_heal_off', L, rns=[1] * 55,
            pre_pokes=lambda jb: (
                _set_unit_skills(jb, SIGURD_RAM, 0, sigurd_const_bytes,
                                 s1=CHARACTERS['UnitSkill1Wrath'] | CHARACTERS['UnitSkill1Pursuit'],
                                 s2=CHARACTERS['UnitSkill2Sol']),
                jb.poke_byte(sigurd_pers + PERS_CURRENT_HP, 18),
                jb.poke_byte(brigand_pers + PERS_CURRENT_HP, 60),
            ),
        )
        j.poke_word('aActionStructUnit1:BattleCrit', 0)
        j.poke_word('aActionStructUnit1:BattleHit', 100)
        j.poke_word('aActionStructUnit1:BattleMight', 12)
        j.poke_word('aActionStructUnit1:CurrentHP', 18)
        j.poke_word('aActionStructUnit1:MaxHP', 40)
        j.poke_word('aActionStructUnit2:CurrentHP', 60)
        j.poke_word('aActionStructUnit2:MaxHP', 60)
        j.poke_word('aActionStructUnit2:BattleDefense', 0)
        j.poke_word('aActionStructUnit2:BattleHit', 0)
        _run_rounds(j, L)
        jobs.append(j)

        # 8. Scripted crit flag ($8000 on wBattleCriticalType) must stay 0 for Wrath crit when not lover/sibling (type=0).
        j = _combat_setup_job(
            'wrath_no_scripted_crit', L, rns=[1, 100] * 25,
            pre_pokes=lambda jb: (
                _set_unit_skills(jb, SIGURD_RAM, 0, sigurd_const_bytes,
                                 s1=CHARACTERS['UnitSkill1Wrath']),
                jb.poke_byte(sigurd_pers + PERS_CURRENT_HP, 10),
            ),
        )
        j.poke_word('aActionStructUnit1:CurrentHP', 10)
        j.poke_word('aActionStructUnit1:MaxHP', 40)
        j.poke_word('wBattleCriticalType', 0)
        _run_rounds(j, L)
        jobs.append(j)

        # 9. Pavise blocks Nosferatu, Earth Sword, and Hel (using General Naoise, ClassID=26, as defender).
        for wname, wid in (('nosferatu', ITEM_NOSFERATU), ('earth_sword', ITEM_EARTH_SWORD), ('hel', ITEM_HEL)):
            j = _combat_setup_job(
                f'pavise_{wname}', L, rns=[1] * 55, defender_deploy=NAOISE_DEPLOY,
                pre_pokes=lambda jb: (
                    _set_unit_skills(jb, SIGURD_RAM, 0, sigurd_const_bytes),
                    _set_unit_skills(jb, NAOISE_RAM, 1, naoise_const_bytes),
                    jb.poke_byte(naoise_ext + EXT_CLASS, 26),  # General -> Pavise
                    jb.poke_byte(naoise_pers + PERS_CURRENT_HP, 40),
                ),
            )
            j.poke_word('aActionStructUnit1:WeaponID', wid)
            j.poke_word('aActionStructUnit1:BattleHit', 100)
            j.poke_word('aActionStructUnit2:BattleAvoid', 0)
            j.poke_word('aActionStructUnit2:CurrentHP', 40)
            j.poke_word('aActionStructUnit2:MaxHP', 40)
            _run_rounds(j, L)
            jobs.append(j)

        # 10. Sol healing capped at defender's remaining HP (5 HP).
        j = _combat_setup_job(
            'sol_cap', L, rns=[1] * 55,
            pre_pokes=lambda jb: (
                _set_unit_skills(jb, SIGURD_RAM, 0, sigurd_const_bytes,
                                 s2=CHARACTERS['UnitSkill2Sol']),
                jb.poke_byte(sigurd_pers + PERS_CURRENT_HP, 10),
                jb.poke_byte(brigand_pers + PERS_CURRENT_HP, 5),
            ),
        )
        j.poke_word('aActionStructUnit1:BattleMight', 40)
        j.poke_word('aActionStructUnit1:BattleHit', 100)
        j.poke_word('aActionStructUnit1:CurrentHP', 10)
        j.poke_word('aActionStructUnit1:MaxHP', 50)
        j.poke_word('aActionStructUnit2:CurrentHP', 5)
        j.poke_word('aActionStructUnit2:MaxHP', 40)
        j.poke_word('aActionStructUnit2:BattleDefense', 0)
        j.poke_word('aActionStructUnit2:BattleAvoid', 0)
        _run_rounds(j, L)
        j.read('atk_hp_after', sigurd_pers + PERS_CURRENT_HP, 1)
        jobs.append(j)

        # 11. Core skill transcripts: Vantage & Astra & Nihil.
        j = _combat_setup_job(
            'vantage_order', L, rns=[1] * 55, defender_deploy=NAOISE_DEPLOY,
            pre_pokes=lambda jb: (
                _set_unit_skills(jb, SIGURD_RAM, 0, sigurd_const_bytes),
                _set_unit_skills(jb, NAOISE_RAM, 1, naoise_const_bytes,
                                 s2=CHARACTERS['UnitSkill2Vantage']),
                jb.poke_byte(naoise_pers + PERS_CURRENT_HP, 10),
            ),
        )
        j.poke_word('aActionStructUnit2:CurrentHP', 10)
        j.poke_word('aActionStructUnit2:MaxHP', 40)
        _run_rounds(j, L)
        jobs.append(j)

        j = _combat_setup_job(
            'astra_5hits', L, rns=[1] * 55,
            pre_pokes=lambda jb: (
                _set_unit_skills(jb, SIGURD_RAM, 0, sigurd_const_bytes,
                                 s2=CHARACTERS['UnitSkill2Astra']),
                jb.poke_byte(brigand_pers + PERS_CURRENT_HP, 80),
            ),
        )
        j.poke_word('aActionStructUnit1:BattleMight', 6)
        j.poke_word('aActionStructUnit2:BattleDefense', 0)
        j.poke_word('aActionStructUnit2:CurrentHP', 80)
        j.poke_word('aActionStructUnit2:MaxHP', 80)
        _run_rounds(j, L)
        jobs.append(j)

        j = _combat_setup_job(
            'nihil_suppresses_wrath_crit', L, rns=[1] * 55, defender_deploy=NAOISE_DEPLOY,
            pre_pokes=lambda jb: (
                _set_unit_skills(jb, SIGURD_RAM, 0, sigurd_const_bytes,
                                 s1=CHARACTERS['UnitSkill1Wrath']),
                _set_unit_skills(jb, NAOISE_RAM, 1, naoise_const_bytes,
                                 s1=CHARACTERS['UnitSkill1Nihil']),
                jb.poke_byte(sigurd_pers + PERS_CURRENT_HP, 10),
                jb.poke_byte(naoise_pers + PERS_CURRENT_HP, 60),
            ),
        )
        j.poke_word('aActionStructUnit1:BattleCrit', 100)
        j.poke_word('aActionStructUnit1:BattleHit', 100)
        j.poke_word('aActionStructUnit1:CurrentHP', 10)
        j.poke_word('aActionStructUnit1:MaxHP', 40)
        j.poke_word('aActionStructUnit2:BattleDefense', 10)
        j.poke_word('aActionStructUnit2:BattleAvoid', 0)
        j.poke_word('aActionStructUnit2:WeaponID', 0xFFFF)
        j.poke_word('aActionStructUnit2:WeaponInventorySlot', 0xFFFF)
        _run_rounds(j, L)
        jobs.append(j)

        # 12. rlMapCanCycleTargetWeapon purity & range check (Sigurd has SteelSword + IronLance at range 1).
        jobs.append(
            JobBuilder('cycle_weapon_yes', L)
            .poke_word(L['aDeploymentTable:_XTilePosition'] + SIGURD_DEPLOY, 47)
            .poke_word(L['aDeploymentTable:_YTilePosition'] + SIGURD_DEPLOY, 12)
            .poke_word('wActiveUnitDeploymentOffset', SIGURD_DEPLOY)
            .poke_word('wMapTargetDeploymentOffset', BRIGAND_DEPLOY)
            .poke_word('wSelectedInventorySlot', 1)
            .call('can_cycle', 'rlMapCanCycleTargetWeapon', ps=0x00,
                  watch_writes=(L['wSelectedInventorySlot'], L['wSelectedInventorySlot'] + 1))
        )
        jobs.append(
            JobBuilder('cycle_weapon_no', L)
            .poke_word(L['aDeploymentTable:_XTilePosition'] + SIGURD_DEPLOY, 47)
            .poke_word(L['aDeploymentTable:_YTilePosition'] + SIGURD_DEPLOY, 13)
            .poke_word('wActiveUnitDeploymentOffset', SIGURD_DEPLOY)
            .poke_word('wMapTargetDeploymentOffset', BRIGAND_DEPLOY)
            .poke_word('wSelectedInventorySlot', 1)
            .call('can_cycle', 'rlMapCanCycleTargetWeapon', ps=0x00)
        )

        cls.res = cls.runner.run(jobs, timeout=60)

    @staticmethod
    def _check_boot_units(pres, L):
        """Every combat job assumes these slots and RAM pointers; stop if the boot state moved them."""
        def word(name, off):
            return struct.unpack_from('<H', pres.reads[name], off)[0]

        problems = []
        for who, deploy, ram in (('Sigurd', SIGURD_DEPLOY, SIGURD_RAM), ('Naoise', NAOISE_DEPLOY, NAOISE_RAM),
                                 ('Brigand', BRIGAND_DEPLOY, BRIGAND_RAM)):
            if word('ram_ptrs', deploy) != ram:
                problems.append(f'{who}: slot ${deploy:02X} unit RAM is ${word("ram_ptrs", deploy):04X}, not ${ram:04X}')
        for who, read in (('Sigurd', 'sigurd_ram'), ('Naoise', 'naoise_ram')):
            const = int.from_bytes(pres.reads[read][CHAR_RAM_CONSTANT:CHAR_RAM_CONSTANT + 3], 'little')
            want = L[f'aCharacterData:{who}CharacterDataEntry:CharacterID']
            if const != want:
                problems.append(f'{who}: constant data ${const:06X}, not ${want:06X}')
        if pres.reads['brigand_ram'][0] != CHARACTERS['UnitTypeEnemy']:
            problems.append(f'Brigand: unit type {pres.reads["brigand_ram"][0]}, not enemy')
        if (word('xs', BRIGAND_DEPLOY), word('ys', BRIGAND_DEPLOY)) != (47, 11):
            problems.append(f'Brigand: at ({word("xs", BRIGAND_DEPLOY)}, {word("ys", BRIGAND_DEPLOY)}), not (47, 11)')
        if problems:
            raise RuntimeError('Boot savestate does not match the units these tests assume '
                               '(update the *_DEPLOY/*_RAM constants):\n  ' + '\n  '.join(problems))

    def _battle(self, job_id):
        """The result of a _run_rounds job, after checking the rounds were fully built: the call
        stopped at _NoSpecialCrit instead of timing out (a hang leaves half-written rounds)."""
        res = self.res[job_id]
        c = res.calls['rounds']
        self.assertFalse(c.timed_out, f'{job_id}: rlActionStructBuildBattleRounds timed out at {c.pc}')
        self.assertTrue(c.stopped_at, f'{job_id}: rlActionStructBuildBattleRounds never reached _NoSpecialCrit')
        for call in ('forecast', 'rounds'):
            self.assertEqual(res.calls[call].watch_hits, [],
                             f'{job_id}: {call} wrote the scratch constant data in aAITargetList')
        return res

    def _rounds(self, job_id):
        return decode_battle_rounds(self._battle(job_id).reads['rounds_raw'])

    def test_init_rn_array_abi_and_seeding(self):
        c16 = self.res['rn_init_16'].calls['init']
        c8 = self.res['rn_init_8'].calls['init']
        self.assertFalse(c16.timed_out)
        self.assertEqual(c16.sp_delta, 0)
        self.assertEqual(c16.ps & 0x30, 0x00)
        self.assertEqual(c8.sp_delta, 0)
        self.assertEqual(c8.ps & 0x30, 0x30)
        self.assertEqual(self.res['rn_init_16'].reads['rn'], self.res['rn_init_8'].reads['rn'])
        self.assertNotEqual(self.res['rn_init_16'].reads['rn'], self.res['rn_init_seed2'].reads['rn'])

    def test_item_effectiveness_and_class_weakness_flags(self):
        ie = self.res['eff_flags'].calls['item_eff']
        cw = self.res['eff_flags'].calls['cls_weak']
        self.assertEqual(ie.sp_delta, 0)
        self.assertEqual(ie.ps & 0x01, 0x01)
        self.assertEqual(ie.a, ITEMS['ArmorEffectiveness'])
        self.assertEqual(cw.sp_delta, 0)
        self.assertEqual(cw.ps & 0x01, 0x01)
        self.assertEqual(cw.a, ITEMS['CavalierEffectiveness'])

    def test_holy_blood_weapon_rank_major_after_minor(self):
        c = self.res['holy_blood_rank'].calls['rank']
        self.assertEqual(c.sp_delta, 0)
        self.assertEqual(c.a, 0)  # WeaponRankA
        self.assertTrue(c.carry, 'Expected Carry set (★ rank) when Minor Baldr precedes Major Odo')

    def test_battle_forecast_stats_and_skills(self):
        c = self.res['forecast_base'].calls['forecast']
        self.assertEqual(c.sp_delta, 0)
        self.assertFalse(c.timed_out)
        reads = self.res['forecast_base'].reads
        self.assertEqual(struct.unpack('<H', reads['weapon'])[0], 1)  # SteelSword
        self.assertEqual(struct.unpack('<H', reads['might'])[0], 24)

    def test_status_sword_high_resistance_no_underflow(self):
        self.assertEqual(self._battle('status_res_29').reads['def_status'][0], CHARACTERS['StatusSleep'])
        for res_val in (30, 31, 40):
            self.assertEqual(
                self._battle(f'status_res_{res_val}').reads['def_status'][0],
                CHARACTERS['StatusHealthy'],
                f'Status sword erroneously inflicted at Res={res_val}',
            )

    def test_adept_negative_attack_speed_no_hang(self):
        entries = self._rounds('adept_neg_as')  # fails if the rounds hang
        self.assertEqual(entries[-1].kind, 'battle_end')

    def test_wrath_hp_threshold_and_midbattle_heal(self):
        e_half = self._rounds('wrath_half')
        e_above = self._rounds('wrath_above')
        s_half = [e for e in e_half if e.kind == 'strike' and e.attacker_side == 0]
        s_above = [e for e in e_above if e.kind == 'strike' and e.attacker_side == 0]
        self.assertTrue(s_half[0].is_crit, 'Wrath should crit at HP == MaxHP // 2')
        self.assertFalse(s_above[0].is_crit, 'Wrath should NOT crit at HP > MaxHP // 2')

        e_heal = self._rounds('wrath_heal_off')
        s_heal = [e for e in e_heal if e.kind == 'strike' and e.attacker_side == 0]
        self.assertGreaterEqual(len(s_heal), 2)
        self.assertTrue(s_heal[0].is_crit)
        self.assertFalse(s_heal[1].is_crit, 'Wrath should turn off after Sol heals HP above half')

    def test_scripted_crit_flag_isolated(self):
        crit_type = struct.unpack_from('<H', self._battle('wrath_no_scripted_crit').reads['crit_type'], 0)[0]
        self.assertEqual(crit_type & 0x8000, 0, 'Wrath crit must not set scripted crit bit $8000')

    def test_pavise_blocks_nosferatu_earth_sword_and_hel(self):
        for wname in ('nosferatu', 'earth_sword', 'hel'):
            entries = self._rounds(f'pavise_{wname}')
            self.assertTrue(
                any(e.kind == 'pavise' for e in entries),
                f'Pavise did not trigger against {wname}: {entries}',
            )

    def test_sol_heal_capped_at_defender_remaining_hp(self):
        hp_after = self._battle('sol_cap').reads['atk_hp_after'][0]
        self.assertEqual(hp_after, 15, f'Expected Sol to heal 5 (10->15), got HP={hp_after}')

    def test_core_skill_transcripts_vantage_astra(self):
        v_strikes = [e for e in self._rounds('vantage_order') if e.kind == 'strike']
        self.assertEqual(v_strikes[0].attacker_side, 1, 'Vantage defender should strike first')

        astra_entries = self._rounds('astra_5hits')
        self.assertTrue(any(e.kind == 'skill' and e.skill_id == SKILLS['SkillIDAstra'] for e in astra_entries))
        astra_strikes = [e for e in astra_entries if e.kind == 'strike' and e.attacker_side == 0]
        self.assertEqual(len(astra_strikes), 5)

        nihil_strikes = [e for e in self._rounds('nihil_suppresses_wrath_crit')
                         if e.kind == 'strike' and e.attacker_side == 0]
        self.assertGreaterEqual(len(nihil_strikes), 1)
        self.assertFalse(nihil_strikes[0].is_crit, 'Nihil on defender should suppress attacker Wrath/normal crit')

    def test_map_can_cycle_target_weapon_purity(self):
        c_yes = self.res['cycle_weapon_yes'].calls['can_cycle']
        c_no = self.res['cycle_weapon_no'].calls['can_cycle']
        self.assertEqual(c_yes.sp_delta, 0)
        self.assertTrue(c_yes.carry)
        self.assertEqual(c_yes.watch_hits, [], f'Unexpected side-effect writes: {c_yes.watch_hits}')
        self.assertEqual(c_no.sp_delta, 0)
        self.assertFalse(c_no.carry)


if __name__ == '__main__':
    unittest.main()
