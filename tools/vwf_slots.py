#!/usr/bin/env python3
"""Lay out the menu text tile slots of the localized builds' screens.

usage: tools/vwf_slots.py [--check]

Writes engine/localization/vwf_slots.asm (generated; do not edit): for each
screen in SCREENS, a table of BG3 tile numbers, one per slot, for the menu
text drawer (engine/localization/vwf_menu_text.asm). A slot holds one string:
W top tiles then W bottom tiles, so a slot of width W is 2W consecutive
tiles.

A screen's tiles for English text (docs/MENU_TEXT_DESIGN.md):
  - the menu font's tiles only kana and kanji reach through the text lookup
    (aMenuFontBankOffsets, aMenuFontKanjiOverrides), plus its full-width
    capitals only when a screen explicitly frees them (free_capitals=True,
    since number/rank drawers may read them directly);
  - the menu label sheet's tiles (BG3 384-767, g2bppMenuLabels) that the
    screen doesn't show;
  less the tiles the screen's own ROM tilemaps and code use (screen_tiles:
  a wide net for the label sheet, a precise one for the font), and tile 0
  (a fill tile on several screens).
The slots are packed best-fit, widest first, into the runs of those tiles.

Reads the jpn build (FE4Disassembly.sfc, labels.txt) for the lookup tables.
--check exits 1 if the file is out of date (`build.py --lang eng test`).
"""
import argparse
import datetime
import glob
import os
import re
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import asmlib  # noqa: E402
OUT = os.path.join(ROOT, 'engine', 'localization', 'vwf_slots.asm')

