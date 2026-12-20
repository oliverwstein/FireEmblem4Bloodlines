"""Layer 2: the save extension block (mod/save_extension.asm) in SRAM's second page.

Each job starts on the idle Prologue map, fills aModSaveData with PATTERN and
saves to slot 1 through the map menu, as a player would. Most then change
something, overwrite aModSaveData, reset and load slot 1 from the title, and
read aModSaveData back. (Calling rlSaveToSaveSlot or rlLoadFromSaveSlot
straight from the harness stops on a brk in the vanilla code too, so the menus
are used.) Each job fills SRAM's second page with noise first, as an
unwritten chip or an 8 KB .srm powers up.
"""
import os
import struct
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tests.harness.labels import rom_under_test  # noqa: E402
from tests.harness.mesen_runner import JobBuilder, MesenBatchRunner  # noqa: E402

DATA_SIZE = 1024            # MOD_SAVE_DATA_SIZE
MAGIC, VERSION = 0xB10D, 1  # MOD_SAVE_MAGIC, MOD_SAVE_VERSION
SLOT = 0x800                # a slot's size, and its block's
PAGE1 = 0x2000              # the extension page's SRAM offset ($B16000)
SLOT_CHECKSUM = 0x7BE       # structSaveDataEntry.Checksum

PATTERN = bytes((i * 7 + 3) & 0xFF for i in range(DATA_SIZE))
PATTERN2 = bytes(b ^ 0x5A for b in PATTERN)
NOISE = bytes((i * 37 + 11) & 0xFF for i in range(SLOT))


def _hold(f0, button, n):
    return [(f0 + 2 * i, button) for i in range(n)]


# tools/mesen_save_test.py's timings. The save menu takes held buttons.
SAVE = ([(10, 'select'), (80, 'down'), (95, 'down'), (110, 'down'), (125, 'down'), (140, 'down'), (160, 'a')]
        + _hold(380, 'a', 8) + _hold(480, 'a', 8))
SAVE_FRAMES = 640
SAVE_SLOT4 = ([(10, 'select'), (80, 'down'), (95, 'down'), (110, 'down'), (125, 'down'), (140, 'down'), (160, 'a'),
               (380, 'down'), (400, 'down'), (420, 'down')]
              + _hold(460, 'a', 8) + _hold(560, 'a', 8))
SAVE_SLOT4_FRAMES = 720
LOAD = [(10, 'reset')] + [(60 + 120 * i, 'start') for i in range(4)] + _hold(660, 'a', 8) + _hold(860, 'a', 8)
LOAD_FRAMES = 1560


def _saved(job_id, L, pattern=PATTERN, save_inputs=SAVE, save_frames=SAVE_FRAMES):
    j = JobBuilder(job_id, L)
    for s in range(4):
        j.poke_bytes(PAGE1 + s * SLOT, NOISE, mem='sram')
    j.poke_bytes('aModSaveData', pattern)
    j.run_frames(save_frames, inputs=save_inputs)
    j.read('saved', 0, 0x4000, mem='sram')
    return j


def _loaded(j):
    j.poke_bytes('aModSaveData', b'\xA5' * DATA_SIZE)
    j.run_frames(LOAD_FRAMES, inputs=LOAD)
    j.read('chapter', 'wCurrentChapter', 1)
    j.read('loaded', 'aModSaveData', DATA_SIZE)
    return j


