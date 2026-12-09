"""Layer 4: UI PPU hardware invariants and visual regression suite."""
import os
import subprocess
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tests.harness import vwf as harness_vwf  # noqa: E402
from tests.harness.labels import rom_is_localized, rom_under_test  # noqa: E402
from tests.harness.mesen_runner import MesenBatchRunner  # noqa: E402
from tests.ui import ppu_checks  # noqa: E402
from tests.ui.screens import UI_OUT_DIR, build_ui_jobs  # noqa: E402


class TestUIScreens(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rom_path = rom_under_test()
        cls.localized = rom_is_localized(rom_path)
        with open(rom_path, 'rb') as f:
            cls.rom_bytes = f.read()
        cls.runner = MesenBatchRunner(rom_path)
        only = os.environ.get('FE4_UI_ONLY') or None
        jobs = build_ui_jobs(cls.runner.labels, only_filter=only)
        cls.results = cls.runner.run(jobs, timeout=180) if jobs else {}

        os.makedirs(UI_OUT_DIR, exist_ok=True)
        lines = []
        for name, res in cls.results.items():
            if 'shot' in res.shots:
                with open(os.path.join(UI_OUT_DIR, f'{name}.png'), 'wb') as f:
                    f.write(res.shots['shot'])
            for ext in ('vram', 'cgram', 'oam'):
                if ext in res.reads:
                    with open(os.path.join(UI_OUT_DIR, f'{name}.{ext}'), 'wb') as f:
                        f.write(res.reads[ext])
            if 'regs' in res.regs:
                r = res.regs['regs']
                lines.append(
                    f'{name} BGMODE={r["BGMODE"]:02X} BG12NBA={r["BG12NBA"]:02X} '
                    f'BG34NBA={r["BG34NBA"]:02X} BG3SC={r["BG3SC"]:02X}'
                )
        if lines:
            with open(os.path.join(UI_OUT_DIR, 'screens.txt'), 'w', encoding='utf-8') as f:
                f.write('\n'.join(lines) + '\n')

        baseline_dir = os.path.join(ROOT, '.build', 'tests', 'ui_baseline')
        if os.path.isdir(baseline_dir) and lines:
            subprocess.run(
                [sys.executable, os.path.join(ROOT, 'tools', 'screen_compare.py'),
                 'mosaic', baseline_dir, UI_OUT_DIR, os.path.join(UI_OUT_DIR, 'mosaic.png')],
                cwd=ROOT,
                check=False,
            )

    def test_every_screen_captured(self):
        # A job whose call timed out stops early; the checks below skip screens without a capture.
        for name, res in self.results.items():
            self.assertEqual(res.aborted, '', f'{name}: call {res.aborted!r} timed out; screen not captured')
            self.assertIn('shot', res.shots, f'{name}: no screenshot')

    def test_bg_palette0_intact_on_map_screens(self):
        if 'map_unit_window' not in self.results or 'battle_forecast' not in self.results:
            self.skipTest('map_unit_window / battle_forecast not captured')
        ref = self.results['map_unit_window'].reads['cgram']
        fc = self.results['battle_forecast'].reads['cgram']
        err = ppu_checks.check_bg_palette0_intact(fc, ref)
        self.assertIsNone(err, err)

    def test_no_japanese_bg3_tiles(self):
        if not self.localized:
            self.skipTest('jpn ROM: Japanese text is expected')
        for name in ('status_screen', 'status_screen_item_popup', 'map_weapon_stats', 'map_weapon_desc_peek', 'battle_forecast', 'castle_shop_details', 'castle_shop_weapon_desc', 'castle_unit_switch_clean'):
            if name not in self.results:
                continue
            res = self.results[name]
            err = ppu_checks.check_no_japanese_bg3_tiles(res.reads['vram'], res.regs['regs'])
            self.assertIsNone(err, f'{name}: {err}')

    def test_oam_sprites_present(self):
        for name in ('status_screen', 'map_weapon_stats', 'battle_forecast', 'castle_courtyard'):
            if name not in self.results:
                continue
            res = self.results[name]
            vis, err = ppu_checks.check_sprites_on_screen(res.reads['oam'], min_visible=2)
            self.assertIsNone(err, f'{name}: {err} (visible={vis})')

    def test_hdma_channels_valid(self):
        checked = 0
        for name, res in self.results.items():
            if 'hdma' not in res.reads:
                continue
            checked += 1
            err = ppu_checks.check_hdma_channels_valid(res.reads['hdma'], self.rom_bytes)
            self.assertIsNone(err, f'{name}: {err}')
            if name == 'village_raid_fire':
                chans = ppu_checks.parse_active_hdma_channels(res.reads['hdma'])
                self.assertGreaterEqual(len(chans), 5, f'Expected >= 5 active HDMA channels, got {len(chans)}')
                bbads = {c['bbad'] for c in chans}
                self.assertTrue({0x08, 0x0F, 0x23, 0x28, 0x30}.issubset(bbads), f'Missing fire HDMA regs in {bbads}')
        if checked == 0:
            self.skipTest('No HDMA captures available')

    def test_no_duplicate_vwf_tiles(self):
        if not self.localized:
            self.skipTest('jpn ROM has no VWF slots')
        checked = 0
        screen_vwf = {
            'status_screen': 'StatusScreen',
            'status_screen_item_popup': 'StatusScreen',
            'castle_shop_details': 'CastleFacility',
            'castle_shop_weapon_desc': 'CastleFacility',
        }
        for name, res in self.results.items():
            if 'vram' not in res.reads or 'regs' not in res.regs:
                continue
            checked += 1
            self.assertEqual(res.vwf_collisions, [], f'{name}: live VWF collisions: {res.vwf_collisions}')
            tiles = set(harness_vwf.screen_allocated_tiles(screen_vwf[name])) if name in screen_vwf else None
            err = ppu_checks.check_no_duplicate_vwf_tiles(res.reads['vram'], res.regs['regs'], vwf_tiles=tiles)
            self.assertIsNone(err, f'{name}: {err}')
            if name == 'all_units_animation_menu':
                vwf = ppu_checks.vwf_allocated_tiles()
                ents = ppu_checks.bg3_tilemap_entries(res.reads['vram'], res.regs['regs'])
                row16 = [ents[16 * 32 + c] & 0x3FF for c in range(13, 19)]
                self.assertTrue(all(t in vwf for t in row16), f'All Units row clipped at cols 13..18: {row16}')
        if checked == 0:
            self.skipTest('No VRAM captures available')


if __name__ == '__main__':
    unittest.main()
