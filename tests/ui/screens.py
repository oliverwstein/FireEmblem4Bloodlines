"""Screen and dirty-cell transition capture specs for Layer 4 UI verification."""
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tests.harness.mesen_runner import JobBuilder  # noqa: E402

UI_OUT_DIR = os.path.join(ROOT, '.build', 'tests', 'ui_out')


def build_ui_jobs(labels, only_filter=None):
    """Return list of JobBuilders capturing PNG, VRAM, CGRAM, OAM, and PPU regs."""
    specs = []

    def _want(name):
        return not only_filter or only_filter.lower() in name.lower()

    def _finish(j):
        j.read_regs('regs')
        j.read('vram', 0, 0x10000, mem='vram')
        j.read('cgram', 0, 0x200, mem='cgram')
        j.read('oam', 0, 0x220, mem='oam')
        j.shot('shot')
        specs.append(j)

    def _brigand_by_sigurd(j):
        # Sigurd (slot 71, 0x8E) is at (60, 13); place Brigand (slot 46, 0x5C) at (60, 12).
        j.poke_word(labels['aDeploymentTable:_XTilePosition'] + 0x5C, 60)
        j.poke_word(labels['aDeploymentTable:_YTilePosition'] + 0x5C, 12)
        j.poke_word(labels['aDeploymentTable:_XPixelPosition'] + 0x5C, 60 * 16)
        j.poke_word(labels['aDeploymentTable:_YPixelPosition'] + 0x5C, 12 * 16)

    def _castle_units(j):
        j.call('put_arden', 'rlSetUnitResidingInCastle', a=0, x=0x88, ps=0x00)
        j.call('put_alec', 'rlSetUnitResidingInCastle', a=0, x=0x8A, ps=0x00)

    if _want('map_unit_window'):
        j = JobBuilder('map_unit_window', labels)
        j.run_frames(150, inputs=[(40, 'right'), (70, 'left')])
        _finish(j)

    if _want('status_screen'):
        j = JobBuilder('status_screen', labels)
        j.run_frames(150, inputs=[(40, 'x')])
        _finish(j)

    if _want('map_weapon_stats'):
        j = JobBuilder('map_weapon_stats', labels)
        _brigand_by_sigurd(j)
        j.run_frames(170, inputs=[(40, 'a'), (80, 'a'), (120, 'a')])
        _finish(j)

    if _want('battle_forecast'):
        j = JobBuilder('battle_forecast', labels)
        _brigand_by_sigurd(j)
        j.run_frames(220, inputs=[(40, 'a'), (80, 'a'), (120, 'a'), (160, 'a')])
        _finish(j)

    if _want('castle_courtyard'):
        j = JobBuilder('castle_courtyard', labels)
        _castle_units(j)
        j.run_frames(290, inputs=[(40, 'l'), (85, 'a')])
        _finish(j)

    if _want('castle_shop_details'):
        j = JobBuilder('castle_shop_details', labels)
        _castle_units(j)
        j.run_frames(520, inputs=[(40, 'l'), (85, 'a'), (290, 'r'), (320, 'a'), (360, 'a'), (410, 'a'), (460, 'a')])
        _finish(j)

    if _want('castle_unit_switch_clean'):
        j = JobBuilder('castle_unit_switch_clean', labels)
        _castle_units(j)
        j.run_frames(610, inputs=[(40, 'l'), (85, 'a'), (290, 'r'), (320, 'a'), (360, 'a'), (410, 'a'), (460, 'a'), (520, 'r'), (560, 'l')])
        _finish(j)

    return specs