class TestSaveExtension(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.runner = MesenBatchRunner(rom_under_test())
        L = cls.runner.labels
        jobs = [
            JobBuilder('new_game', L).read('data', 'aModSaveData', DATA_SIZE),
            _loaded(_saved('roundtrip', L)),
            _loaded(_saved('bad_data', L).poke_byte(PAGE1 + 8 + 100, PATTERN[100] ^ 0xFF, mem='sram')),
            # A slot saved again by another ROM, or erased, has another checksum.
            _loaded(_saved('bad_link', L).poke_word(PAGE1 + 4, 0, mem='sram')),
            _loaded(_saved('bad_version', L).poke_word(PAGE1 + 2, VERSION + 1, mem='sram')),
            _loaded(_saved('bad_magic', L).poke_word(PAGE1, 0, mem='sram')),
            # Completing the game rewrites the slot's checksum; the block must follow it...
            _loaded(_saved('completed', L)
                    .call('complete', 'rlSetSaveSlotCompletionFlag', ps=0x00, max_frames=60)
                    .read('after', 0, 0x4000, mem='sram')),
            # ...but an invalid block must stay invalid.
            (_saved('completed_invalid', L)
             .poke_word(PAGE1, 0, mem='sram')
             .call('complete', 'rlSetSaveSlotCompletionFlag', ps=0x00, max_frames=60)
             .read('after', 0, 0x4000, mem='sram')),
            # Slot 4 ($B17800): non-zero slot offset and top of the 16 KB window.
            _loaded(_saved('slot4', L, save_inputs=SAVE_SLOT4, save_frames=SAVE_SLOT4_FRAMES)),
            # Overwriting an already-valid slot replaces its extension data cleanly.
            _loaded(_saved('overwrite', L)
                    .poke_bytes('aModSaveData', PATTERN2)
                    .run_frames(SAVE_FRAMES, inputs=SAVE)
                    .read('overwritten', 0, 0x4000, mem='sram')),
        ]
        # Chunk into batches of 4: Mesen's test runner stops a run after 100 seconds,
        # and the first run of a new ROM also plays the boot.
        cls.res = {}
        for i in range(0, len(jobs), 4):
            cls.res.update(cls.runner.run(jobs[i:i + 4], timeout=300))

    def _ok(self, name):
        r = self.res[name]
        self.assertEqual(r.aborted, '', f'{name}: aborted at {r.aborted}')
        for call in r.calls.values():
            self.assertFalse(call.timed_out, f'{name}: {call.name} timed out')
            self.assertEqual(call.sp_delta, 0, f'{name}: {call.name} left the stack off by {call.sp_delta}')
        if 'loaded' in r.reads:
            self.assertEqual(r.reads['chapter'], b'\x00', f'{name}: the load did not reach the Prologue')
        return r

    @staticmethod
    def _word(b, off):
        return struct.unpack_from('<H', b, off)[0]

    def test_new_game_is_zero(self):
        self.assertEqual(self._ok('new_game').reads['data'], bytes(DATA_SIZE),
                         'aModSaveData is not zero on the Prologue map after a new game: something writes it')

    def test_block_written(self):
        sram = self._ok('roundtrip').reads['saved']
        self.assertEqual(self._word(sram, PAGE1), MAGIC)
        self.assertEqual(self._word(sram, PAGE1 + 2), VERSION)
        self.assertEqual(self._word(sram, PAGE1 + 4), self._word(sram, SLOT_CHECKSUM),
                         'SlotChecksum is not the vanilla slot\'s checksum')
        data = sram[PAGE1 + 8:PAGE1 + 8 + DATA_SIZE]
        self.assertEqual(data, PATTERN, 'the block does not hold aModSaveData: the menus changed it, or the copy failed')
        total = sum(struct.unpack(f'<{DATA_SIZE // 2}H', data)) & 0xFFFF
        self.assertEqual(self._word(sram, PAGE1 + 6), total ^ 0xFFFF)
        self.assertEqual(sram[PAGE1 + 8 + DATA_SIZE:PAGE1 + SLOT], NOISE[8 + DATA_SIZE:],
                         'the block\'s unused tail was written')
        for s in (1, 2, 3):
            self.assertEqual(sram[PAGE1 + s * SLOT:PAGE1 + (s + 1) * SLOT], NOISE,
                             f'saving slot 1 wrote block {s + 1}')

    def test_roundtrip(self):
        self.assertEqual(self._ok('roundtrip').reads['loaded'], PATTERN)

    def test_invalid_blocks_load_as_zero(self):
        for name in ('bad_data', 'bad_link', 'bad_version', 'bad_magic'):
            with self.subTest(name):
                self.assertEqual(self._ok(name).reads['loaded'], bytes(DATA_SIZE))

    def test_completion_keeps_block(self):
        r = self._ok('completed')
        before, after = r.reads['saved'], r.reads['after']
        self.assertEqual(after[0] & 0x80, 0x80, 'the completion flag was not set (test setup)')
        self.assertEqual(self._word(after, SLOT_CHECKSUM), (self._word(before, SLOT_CHECKSUM) + 0x80) & 0xFFFF)
        self.assertEqual(self._word(after, PAGE1 + 4), self._word(after, SLOT_CHECKSUM))
        self.assertEqual(r.reads['loaded'], PATTERN)

    def test_completion_leaves_invalid_block(self):
        r = self._ok('completed_invalid')
        before, after = r.reads['saved'], r.reads['after']
        self.assertEqual(after[0] & 0x80, 0x80, 'the completion flag was not set (test setup)')
        self.assertEqual(self._word(after, PAGE1 + 4), self._word(before, PAGE1 + 4))

    def test_slot4_roundtrip(self):
        r = self._ok('slot4')
        sram = r.reads['saved']
        off = PAGE1 + 3 * SLOT
        self.assertEqual(self._word(sram, off), MAGIC)
        self.assertEqual(self._word(sram, off + 2), VERSION)
        self.assertEqual(self._word(sram, off + 4), self._word(sram, 3 * SLOT + SLOT_CHECKSUM))
        data = sram[off + 8:off + 8 + DATA_SIZE]
        self.assertEqual(data, PATTERN)
        total = sum(struct.unpack(f'<{DATA_SIZE // 2}H', data)) & 0xFFFF
        self.assertEqual(self._word(sram, off + 6), total ^ 0xFFFF)
        for s in (0, 1, 2):
            self.assertEqual(sram[PAGE1 + s * SLOT:PAGE1 + (s + 1) * SLOT], NOISE,
                             f'saving slot 4 wrote block {s + 1}')
        self.assertEqual(r.reads['loaded'], PATTERN)

    def test_overwrite_valid_slot(self):
        r = self._ok('overwrite')
        sram = r.reads['overwritten']
        self.assertEqual(sram[PAGE1 + 8:PAGE1 + 8 + DATA_SIZE], PATTERN2)
        self.assertEqual(r.reads['loaded'], PATTERN2)


if __name__ == '__main__':
    unittest.main()