# name: (description, code files (a folder/ is its .asm files), ROM tilemap files,
#        [(table, slots, width in tiles)],
#        {tile tables in the code that are not BG3's: reason}, free_capitals, extra_range)
# extra_range: optional (lo, hi) BG3 tile range outside the font (e.g. (384, 768) for g2bppMenuLabels
#              or empty VRAM, (512, 768) when 384-511 is reserved), or None for font-only screens.
SCREENS = {
    'UnitList': ('the unit list (unit_window/): 11 rows drawn, the 10 in view and one below '
                 '(VWF_UNIT_LIST_ROWS), slot = line mod 11',
                 ['engine/menus/unit_window/'],
                 [f'gfx/build/ui/tilemaps/UnitWindowPage{i}Tilemap.bin' for i in range(6)]
                 + ['gfx/build/ui/tilemaps/UnitWindowListTilemap.bin'],
                 [('aVWFUnitListNameSlots', 11, 6), ('aVWFUnitListPageSlots', 11, 8),
                  ('aVWFUnitListSkillsSortSlot', 1, 5), ('aVWFUnitListSortLabelSlot', 1, 5),
                  ('aVWFUnitListHeadingW5Slots', 4, 5), ('aVWFUnitListHeadingW4Slots', 4, 4),
                  ('aVWFUnitListHeadingW3Slots', 12, 3), ('aVWFUnitListHeadingW6Slots', 1, 6),
                  ('aVWFUnitListTitleSlots', 6, 12)],
                 {'aUnitWindowSkillIconTiles': 'skill icon entries for the BG2 tilemap '
                                               '(4bpp g4bppSkillIcons at VRAM $0000)'},
                 # UnitList only uses A/B/C (weapon ranks, protected by aUnitWindowWeaponRankTiles),
                 # so D-Z are safely free here and needed to fit 11x6 + 11x8 slots.
                 True,
                 (384, 768)),
    'Map': ('the map screen (unit and terrain windows, battle forecast, map battle HUD, phase banner, minimap, popups)',
            ['engine/map/windows.asm', 'engine/map/phase_banner.asm', 'engine/map/popups.asm',
             'engine/map/minimap.asm', 'engine/menus/battle_forecast.asm', 'engine/battle/map_battle_hud.asm',
             'engine/menus/map_menu/', 'engine/menus/unit_menu.asm', 'engine/menus/main_map_menu.asm',
             'engine/menus/item_list.asm', 'engine/menus/inventory_full.asm'],
            [],
            [('aVWFMapUnitWindowSlot', 1, 7),
             ('aVWFMapTerrainWindowSlot', 1, 7),
             ('aVWFMapForecastNameSlot', 1, 8),
             ('aVWFMapForecastClassSlot', 1, 8),
             ('aVWFMapForecastItemSlot', 1, 8),
             ('aVWFMapForecastStatusSlot', 1, 6),
             ('aVWFMapForecastLabelSlots', 3, 4),
             ('aVWFMapForecastTagSlots', 2, 5),
             ('aVWFMapForecastSkillSlots', 4, 5),
             ('aVWFMapBattleNameSlots', 2, 8),
             ('aVWFMapOverlaySlot', 1, 18)],
            {},
            False,
            None),
    'StatusScreen': ('the status screen (status_screen/): summary, 7 inventory slots, '
                     'personal data, 28 permanent labels, and mutually exclusive item/skill detail + description box',
                     ['engine/menus/status_screen/'],
                     [f'gfx/build/ui/tilemaps/StatusScreenTilemap{i}.bin' for i in (1, 2, 3)],
                     [('aVWFStatusNameSlot', 1, 8),
                      ('aVWFStatusClassSlot', 1, 8),
                      ('aVWFStatusInventorySlots', 7, 8),
                      ('aVWFStatusCommanderSlot', 1, 8),
                      ('aVWFStatusLoverFactionSlot', 1, 8),
                      ('aVWFStatusTalkSlot', 1, 8),
                      ('aVWFStatusConditionSlot', 1, 7),
                      ('aVWFStatusDetailNameSlot', 1, 8),
                      ('aVWFStatusDescSlot', 1, 40),
                      ('aVWFStatusLabelW6Slots', 2, 6),
                      ('aVWFStatusLabelW5Slots', 2, 5),
                      ('aVWFStatusLabelW4Slots', 13, 4),
                      ('aVWFStatusLabelW3Slots', 9, 3),
                      ('aVWFStatusTitleSlots', 5, 8),
                      ('aVWFStatusLvHpSlots', 2, 2),
                      ('aVWFStatusSummaryLabelSlots', 5, 6)],
                     {'aStatusScreenWeaponTypeIconTiles': 'weapon type icons for BG2/OAM',
                      'aStatusScreenInventoryIconTiles': 'inventory item icons for BG2/OAM',
                      'aStatusScreenItemIconTiles': 'item detail icon for BG2/OAM',
                      'aStatusScreenItemWeaponTypeTiles': 'item detail weapon type icon for BG2/OAM',
                      'aStatusScreenSkillIconTilesBySkill': 'skill icons for BG2/OAM',
                      'aStatusScreenHolyBloodPageGradient': 'COLDATA HDMA gradient, not BG3 tiles',
                      'aStatusScreenLoptousPageGradient': 'COLDATA HDMA gradient, not BG3 tiles',
                      'aStatusScreenStatPageGradient': 'COLDATA HDMA gradient, not BG3 tiles'},
                     'ＡＢＣＥＧ',
                     (384, 768)),
    'MapItemList': ('map item lists and inventory-full menus (item_list.asm, inventory_full.asm, '
                    'procItemDescriptionBox): 7 item slots and 4 wrapped 8-tile description rows '
                    '(row 0 shared with received-item window)',
                    ['engine/map/windows.asm', 'engine/map/phase_banner.asm', 'engine/map/popups.asm',
                     'engine/map/minimap.asm', 'engine/menus/battle_forecast.asm', 'engine/battle/map_battle_hud.asm',
                     'engine/menus/map_menu/', 'engine/menus/unit_menu.asm', 'engine/menus/main_map_menu.asm',
                     'engine/menus/item_list.asm', 'engine/menus/inventory_full.asm'],
                    [],
                    [('aVWFMapItemListSlots', 7, 8),
                     ('aVWFMapItemDescRowSlots', 4, 8)],
                    {},
                    False,
                    None),
    'DataWindow': ('the data window (data_window.asm): chapter goal, up to 7 armies (faction, leader, '
                   'relation), fixed labels, detail empty message (detail fields reuse LeaderSlots) and the '
                   'chapter title (two strips of up to 30 tiles); tiles 384-511, the jpn build\'s dialogue-drawn title, are free',
                   ['engine/menus/data_window.asm'],
                   [],
                   [('aVWFDataArmySlots', 7, 8),
                    ('aVWFDataLeaderSlots', 7, 8),
                    ('aVWFDataRelationSlots', 7, 6),
                    ('aVWFDataChapterGoalSlot', 1, 26),
                    ('aVWFDataTurnLabelSlot', 1, 5),
                    ('aVWFDataArmyLabelSlots', 2, 4),
                    ('aVWFDataLeaderLabelSlot', 1, 7),
                    ('aVWFDataRelationLabelSlot', 1, 5),
                    ('aVWFDataUnitsLabelSlot', 1, 5),
                    ('aVWFDataDetailEmptySlot', 1, 11),
                    ('aVWFDataChapterTitleSlots', 2, 30)],
                   {},
                   False,
                   (384, 768)),
    'SkillWindow': ('the skill window (skill_window.asm): selected skill name, 30-tile description, '
                    'up to 24 skill holder names, 18 skill list rows, 3 shared types, and no-holders label',
                    ['engine/menus/skill_window.asm'],
                    [],
                    [('aVWFSkillNameSlot', 1, 8),
                     ('aVWFSkillDescSlot', 1, 30),
                     ('aVWFSkillHolderSlots', 24, 6),
                     ('aVWFSkillListRowW6Slots', 5, 6),
                     ('aVWFSkillListRowW5Slots', 6, 5),
                     ('aVWFSkillListRowW4Slots', 6, 4),
                     ('aVWFSkillListRowW3Slots', 1, 3),
                     ('aVWFSkillListTypeSlots', 3, 6),
                     ('aVWFSkillNoHoldersSlot', 1, 11),
                     ('aVWFSkillHeaderSlots', 2, 6), ('aVWFSkillTitleSlot', 1, 8)],
                    {},
                    True,
                    (384, 768)),
    'ReviveScreen': ('the revive screen (revive_screen.asm): up to 24 dead unit names (8 tiles wide) '
                     'and confirmation name; BG3 tiles 384-767 are empty VRAM',
                     ['engine/menus/revive_screen.asm'],
                     [],
                     [('aVWFReviveNameSlots', 24, 8),
                      ('aVWFReviveConfirmNameSlot', 1, 8),
                      ('aVWFRevivePromptSlot', 1, 12),
                      ('aVWFReviveYesNoSlot', 1, 8)],
                     {},
                     False,
                     (384, 768)),
    'ItemWindow': ('the item window (item_window.asm): 13 visible/scrolling item and owner rows, '
                   'selected item name, 4 weapon stat labels, and 6x8 description box',
                   ['engine/menus/item_window.asm'],
                   [],
                   [('aVWFItemListItemSlots', 13, 8),
                    ('aVWFItemListOwnerSlots', 13, 6),
                    ('aVWFItemInfoNameSlot', 1, 8),
                    ('aVWFItemInfoDescSlot', 1, 48),
                    ('aVWFItemHeaderSlots', 2, 5),
                    ('aVWFItemSortSlots', 3, 5), ('aVWFItemTitleSlot', 1, 8),
                    ('aVWFItemStatLabelSlots', 3, 5), ('aVWFItemWeightLabelSlot', 1, 6)],
                   {'aItemWindowNameSortScores': 'item name sort score table, not BG3 tiles',
                    'aItemWindowScrollArrowSprites': 'OAM sprite array, not BG3 tiles'},
                   False,
                   (384, 768)),
    'OptionsMenu': ('the options menu (options_menu.asm): 9 option labels, 9 value slots, choice list, '
                    'highlight overlay, choice caption, and 5x9 description box',
                    ['engine/menus/options_menu.asm'],
                    [],
                    [('aVWFOptionsLabelSlots', 9, 9),
                     ('aVWFOptionsValueSlots', 9, 7),
                     ('aVWFOptionsChoiceSlot', 1, 10),
                     ('aVWFOptionsHighlightSlot', 1, 6),
                     ('aVWFOptionsCaptionSlot', 1, 10),
                     ('aVWFOptionsDescSlot', 1, 45),
                     ('aVWFOptionsHeaderSlots', 2, 8), ('aVWFOptionsTitleSlot', 1, 8)],
                    {},
                    False,
                    (384, 768)),
    'CastleCourtyard': ('castle screen and courtyard (castle_screen.asm, courtyard.asm): '
                        'castle title, info-line name/castle, condition, and unit command',
                        ['engine/castle/castle_screen.asm', 'engine/castle/courtyard.asm'],
                        [],
                        [('aVWFCastleTitleSlot', 1, 8),
                         ('aVWFCastleInfoNameSlot', 1, 8),
                         ('aVWFCastleConditionSlot', 1, 6),
                         ('aVWFCastleCommandSlot', 1, 10),
                         ('aVWFCastleTurnsLeftSlot', 1, 4)],
                        {},
                        False,
                        None),
    'CastleFacility': ('castle shops, depot, augury, and arena (lists.asm, shop.asm, depot.asm, '
                       'augury.asm, arena.asm): 8 list/augury rows (slots 0-3 shared with arena '
                       'opponent) and 6x8 description box; tiles >= 512 reserved for keeper dialogue',
                       ['engine/castle/lists.asm', 'engine/castle/shop.asm', 'engine/castle/depot.asm',
                        'engine/castle/augury.asm', 'engine/arena/arena.asm'],
                       ['gfx/build/ui/tilemaps/CastleListBG3Template.bin'],
                       [('aVWFCastleListRowSlots', 8, 8),
                        ('aVWFCastleDescSlot', 1, 32),
                        ('aVWFCastleOptionBarSlot', 1, 10),
                        ('aVWFCastleFacilityUnitNameSlot', 1, 8)],
                       {'aCastleRingIconTileOffset': 'byte offset into g4bppItemIcons for OAM, not BG3 tiles'},
                       False,
                       (384, 512)),
    'MapMenu': ('map and castle option menus (map_menu/options.asm rlDrawMenuOptions): up to 8 visible '
                'option rows of 7 tiles, disjoint from Map unit/terrain windows and CastleCourtyard',
                ['engine/map/windows.asm', 'engine/map/phase_banner.asm', 'engine/map/popups.asm',
                 'engine/map/minimap.asm', 'engine/menus/battle_forecast.asm', 'engine/battle/map_battle_hud.asm',
                 'engine/menus/map_menu/', 'engine/menus/unit_menu.asm', 'engine/menus/main_map_menu.asm',
                 'engine/menus/item_list.asm', 'engine/menus/inventory_full.asm'],
                [],
                [('aVWFMapMenuOptionSlots', 8, 7)],
                {},
                False,
                None),
}

