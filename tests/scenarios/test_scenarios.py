"""Layer 3: End-to-end stateful gameplay scenarios in headless Mesen 2."""
import os
import struct
import subprocess
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tests.harness.labels import rom_under_test  # noqa: E402
from tests.harness.mesen_runner import JobBuilder, MesenBatchRunner  # noqa: E402


class TestScenarios(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rom = rom_under_test()
        cls.runner = MesenBatchRunner(cls.rom)
        L = cls.runner.labels

        jobs = []

        # 1. Danger zone: Select with the cursor on an enemy (the Brigand moved to (60, 12),
        #    just above Sigurd) toggles it; Select elsewhere opens the map menu instead.
        jobs.append(
            JobBuilder('danger_zone', L)
            .poke_word(L['aDeploymentTable:_XTilePosition'] + 0x5C, 60)
            .poke_word(L['aDeploymentTable:_YTilePosition'] + 0x5C, 12)
            .poke_word(L['aDeploymentTable:_XPixelPosition'] + 0x5C, 60 * 16)
            .poke_word(L['aDeploymentTable:_YPixelPosition'] + 0x5C, 12 * 16)
            .read('flags_before', 'wMapSystemFlags', 2)
            .run_frames(70, inputs=[(10, 'up'), (40, 'select')])
            .read('flags_on', 'wMapSystemFlags', 2)
            .run_frames(45, inputs=[(15, 'select')])
            .read('flags_off', 'wMapSystemFlags', 2)
        )
        jobs.append(
            JobBuilder('select_on_own_unit', L)
            .run_frames(80, inputs=[(20, 'select')])
            .read('flags', 'wMapSystemFlags', 2)
            .read('procs', 'aProcSystem:aHeaderTypeOffset', 32)
        )

        # 2. Battle forecast L/R weapon cycling (Sigurd at (60, 13) vs Brigand at (60, 12)).
        jobs.append(
            JobBuilder('forecast_lr', L)
            .poke_word(L['aDeploymentTable:_XTilePosition'] + 0x5C, 60)
            .poke_word(L['aDeploymentTable:_YTilePosition'] + 0x5C, 12)
            .poke_word(L['aDeploymentTable:_XPixelPosition'] + 0x5C, 60 * 16)
            .poke_word(L['aDeploymentTable:_YPixelPosition'] + 0x5C, 12 * 16)
            .run_frames(220, inputs=[(40, 'a'), (80, 'a'), (120, 'a'), (160, 'a')])
            .read('slot0', 'wSelectedInventorySlot', 2)
            .read('tgt0', 'wMapTargetDeploymentOffset', 2)
            .run_frames(30, inputs=[(5, 'r')])
            .read('slot1', 'wSelectedInventorySlot', 2)
            .read('tgt1', 'wMapTargetDeploymentOffset', 2)
            .run_frames(30, inputs=[(5, 'l')])
            .read('slot2', 'wSelectedInventorySlot', 2)
        )

        # 3. Castle courtyard L/R unit switch (Arden + Alec inside Chalphy Castle).
        jobs.append(
            JobBuilder('castle_lr', L)
            .call('put_arden', 'rlSetUnitResidingInCastle', a=0, x=0x88, ps=0x00)
            .call('put_alec', 'rlSetUnitResidingInCastle', a=0, x=0x8A, ps=0x00)
            .run_frames(320, inputs=[(40, 'l'), (85, 'a'), (290, 'r')])
            .read('u0', 'wCastleGridSlot', 2)
            .run_frames(30, inputs=[(5, 'r')])
            .read('u1', 'wCastleGridSlot', 2)
            .run_frames(30, inputs=[(5, 'l')])
            .read('u2', 'wCastleGridSlot', 2)
        )

        cls.res = cls.runner.run(jobs, timeout=120)

    def test_no_job_aborted(self):
        for name, r in self.res.items():
            self.assertEqual(r.aborted, '', f'{name}: call {r.aborted!r} timed out; the scenario did not run')

    def test_danger_zone_toggle(self):
        r = self.res['danger_zone']
        f_before = struct.unpack_from('<H', r.reads['flags_before'], 0)[0]
        f_on = struct.unpack_from('<H', r.reads['flags_on'], 0)[0]
        f_off = struct.unpack_from('<H', r.reads['flags_off'], 0)[0]
        self.assertEqual(f_before & 0x0100, 0)
        self.assertNotEqual(f_on & 0x0100, 0, 'Select on an enemy did not enable Danger Zone ($0100)')
        self.assertEqual(f_off & 0x0100, 0, 'Second Select on the enemy did not clear Danger Zone ($0100)')

    def test_select_off_enemy_opens_map_menu(self):
        r = self.res['select_on_own_unit']
        procs = struct.unpack('<16H', r.reads['procs'])
        self.assertIn(self.runner.labels['procMainMapMenu'] & 0xFFFF, procs, 'Select on Sigurd did not open the map menu')
        self.assertEqual(struct.unpack_from('<H', r.reads['flags'], 0)[0] & 0x0100, 0,
                         'Select on Sigurd turned on the danger zone')

    def test_forecast_lr_weapon_cycling(self):
        r = self.res['forecast_lr']
        slot0 = struct.unpack_from('<H', r.reads['slot0'], 0)[0]
        slot1 = struct.unpack_from('<H', r.reads['slot1'], 0)[0]
        slot2 = struct.unpack_from('<H', r.reads['slot2'], 0)[0]
        tgt0 = struct.unpack_from('<H', r.reads['tgt0'], 0)[0]
        tgt1 = struct.unpack_from('<H', r.reads['tgt1'], 0)[0]
        self.assertNotEqual(slot1, slot0, f'R on battle forecast did not cycle weapon slot (still {slot0})')
        self.assertEqual(tgt1, tgt0, 'R on battle forecast changed target deployment offset')
        self.assertEqual(slot2, slot0, 'L on battle forecast did not cycle back to original weapon slot')

    def test_castle_lr_unit_switch(self):
        r = self.res['castle_lr']
        u0 = struct.unpack_from('<H', r.reads['u0'], 0)[0]
        u1 = struct.unpack_from('<H', r.reads['u1'], 0)[0]
        u2 = struct.unpack_from('<H', r.reads['u2'], 0)[0]
        self.assertNotEqual(u0, 0)
        self.assertNotEqual(u1, u0, f'R in castle shop did not switch unit (still {u0:#06x})')
        self.assertEqual(u2, u0, 'L in castle shop did not switch back to original unit')

    def test_no_live_vwf_collisions(self):
        for name, r in self.res.items():
            self.assertEqual(r.vwf_collisions, [], f'{name}: live VWF collisions: {r.vwf_collisions}')

    def test_save_load_roundtrip(self):
        if os.environ.get('FE4_TEST_ALL') != '1':
            self.skipTest('Run with FE4_TEST_ALL=1 (or build.py test --all)')
        out_dir = os.path.join(ROOT, '.build', 'tests', 'save_test')
        res = subprocess.run(
            [sys.executable, os.path.join(ROOT, 'tools', 'mesen_save_test.py'), self.rom, out_dir],
            cwd=ROOT,
            capture_output=True,
            text=True,
        )
        self.assertEqual(res.returncode, 0, msg=res.stdout + res.stderr)


if __name__ == '__main__':
    unittest.main()
