"""Screen and dirty-cell transition capture specs for Layer 4 UI verification."""
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tests.harness.mesen_runner import JobBuilder  # noqa: E402

UI_OUT_DIR = os.path.join(ROOT, '.build', 'tests', 'ui_out')

# Every screen build_ui_jobs can capture (build.py matches `test --ui --only` against these).
SCREEN_NAMES = (
    'map_unit_window',
    'status_screen',
    'status_screen_item_popup',
    'map_weapon_stats',
    'map_weapon_desc_peek',
    'battle_forecast',
    'castle_courtyard',
    'castle_shop_details',
    'castle_shop_weapon_desc',
    'castle_unit_switch_clean',
    'village_raid_fire',
    'all_units_animation_menu',
)


def screens_matching(pattern):
    return [n for n in SCREEN_NAMES if pattern.lower() in n.lower()]


def build_ui_jobs(labels, only_filter=None):
    """Return list of JobBuilders capturing PNG, VRAM, CGRAM, OAM, and PPU regs."""
    specs = []

    def _want(name):
        assert name in SCREEN_NAMES, f'{name} missing from SCREEN_NAMES'
        return not only_filter or only_filter.lower() in name.lower()

    def _finish(j):
        j.read_regs('regs')
        j.read('vram', 0, 0x10000, mem='vram')
        j.read('cgram', 0, 0x200, mem='cgram')
        j.read('oam', 0, 0x220, mem='oam')
        j.read('hdma', labels['aHDMASystem'], 0xA8)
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
        j = JobBuilder('status_screen', labels, vwf_screen='StatusScreen')
        j.run_frames(150, inputs=[(40, 'x')])
        _finish(j)

    if _want('status_screen_item_popup'):
        j = JobBuilder('status_screen_item_popup', labels, vwf_screen='StatusScreen')
        j.poke_byte(labels['aItemRAMData'] + 4 + 6 * 6, 21)
        j.run_frames(220, inputs=[(40, 'x'), (160, 'x'), (190, 'y')])
        _finish(j)

    if _want('map_weapon_stats'):
        j = JobBuilder('map_weapon_stats', labels)
        _brigand_by_sigurd(j)
        j.run_frames(170, inputs=[(40, 'a'), (80, 'a'), (120, 'a')])
        _finish(j)

    if _want('map_weapon_desc_peek'):
        j = JobBuilder('map_weapon_desc_peek', labels)
        j.poke_byte(labels['aItemRAMData'] + 4 + 6 * 6, 21)
        _brigand_by_sigurd(j)
        j.run_frames(180, inputs=[(40, 'a'), (80, 'a'), (120, 'a'), (150, 'y')])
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
        j = JobBuilder('castle_shop_details', labels, vwf_screen='CastleFacility')
        _castle_units(j)
        j.run_frames(520, inputs=[(40, 'l'), (85, 'a'), (290, 'r'), (320, 'a'), (360, 'a'), (410, 'a'), (460, 'a')])
        _finish(j)

    if _want('castle_shop_weapon_desc'):
        j = JobBuilder('castle_shop_weapon_desc', labels, vwf_screen='CastleFacility')
        j.poke_byte(labels['aItemRAMData'] + 4 + 2 * 6, 13)
        _castle_units(j)
        j.run_frames(860, inputs=[(40, 'l'), (85, 'a'), (290, 'r'), (320, 'a'), (360, 'a'), (410, 'a'), (460, 'a'), (820, 'y')])
        _finish(j)

    if _want('castle_unit_switch_clean'):
        j = JobBuilder('castle_unit_switch_clean', labels)
        _castle_units(j)
        j.run_frames(610, inputs=[(40, 'l'), (85, 'a'), (290, 'r'), (320, 'a'), (360, 'a'), (410, 'a'), (460, 'a'), (520, 'r'), (560, 'l')])
        _finish(j)

    if _want('village_raid_fire'):
        j = JobBuilder('village_raid_fire', labels)
        # Place Prologue Brigand (slot 46, 0x5C, RAM 0x2970, class 0x26, Iron Axe 0x28) on-screen at (59, 12).
        j.poke_word(labels['aDeploymentTable:_XTilePosition'] + 0x5C, 59)
        j.poke_word(labels['aDeploymentTable:_YTilePosition'] + 0x5C, 12)
        j.poke_word(labels['aDeploymentTable:_XPixelPosition'] + 0x5C, 59 * 16)
        j.poke_word(labels['aDeploymentTable:_YPixelPosition'] + 0x5C, 12 * 16)
        # The raid's parameters, as the village-raid caller in engine/map/map_actions.asm
        # sets them: aScriptedUnitMapAction overlaps the battle variables, and the engine
        # writes it through their names.
        raid = labels['aScriptedUnitMapAction']
        j.poke_word(raid + 0, 0x005C)                            # raider's deployment slot
        j.poke_word(labels['wBattleDistance'], 59)               # raider X tile
        j.poke_word(labels['wBattleQuotePointer'], 12)           # raider Y tile
        j.poke_word(raid + 6, 0x0026)                            # raider class ($7E4EAF)
        j.poke_word(labels['wDeathQuotePointer'] + 1, 0x0028)    # raider weapon
        j.poke_word(labels['wBattleSong'], 0)                    # village money level
        j.poke_word(labels['aActionStructUnit1:UnitRAMPointer'], 0x2970)
        j.call('start_raid', 'rlStartVillageRaidAnimation', ps=0x00, max_frames=5)
        j.run_frames(130)
        _finish(j)

    if _want('all_units_animation_menu'):
        j = JobBuilder('all_units_animation_menu', labels)
        # Select Sigurd (A), wait in place to open Unit Menu (A), wrap up once (Wait -> Anim), open Animation (A), wrap up to All Units, press A.
        j.run_frames(175, inputs=[(20, 'a'), (55, 'a'), (85, 'up'), (105, 'a'), (130, 'up'), (145, 'a')])
        _finish(j)

    return specs