# Slots whose tile ranges must stay disjoint from another screen's slots.
RESERVE_FROM = {
    'MapMenu': [
        ('Map', ('aVWFMapUnitWindowSlot', 'aVWFMapTerrainWindowSlot')),
        ('CastleCourtyard', ('aVWFCastleTitleSlot', 'aVWFCastleInfoNameSlot',
                             'aVWFCastleConditionSlot', 'aVWFCastleCommandSlot')),
    ],
}


# Label runs (rlDrawBG3TileRun: N tiles from T, and the N tiles 16 below) that a
# localized build draws as text instead (engine/localization/vwf_label_runs.asm,
# whose tables list the same first tiles). The code still names their tiles, in
# its jpn branch, so screen_tiles() counts them as used; in a localized build
# nothing shows them, so they join the screen's pool. {screen: [(T, N)]}
REPLACED_LABEL_RUNS = {
    'ItemWindow': [(0x289, 4), (0x28D, 1), (0x1C5, 1),             # アイテム, 所在
                   (0x205, 7),                                        # Item List
                   (0x1E0, 3), (0x1CF, 1), (0x1CC, 4), (0x1C8, 4)],  # sort modes
    'OptionsMenu': [(0x2E2, 4), (0x2E0, 2), (0x2CB, 5)],             # せってい, 状態, Config
    'SkillWindow': [(0x2E6, 3), (0x2E9, 3), (0x26F, 1), (0x280, 9)], # スキル, タイプ, Special Skill
    # LV, HP and the titles of the status screen's two pages (English art).
    'StatusScreen': [(0x20C, 2), (0x220, 2), (0x226, 10), (0x240, 12), (0x265, 10), (0x1E5, 11),
                     (0x26F, 1), (0x280, 9)],
    # The kanji column headings of unit window pages 2-4 (rlVWFUnitListPageHeader
    # writes over them) and of its sort label (rlVWFUnitListLabelRun), one tile each.
    'UnitList': [(t, 1) for t in (0x180, 0x181, 0x182, 0x183, 0x184, 0x185, 0x186, 0x187, 0x188,
                                  0x189, 0x18A, 0x18B, 0x18C, 0x18D, 0x18E, 0x18F, 0x1A0, 0x1A1,
                                  0x1A2, 0x1A3, 0x1A6, 0x1A7, 0x1A8, 0x1A9, 0x1AA, 0x1AF, 0x1C0,
                                  0x1C4, 0x1C6, 0x1C7, 0x2EC, 0x2ED, 0x2EE, 0x2EF)]
                # and the English label art the page headers and sort labels showed: the
                # page titles, NAME, CLASS, LV, EX, HP/MHP and MHP.
                + [(t, 1) for t in [*range(0x2A2, 0x2B0), *range(0x2C0, 0x2CA), *range(0x226, 0x230),
                                    *range(0x265, 0x26F), *range(0x1E5, 0x1F0), 0x26F, *range(0x280, 0x289),
                                    *range(0x24C, 0x250), *range(0x260, 0x265), *range(0x20C, 0x210),
                                    *range(0x220, 0x226), 0x1C1, 0x1C2, 0x1C3]],
}


def replaced_label_tiles(name):
    return {t + k + row for t, n in REPLACED_LABEL_RUNS.get(name, [])
            for k in range(n) for row in (0, 16)}


# The build whose menu font lookup tables are read: the jpn build by default
# (--labels, --rom for another; the tables are the same in every language).
LABELS_PATH = os.path.join(ROOT, 'labels.txt')
ROM_FILE = None


def load():
    labels = {}
    for line in open(LABELS_PATH):
        p = line.split()
        if len(p) == 3 and p[0] == 'al':
            labels[p[2].lstrip('.')] = int(p[1], 16)
    rom = open(ROM_FILE or os.path.join(ROOT, asmlib.rom_name()), 'rb').read()
    return labels, rom


def text_tiles(labels, rom):
    """{tile: set of characters} for the menu font's text lookup."""
    base = labels['aMenuFontBankOffsets'] & 0x3FFFFF
    users = {}
    h = open(os.path.join(ROOT, 'include', 'encodings', 'SJIS.h'), encoding='utf-8').read()
    for ch, a, b in re.findall(r'\.edef "((?:[^"]|"")*)",\s*\[\$([0-9A-F]{2}), \$([0-9A-F]{2})\]', h):
        lead, trail = int(a, 16), int(b, 16)
        if not 0x81 <= lead <= 0x83:
            continue
        w0 = struct.unpack_from('<H', rom, base + (lead - 0x81) * 2)[0]
        idx = trail - 0x40
        x = ((idx & ~7) * 2 + (idx & 7)) * 2 + w0
        for e in (struct.unpack_from('<H', rom, base + x)[0], struct.unpack_from('<H', rom, base + x + 16)[0]):
            if e != 0xFF:
                users.setdefault(e & 0x3FF, set()).add(ch)
    ko = labels['aMenuFontKanjiOverrides'] & 0x3FFFFF
    for i in range(15):
        _, t, b = struct.unpack_from('<HHH', rom, ko + i * 6)
        for e in (t, b):
            users.setdefault(e & 0x3FF, set()).add('kanji')
    return users


def font_pool(users, include_capitals=False):
    keep_caps = set(include_capitals) if isinstance(include_capitals, (str, set)) else set()
    free_caps = bool(include_capitals)

    def text_only(c):
        if c == 'kanji':
            return True
        o = ord(c[0])
        if 0x3040 <= o <= 0x30FF or 0x4E00 <= o <= 0x9FFF:
            return True
        return free_caps and 0xFF21 <= o <= 0xFF3A and c not in keep_caps
    return {t for t in range(384) if t in users and all(text_only(c) for c in users[t])}


def source_files(paths):
    """The code files of a SCREENS entry: a path ending in / stands for the .asm files
    in that folder."""
    out = []
    for p in paths:
        if p.endswith('/'):
            out += sorted(os.path.relpath(f, ROOT) for f in glob.glob(os.path.join(ROOT, p, '*.asm')))
        else:
            out.append(p)
    return out


def screen_tiles(code_files, tilemaps, ignore=()):
    """(wide, narrow): tiles the screen may use.

    wide: every 16-bit immediate or .word value with priority or palette bits
    set (>= $2000), as a tile number; it also catches sprite attribute words,
    so it is used only for the label sheet's range, where that costs little.
    narrow: the ROM tilemaps, .word tables whose label names tiles, and
    immediates stored to the BG3 tilemap buffer within four lines; used for
    the font's range, where the wide net would cut the free tiles to pieces.
    Both include the ROM tilemaps."""
    wide, narrow = set(), set()
    for f in tilemaps:
        d = open(os.path.join(ROOT, f), 'rb').read()
        t = {struct.unpack_from('<H', d, i)[0] & 0x3FF for i in range(0, len(d) - 1, 2)}
        wide |= t
        narrow |= t
    for f in source_files(code_files):
        lines = open(os.path.join(ROOT, f), encoding='utf-8').read().split('\n')
        label = ''
        for i, line in enumerate(lines):
            m = re.match(r'^\s{4,8}([A-Za-z_]\w*)\b', line)
            if m:
                label = m.group(1)
            vals = re.findall(r'#\$([0-9A-Fa-f]{4})\b', line)
            words = re.findall(r'\$([0-9A-Fa-f]{4})\b', line.split(';')[0]) if re.match(r'\s*\.word', line) else []
            is_menu_coord = (bool(re.match(r'^\s*ldx\s+#\$[0-9A-Fa-f]{4}\b', line.split(';')[0]))
                             and any(re.search(r'\bjsl\s+(rlDrawMenuTextLine|rlVWFDraw)', l)
                                     for l in lines[i + 1:i + 5]))
            for v in vals + words:
                n = int(v, 16)
                if n < 0x2000:       # no priority or palette bits: not a tilemap entry
                    continue
                if v in words and label in ignore:
                    continue
                if v in vals and is_menu_coord:
                    continue
                wide.add(n & 0x3FF)
                if v in words and re.search(r'Tile', label) and label not in ignore:
                    narrow.add(n & 0x3FF)
                if v in vals and any(re.search(r'sta (aBG3TilemapBuffer|\[lR2\d\],y)', l) for l in lines[i + 1:i + 5]):
                    narrow.add(n & 0x3FF)
            if re.search(r'\bjsl\s+rlDrawBG3TileRun\b', line):
                tile = count = None
                for j in range(i - 1, max(-1, i - 12), -1):
                    l = lines[j].split(';')[0]
                    if re.search(r'\bsta\s+wR2\b', l) and tile is None and j > 0:
                        m_tile = re.search(r'#\$([0-9A-Fa-f]{4})\b', lines[j - 1])
                        if m_tile:
                            tile = int(m_tile.group(1), 16)
                    if re.search(r'\bsta\s+wR0\b', l) and count is None and j > 0:
                        m_cnt = re.search(r'#\$([0-9A-Fa-f]{4})\b', lines[j - 1])
                        if m_cnt:
                            count = int(m_cnt.group(1), 16)
                if tile is not None and count is not None:
                    for k in range(count):
                        for t in ((tile + k) & 0x3FF, (tile + 0x10 + k) & 0x3FF):
                            wide.add(t)
                            narrow.add(t)
            if re.search(r'\bjsl\s+rlUnitWindowFillBG3Buffer\b', line):
                for j in range(i - 1, max(-1, i - 6), -1):
                    m_fill = re.search(r'\blda\s+#\$([0-9A-Fa-f]{4})\b', lines[j].split(';')[0])
                    if m_fill:
                        t = int(m_fill.group(1), 16) & 0x3FF
                        wide.add(t)
                        narrow.add(t)
                        break
    return wide, narrow


def runs_of(tiles):
    tiles = sorted(tiles)
    runs, s, p = [], tiles[0], tiles[0]
    for t in tiles[1:]:
        if t == p + 1:
            p = t
        else:
            runs.append([s, p - s + 1])
            s = p = t
    runs.append([s, p - s + 1])
    return runs


def pack(runs, requests):
    """requests: [(table, index, size)] -> {(table, index): first tile}"""
    runs = [list(r) for r in runs]
    out = {}
    for table, i, size in sorted(requests, key=lambda r: -r[2]):
        best = None
        for r in runs:
            if r[1] >= size and (best is None or r[1] < best[1]):
                best = r
        if best is None:
            sys.exit(f'{table}: no room for slot {i} ({size} tiles)')
        out[(table, i)] = best[0]
        best[0] += size
        best[1] -= size
    return out, sum(r[1] for r in runs)


def build():
    labels, rom = load()
    users = text_tiles(labels, rom)
    font_no_caps = font_pool(users, include_capitals=False)
    font_with_caps = font_pool(users, include_capitals=True)
    today = datetime.date.today().isoformat()
    lines = [f'; Made by tools/vwf_slots.py from the jpn build and {", ".join(sorted({f for s in SCREENS.values() for f in s[1]}))} on {today}; do not edit.\n',
             '; Menu text tile slots of the localized builds: the BG3 tile number of each slot\n',
             '; (W top tiles, then W bottom tiles). See tools/vwf_slots.py.\n\n',
             '    .section VWFSlotsSection\n\n']
    allocated = {}
    for name, (desc, code, tilemaps, tables, ignore, free_caps, extra_range) in SCREENS.items():
        wide, narrow = screen_tiles(code, tilemaps, ignore)
        if isinstance(free_caps, (str, set)):
            font = font_pool(users, include_capitals=free_caps)
        else:
            font = font_with_caps if free_caps else font_no_caps
        if extra_range is not None:
            lo, hi = extra_range
            pool = (font - narrow) | (set(range(lo, hi)) - wide)
        else:
            pool = font - narrow
        for src_screen, src_tables in RESERVE_FROM.get(name, []):
            for tname in src_tables:
                pool -= allocated[src_screen][tname]
        pool |= replaced_label_tiles(name)
        pool -= {0}
        requests = [(t, i, 2 * w) for t, n, w in tables for i in range(n)]
        slots, left = pack(runs_of(pool), requests)
        allocated[name] = {}
        for t, n, w in tables:
            used = set()
            for i in range(n):
                used.update(range(slots[(t, i)], slots[(t, i)] + 2 * w))
            allocated[name][t] = used
        lines.append(f'      ; {name}: {desc}. {len(pool)} tiles free, {left} left over.\n\n')
        for t, n, w in tables:
            lines.append(f'      {t} ; {n} slots of {w} tiles by 2\n')
            lines.append('        .word ' + ', '.join(str(slots[(t, i)]) for i in range(n)) + '\n\n')
            lines.append(f'      {t}Width = {w}\n\n')
    lines.append('    .endsection VWFSlotsSection\n')
    return ''.join(lines)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--labels', help="another build's labels.txt (default the jpn build's)")
    ap.add_argument('--rom', help='that build\'s ROM (default the jpn ROM)')
    args = ap.parse_args()
    global LABELS_PATH, ROM_FILE
    if args.labels:
        LABELS_PATH = args.labels
    if args.rom:
        ROM_FILE = args.rom
    text = build()
    strip = lambda s: re.sub(r' on \d{4}-\d{2}-\d{2}; do not edit', '', s)
    if args.check:
        old = open(OUT, encoding='utf-8').read() if os.path.exists(OUT) else ''
        if strip(old) != strip(text):
            print(f'out of date: {os.path.relpath(OUT, ROOT)} (run tools/vwf_slots.py)')
            return 1
        return 0
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write(text)
    print(f'wrote {os.path.relpath(OUT, ROOT)}')
    print(text)
    return 0


if __name__ == '__main__':
    sys.exit(main())
