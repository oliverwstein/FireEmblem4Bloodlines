#!/usr/bin/env python3
"""Render a language's menu text into tile strips (proportional menu text).

usage: tools/menu_vwf.py LANG OUT_DIR [--preview PNG]

For each name table locales/LANG/text/menutext/<Table>.asm, in the same form
as text/menutext/<Table>.asm (`Label .text "text\\n"`, the same labels in the
same order, so the offset tables generated from the vanilla files still
hold), writes:

  OUT_DIR/text/menutext/<Table>.asm   each label followed by a descriptor
                                      in place of its Shift-JIS text:
                                      .byte $F0|(bank-$40), W ; .word <>strip ; .byte 0, 0
  OUT_DIR/text/menutext/strings/<File>.asm
                                      every vanilla constant in order; translated
                                      strings become exact-size x"..." 4-byte
                                      descriptors (or kept Shift-JIS symbols)
  OUT_DIR/text/menutext/VWFStrips.asm every table's and string's strips, placed from
                                      $410000 (build.asm), none crossing a
                                      bank: DMA reads within one bank

A strip is W tiles wide and two tiles high, 2bpp: the W top tiles, then the
W bottom tiles, so one DMA uploads it to 2W consecutive tiles. The drawer
(engine/localization/vwf_menu_text.asm) writes tile n + i above tile
n + W + i. $F1-$FF can't start a Shift-JIS string, so the drawer tells a
descriptor from the Japanese text, which still draws as before.

The font: locales/LANG/fonts/menu_font.json ("bdf", "baseline", "space",
"body", "outline"): each glyph's ink in colour `body` with a one-pixel
outline in colour `outline` on all eight sides; glyphs are set with their
ink one pixel apart, so neighbours share an outline column
(docs/LOCALIZATION_PLAN.md, menu font style). The menu BG3 palettes have
white at 2 and near-black at 3 (the unit list: palette 0, and palette 1
for units that have moved, light grey at 2).

--preview writes a PNG of every string (in palette 0's colours).
"""
import argparse
import datetime
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dialogue_font  # read_bdf

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
STRIPS_START = 0x410000

# The narrowest field each table's strings are drawn in, in tiles, and where.
# A string wider than its slot is not drawn (vwf_menu_text.asm), so these are
# reported (OUT_DIR/text/menutext/too_wide.txt). Add a field when a screen gets
# its slots (tools/vwf_slots.py).
FIELD_WIDTHS = {
    'CharacterNames': (6, 'unit list names, columns 4-9'),
    'ClassNames': (8, 'unit list page 1, columns 10-17 (column 18 is free, but the slots are 8 wide)'),
    'ItemNames': (8, 'unit list page 2 weapons, columns 12-19'),
    'TerrainNames': (7, 'map terrain window, 7 inner columns'),
    'CastleNames': (7, 'map terrain window (castle), 7 inner columns'),
    'FactionNames': (8, 'map phase banner, 8 tiles'),
    'ItemDescriptions': (32, 'status screen item description box, 4 rows of 8 tiles (weapons show 1 row of 8)'),
}

# The rightmost pixel (outline included) a name may reach, for tables whose names
# have another field right after them: (pixel, note).
FIELD_RIGHT_EDGES = {
    'ItemNames': (61, 'item window list (owner from column 12), status inventory (uses from '
                      'column 27): 8 tiles with 2 px clear before the next field'),
}

# Multi-line wrapping rules for description boxes: (pattern, tiles_per_line, max_lines).
STRING_WRAPS = [
    (re.compile(r'^strSkillDescription'), 10, 3),
    (re.compile(r'^strOptionsMenu.*Description$'), 9, 5),
]

# Split 2-part strings ("Part1|Part2") into two packed 4-byte descriptors (8 bytes total + $00 pad).
# (pattern, max_w1, max_w2, note)
STRING_SPLITS = [
    (re.compile(r'^strSkillWindow.*RowText$'), 6, 6, 'skill list name/type slots (6 tiles each)'),
]

# Width checks (in total strip tiles) for translated fixed menu strings.
STRING_WIDTHS = [
    (re.compile(r'^str(MapMenu|UnitMenu|ItemUseMenu|CastleStaffMenu)Option'), 7, 'map/unit menu option slots (7 tiles)'),
    (re.compile(r'^strDataWindowChapter.*GoalText$'), 26, 'data window chapter goal slot (26 tiles)'),
    (re.compile(r'^strDataWindowChapter\d\dTitleText$'), 30, 'data window chapter title slot (30 tiles)'),
    (re.compile(r'^strDataWindow(OwnArmy|Enemy|Allied|Neutral)Text$'), 6, 'data window relation slots (6 tiles)'),
    (re.compile(r'^strSkillName'), 8, 'skill/status detail name slot (8 tiles)'),
    (re.compile(r'^strSkillDescription'), 30, 'skill/status description box (3x10 tiles)'),
    (re.compile(r'^strCondition.*Text$'), 6, 'castle courtyard condition slot (6 tiles)'),
    (re.compile(r'^strStatusScreenCondition.*Text$'), 7, 'status screen condition slot (7 tiles)'),
    (re.compile(r'^strOptionsMenu.*Description$'), 45, 'options description box (5x9 tiles)'),
    (re.compile(r'^strOptionsMenuCaption'), 10, 'options choice caption slot (10 tiles)'),
    (re.compile(r'^strOptionsMenu(Animation(Real|Map|Each)|RealValue|FastValue|Stereo|Mono|SaveFile\d|CleverValue|NormalValue)Text$'),
     7, 'options value column slots (7 tiles)'),
    (re.compile(r'^strOptionsMenu.*(ValueText|RealText|FastText|CleverText|NormalText|StereoText|MonoText|Animation.*Text|SaveFile.*Text)$'),
     6, 'options value/highlight slots (6 tiles)'),
    (re.compile(r'^strOptionsMenu.*Label$'), 9, 'options label slots (9 tiles)'),
    (re.compile(r'^strDataWindowTurnText$'), 5, 'data window Turn label slot (5 tiles)'),
    (re.compile(r'^strDataWindow(Army|Castle)Text$'), 4, 'data window 4-tile label slots'),
    (re.compile(r'^strDataWindowUnitsText$'), 5, 'data window Units label slot (5 tiles)'),
    (re.compile(r'^strDataWindow(Relation)Text$'), 5, 'data window 5-tile label slots'),
    (re.compile(r'^strDataWindowLeaderText$'), 7, 'data window Leader label slot (7 tiles)'),
    (re.compile(r'^strDataWindowLeaderUnitText$'), 8, 'data window detail leader label slot (8 tiles)'),
    (re.compile(r'^strDataWindowNo(Units|LeaderUnit)Text$'), 11, 'data window detail empty slot (11 tiles)'),
    (re.compile(r'^strItemWindowWeightLabelText$'), 6, 'item window Weight label slot (6 tiles)'),
    (re.compile(r'^strItemWindow(Hit|Might|Range)LabelText$'), 5, 'item window stat label slots (5 tiles)'),
    (re.compile(r'^strItemWindow(NoItems|PressB)Text$'), 16, 'item window empty-list slots (16 tiles)'),
    (re.compile(r'^strItemWindow(ItemLabel|OwnerHeader)Text$'), 5, 'item window column heading slots (5 tiles)'),
    (re.compile(r'^strItemWindowSortBy(Name|Type|Owner)Text$'), 5, 'item window sort mode slots (5 tiles)'),
    (re.compile(r'^strOptionsMenu(Setting|Value)HeaderText$'), 8, 'options column heading slots (8 tiles)'),
    (re.compile(r'^strSkillWindow(Skill|Type)HeaderText$'), 6, 'skill window column heading slots (6 tiles)'),
    (re.compile(r'^strStatusScreenDeadText$'), 7, 'status screen condition slot (7 tiles)'),
    (re.compile(r'^strStatusScreenCommanderLabel$'), 6, 'status screen 6-tile label slots'),
    (re.compile(r'^strStatusScreen(Attack|Hit|Range|Avoid)Label$'), 6, 'status screen summary label slots (6 tiles)'),
    (re.compile(r'^strStatusScreenConditionLabel$'), 6, 'status screen Status label slot (6 tiles)'),
    (re.compile(r'^strStatusScreen(Army|Lover|ArenaLevel)Label$'), 5, 'status screen 5-tile label slots'),
    (re.compile(r'^strStatusScreen(Talk|Move|Wind|Dark|Thunder|Light|Fire|Axe|Bow|Sword|Lance|Staff)Label$'), 4, 'status screen 4-tile label slots'),
    (re.compile(r'^strStatusScreen(Strength|Magic|Skill|Speed|Luck|Defense|Resistance)Label$'),
     3, 'status screen 3-tile label slots'),
    (re.compile(r'^strStatusScreen(Gold|Fire)Label$'), 4, 'status screen Gold/Fire label slots (4 tiles)'),
    (re.compile(r'^strStatusScreenItem(Hit|Weight)Label$'), 3, 'status screen item 3-tile label slots'),
    (re.compile(r'^strStatusScreenItem(Might|Range)Label$'), 4, 'status screen item 4-tile label slots'),
    (re.compile(r'^strStatusScreen(Personal|Class)SkillText$'), 10, 'status screen skill type slot (10 tiles)'),
    (re.compile(r'^strSkillWindowNoHoldersText$'), 11, 'skill window no-holders slot (11 tiles)'),
    (re.compile(r'^strCastleUnitCommand(Sortie|Guard|ClassChange|Town|Staff|Dance|Give)Text$'),
     10, 'castle unit command slot (10 tiles)'),
    (re.compile(r'^strAuguryTopic.*Text$'), 8, 'castle augury topic row slot (8 tiles)'),
    (re.compile(r'^strUnitWindowSkillsSortLabelText$'), 5, 'unit window skills sort label slot (5 tiles)'),
    (re.compile(r'^strUnitWindow(Equip|Arena)HeadingText$'), 5, 'unit window 5-tile heading slots'),
    (re.compile(r'^strUnitWindow(Move|Gold|Talk|Hit)HeadingText$'), 4, 'unit window 4-tile heading slots'),
    (re.compile(r'^strUnitWindow(Name|Class|MaxHP)HeadingText$'), 5, 'unit window 5-tile heading/sort slots'),
    (re.compile(r'^strUnitWindow(Level|Experience)HeadingText$'), 3, 'unit window 3-tile heading slots'),
    (re.compile(r'^strUnitWindowHPHeadingText$'), 6, 'unit window HP heading slot (6 tiles)'),
    (re.compile(r'^strUnitWindowPage\dTitleText$'), 12, 'unit window page title slots (12 tiles)'),
    (re.compile(r'^strStatusScreenItemsTitleText$'), 8, 'status screen title slots (8 tiles)'),
    (re.compile(r'^str(ItemWindow|OptionsMenu)TitleText$'), 8, 'item and options window title slots (8 tiles)'),
    (re.compile(r'^strUnitWindow(Attack|Avoid|Strength|Magic|Skill|Speed|Luck|Defense|Resistance)HeadingText$'),
     3, 'unit window 3-tile heading slots'),
    (re.compile(r'^strOptionsMenuChoices(RealFast|NormalClever)$'), 10, 'options choice slot (10 tiles)'),
    (re.compile(r'^strCastleInfoLineTurnsLeftText$'), 4, 'castle turns left slot (4 tiles)'),
    (re.compile(r'^strCastleYesNoText$'), 10, 'castle yes/no option bar slot (10 tiles)'),
    (re.compile(r'^strDepotOptionsText$'), 10, 'castle depot option bar slot (10 tiles)'),
    (re.compile(r'^str(Item|Secondhand)ShopOptionsText$'), 10, 'castle shop option bar slot (10 tiles)'),
    (re.compile(r'^strArena(FightQuit|StartQuit)Text$'), 10, 'arena option bar slot (10 tiles)'),
    (re.compile(r'^strArena(LeaveContinue|StartQuit)ChangeWeaponText$'), 17, 'arena submenu bar slot (17 tiles)'),
    (re.compile(r'^strArenaBToQuitText$'), 12, 'arena B to quit slot (12 tiles)'),
    (re.compile(r'^strRevive(ScreenWhom|ScreenNobody|MenuReviveThem|MenuReviveVerb|MenuConfirm|MenuWhom)Text$'),
     12, 'revive screen prompt slot (12 tiles)'),
    (re.compile(r'^strReviveMenuYesNoText$'), 8, 'revive screen yes/no slot (8 tiles)'),
    (re.compile(r'^strSavePrompt(Text|YesText|NoText)$'), 7, 'save prompt submenu slots (7 tiles)'),
    (re.compile(r'^str(Unit|AllUnits)AnimationMenu.*$'), 7, 'unit animation submenu slots (7 tiles)'),
    (re.compile(r'^strInventoryFull(ConfirmText|ConfirmYesText|ConfirmNoText|MessageText[123])$'),
     8, 'inventory full prompt slots (8 tiles)'),
    (re.compile(r'^str(GoldPopUp|SeizePopUp|ItemObtained|ObtainedItem|WeaponBroke|ObtainedGold|GoldStolen)Text$'),
     10, 'map/battle popup suffix slots (10 tiles)'),
]

# Shift-JIS glyphs whose tiles are preserved in the English menu font.
KEPT_SJIS = set('０１２３４５６７８９ＡＢＣＤＥＦＧＨＩＪＫＬＭＮＯＰＱＲＳＴＵＶＷＸＹＺ／−　↑↓！％（）＋＼')

TABLE_LINE = re.compile(r'^(\s*)(\w+)(\s+)\.text\s+"((?:[^"]|"")*)"\s*(;.*)?$')
STRING_LINE = re.compile(r'^(str\w+)\s*=\s*"((?:[^"]|"")*)"\s*(;.*)?$')
N8 = [(dx, dy) for dx in (-1, 0, 1) for dy in (-1, 0, 1) if dx or dy]


def read_table(path):
    """[(label, text)] from a `Label .text "..."` file."""
    out = []
    for line in open(path, encoding='utf-8'):
        m = TABLE_LINE.match(line)
        if m:
            out.append((m.group(2), m.group(4).replace('""', '"').replace('\\n', '')))
    return out


def read_strings(path):
    """[(name, raw_val, has_nl, orig_bytes)] from a `strName = "..."` file."""
    out = []
    for line in open(path, encoding='utf-8'):
        m = STRING_LINE.match(line)
        if m:
            raw = m.group(2)
            has_nl = raw.endswith('\\n')
            body = raw[:-2] if has_nl else raw
            orig_bytes = len(body.replace('""', '"')) * 2 + (2 if has_nl else 0)
            out.append((m.group(1), raw, has_nl, orig_bytes))
    return out


def _measure_word(word, bdf, cfg):
    """Width in px from ink start to next pen position (including 1px shared outline)."""
    x = 0
    for ch in word:
        if ord(ch) not in bdf:
            raise ValueError(f'{ch!r} is not in the font')
        _, pts = bdf[ord(ch)]
        if not pts:
            x += cfg.get('space', 3)
            continue
        mn = min(px for px, _ in pts)
        x += max(px for px, _ in pts) - mn + 2
    return x


def render(text, bdf, cfg, wrap_tiles=None):
    """Return (width in tiles, {(x, y): colour}) for one string."""
    base = cfg.get('baseline', 12)
    space_w = cfg.get('space', 3)
    if wrap_tiles is None:
        lines = [text]
        stride_px = 0
    else:
        max_px = wrap_tiles * 8 - 1
        stride_px = wrap_tiles * 8
        lines = []
        for para in text.split('|'):
            words = para.split(' ')
            cur = ''
            cur_w = 1
            for w in words:
                ww = _measure_word(w, bdf, cfg) if w else 0
                if not cur:
                    cur = w
                    cur_w = 1 + ww
                elif cur_w + space_w + ww <= max_px:
                    cur += ' ' + w
                    cur_w += space_w + ww
                else:
                    lines.append(cur)
                    cur = w
                    cur_w = 1 + ww
            lines.append(cur)
    ink = set()
    max_x = 0
    for row, line in enumerate(lines):
        x = row * stride_px + 1
        parts = re.split(r'@(\d+)', line) if wrap_tiles is None else [line]
        for idx, part in enumerate(parts):
            if idx % 2 == 1:
                x = max(x, int(part) * 8 + 1)
                continue
            for ch in part:
                if ch == ' ':
                    x += space_w
                    continue
                if ord(ch) not in bdf:
                    raise ValueError(f'{ch!r} is not in the font')
                _, pts = bdf[ord(ch)]
                if not pts:
                    x += space_w
                    continue
                mn = min(px for px, _ in pts)
                ink |= {(x + px - mn, base + py) for px, py in pts}
                x += max(px for px, _ in pts) - mn + 2      # ink width + 1 shared outline column
        if x > max_x:
            max_x = x
    px = {p: cfg.get('body', 2) for p in ink}
    # style "outline": a one-pixel ring in `outline` all round the ink; "shadow":
    # a drop shadow in `shadow` right of and below it; "three-tone", the vanilla
    # menu font's colours: a shadow in `shadow` right of and below the ink, then
    # an edge in `edge` left of and above it where the shadow isn't (between
    # letters, the shadow wins the shared column).
    if cfg.get('style', 'outline') == 'three-tone':
        for (ix, iy) in ink:
            for dx, dy in ((1, 0), (0, 1), (1, 1)):
                q = (ix + dx, iy + dy)
                if q not in ink and q[1] < 16:
                    px[q] = cfg.get('shadow', 3)
        for (ix, iy) in ink:
            for dx, dy in ((-1, 0), (0, -1)):
                q = (ix + dx, iy + dy)
                if q not in ink and q[0] >= 0 and q[1] >= 0:
                    px.setdefault(q, cfg.get('edge', 1))
        steps = ()
    elif cfg.get('style', 'outline') == 'shadow':
        steps, edge = ((1, 0), (0, 1), (1, 1)), cfg.get('shadow', 1)
    else:
        steps, edge = N8, cfg.get('outline', 3)
    for (ix, iy) in ink:
        for dx, dy in steps:
            q = (ix + dx, iy + dy)
            if q not in ink and 0 <= q[1] < 16:
                px.setdefault(q, edge)
    width_px = max((p[0] for p in px), default=0) + 1
    if wrap_tiles is not None:
        width_px = max(width_px, len(lines) * stride_px)
    return max(1, (width_px + 7) // 8), px


def read_narrow_face(path, cfg):
    """The narrow face for names (menu_font.json "names"): a pixel sheet in
    tools/label_font.py's format (row 1 the top of the capitals, row 9 the
    baseline row), returned in read_bdf's form so render() takes it in place of
    the BDF. It began as Ark Pixel's glyphs a column narrower where they were 5
    or more wide, hand-fixed; the sheet is now the source: edit it in a pixel
    editor."""
    import label_font
    base_row = cfg.get('baseline_row', 9)
    face = {}
    for ch, rows in label_font.read_sheet(path).items():
        face[ord(ch)] = (None, [(x, y - base_row) for y, r in enumerate(rows)
                                for x, c in enumerate(r) if c == '#'])
    return face


class LabelFont:
    """The label font (locales/LANG/fonts/label_font.json), in the style of the
    vanilla label art (g2bppMenuLabels): ink in colour `body`, a one-pixel edge
    in `outline` above and left of it and in `shadow` below and right, so a
    label takes the palette of the tilemap entry it is drawn with, as the art
    did. Two faces: `ttf` at its native size `px` for the `title_strings`, and
    the hand-editable narrow face `condensed` (a pixel sheet, tools/label_font.py)
    for the `strings`. `kern` maps a pair of letters to pixels added between
    them in the condensed face. `center` lists [pattern, x]: centre the label's
    ink at pixel x of its strip instead of starting it at pixel 1; `left` lists
    [pattern, x]: start its ink at pixel x (a label drawn a tile left of its
    run with its ink 4 pixels in sits 4 pixels left); `down` lists [pattern,
    pixels]: move its ink down (to centre it in a band taller than the art's),
    shortening tails that would leave the strip."""

    ROWS = 16

    def __init__(self, loc, cfg):
        from PIL import ImageFont
        self.cfg = cfg
        self.font = ImageFont.truetype(os.path.join(loc, 'fonts', cfg['ttf']), cfg['px'])
        self.titles = [re.compile(p) for p in cfg.get('title_strings', [])]
        self.patterns = [re.compile(p) for p in cfg['strings']]
        self.center = [(re.compile(p), x) for p, x in cfg.get('center', [])]
        self.left = [(re.compile(p), x) for p, x in cfg.get('left', [])]
        self.down = [(re.compile(p), d) for p, d in cfg.get('down', [])]
        self.faces = []
        for face in cfg.get('faces', []):
            if 'sheet' in face:
                # A tone sheet (tools/tone_font.py): glyphs drawn with their own
                # edge, ink and shadow, set as they are.
                import tone_font
                f = tone_font.read_sheet(os.path.join(loc, 'fonts', face['sheet']))
            else:
                f = ImageFont.truetype(os.path.join(loc, 'fonts', face['ttf']),
                                       face['px'] * face.get('supersample', 4))
                if 'weight' in face:
                    f.set_variation_by_axes([face['weight']])
            self.faces.append(([re.compile(p) for p in face['strings']], f, face))
        self.gap = cfg.get('gap', 1)
        # `tone`: set every label and title in a tone sheet in place of Alagard.
        self.tone = self.tone_spec = None
        self.tone_tall = []
        self.tone_carry = {}
        if 'tone' in cfg:
            import tone_font
            self.tone_spec = cfg['tone']
            self.tone = tone_font.read_sheet(os.path.join(loc, 'fonts', cfg['tone']['sheet']))
            self.tone_narrow = (tone_font.read_sheet(os.path.join(loc, 'fonts', cfg['tone']['narrow_sheet']))
                                if 'narrow_sheet' in cfg['tone'] else None)
            self.tone_narrow_names = [re.compile(p) for p in cfg['tone'].get('narrow', [])]
            self.tone_tall = [re.compile(p) for p in cfg['tone'].get('tall', [])]
            carry = cfg['tone'].get('carry', {})
            self.tone_carry = {k: v for k, v in carry.items() if not k.startswith('_')}
            self._carry_text = {}
        import label_font
        self.sheet_path = os.path.join(loc, 'fonts', cfg['condensed'])
        self.glyphs = label_font.read_sheet(self.sheet_path)
        top, bottom = self._ink_rows('HIJKLbdfhklgjpqy')
        self.y = 1 - top               # the TTF's capitals start on row 1, as the condensed face's do

    def _ink_rows(self, text):
        from PIL import Image, ImageDraw
        im = Image.new('L', (400, 48), 0)
        d = ImageDraw.Draw(im)
        d.fontmode = '1'
        d.text((0, 8), text, font=self.font, fill=255)
        box = im.getbbox()
        return box[1] - 8, box[3] - 1 - 8

    def wants(self, name):
        return (any(p.match(name) for p in self.patterns + self.titles)
                or self._face(name) is not None)

    def _face(self, name):
        return next(((f, spec) for pats, f, spec in self.faces
                     if any(p.match(name) for p in pats)), None)

    def _render_face(self, text, fnt, spec):
        """A line in one of the `faces` (a TTF at `px`, supersampled and
        reduced, as tools/chapter_titles.py draws the title cards): coverage at
        or over `threshold` is ink, over `edge` the anti-aliased edge, with a
        drop shadow right of and below both. The baseline is on row
        `baseline`; with `even`, the strip is an even number of tiles wide with
        the line centred in it, so a strip centred by whole tiles on a
        32-tile screen is centred to the pixel. With `rows` 24 the line is three
        tile rows tall: the caller stores it as two strips (rows 0-15, 16-31)."""
        from PIL import Image, ImageDraw
        ss = spec.get('supersample', 4)
        asc, desc = fnt.getmetrics()
        pad = 4 * ss
        img = Image.new('L', (int(fnt.getlength(text)) + 2 * pad, asc + desc + 2 * pad), 0)
        ImageDraw.Draw(img).text((pad, pad), text, font=fnt, fill=255)
        box = img.getbbox()
        if not box:
            raise ValueError('nothing to draw')
        left = box[0] // ss * ss
        top = (pad + asc) % ss               # keep the baseline on a whole 1x row
        img = img.crop((left, top, (box[2] + ss - 1) // ss * ss,
                        top + (img.height - top) // ss * ss))
        cov = img.resize((img.width // ss, img.height // ss), Image.BOX).load()
        w, h = img.width // ss, img.height // ss
        base_1x = (pad + asc - top) // ss
        dy = spec['baseline'] - base_1x
        ink, edge = set(), set()
        for y in range(h):
            for x in range(w):
                v = cov[x, y]
                if v >= spec.get('threshold', 128):
                    ink.add((x, y + dy))
                elif v >= spec.get('edge', 48):
                    edge.add((x, y + dy))
        rows = spec.get('rows', self.ROWS)
        ys = [y for _, y in ink | edge]
        if min(ys) < 0 or max(ys) > rows - 2:
            raise ValueError(f'"{text}" has ink on rows {min(ys)}-{max(ys)}; the strip holds 0-{rows - 2} '
                             f'(change "px" or "baseline")')
        right = max(x for x, _ in ink | edge) + 1          # the shadow's column
        tiles = (right + 1 + 7) // 8
        if spec.get('even') and tiles % 2:
            tiles += 1
        x0 = (tiles * 8 - right - 1) // 2
        px = {}
        for (x, y) in ink | edge:
            for dx, dy2 in ((1, 0), (0, 1), (1, 1)):
                px[(x + x0 + dx, y + dy2)] = spec.get('shadow', 3)
        for (x, y) in edge:
            px[(x + x0, y)] = spec.get('aa', 1)
        for (x, y) in ink:
            px[(x + x0, y)] = spec.get('ink', 2)
        px = {p: c for p, c in px.items() if p[1] < rows}
        return tiles, px

    def _render_tone(self, text, name, keep_tail=False, narrow=False):
        """A label (title or not) in the `tone` sheet (tools/tone_font.py),
        its glyphs copied with their own edge, ink and shadow, the line's
        baseline on row `tone.baseline`. `center`, `left` and `down` place it
        as they do the Alagard labels (x measured on the ink, the edge column
        included); tails that `down` pushes out of the strip are shortened as
        theirs are."""
        import tone_font
        spec = self.tone_spec
        sheet = (self.tone_narrow if narrow or any(p.match(name) for p in self.tone_narrow_names)
                 else self.tone)
        line, _ = tone_font.set_line(text, sheet, spec.get('gap', 0))
        dy = spec['baseline'] - spec.get('sheet_baseline', 10)
        dy += next((d for pat, d in self.down if pat.match(name)), 0)
        # `tall` labels may run into a third tile row (two descriptors, the
        # second drawn two rows down by the label's wrapper) rather than lose
        # a tail.
        rows = 24 if any(p.match(name) for p in self.tone_tall) else self.ROWS
        carry_into = self.tone_carry.get(name)
        if carry_into:
            rows = 24                 # the tail is cut off below and drawn in carry_into's strip
        excess = max((y for _, y in line), default=0) + dy - (rows - 1)
        if excess > 0:
            # Drop the rows just under the baseline (sheet rows), so a tail
            # keeps its end.
            sb = spec.get('sheet_baseline', 10)
            line = {(x, y if y <= sb else y - excess): t for (x, y), t in line.items()
                    if not sb < y <= sb + excess}
        top = min((y for _, y in line), default=0) + dy
        if top < 0:
            raise ValueError(f'"{text}" has pixels above the strip (row {top})')
        left = min((x for x, _ in line), default=0)
        right = max((x for x, _ in line), default=0)
        x0 = 0
        for pat, cx in self.center:
            if pat.match(name):
                x0 = max(0, round(cx - (right - left + 1) / 2))
        for pat, lx in self.left:
            if pat.match(name):
                x0 = max(0, lx - 1)
        colour = {tone_font.EDGE: spec.get('edge', 1), tone_font.INK: spec.get('ink', 2),
                  tone_font.SHADOW: spec.get('shadow', 3)}
        px = {(x - left + x0, y + dy): colour[t] for (x, y), t in line.items()}
        if carry_into and not keep_tail:
            px = {p: c for p, c in px.items() if p[1] < self.ROWS}
        for source, target in self.tone_carry.items():
            if target == name:
                # The tail of the label drawn two tile rows above, on this
                # strip's empty top rows (the same column, the same x0).
                _, above = self._render_tone(self._carry_text[source], source, keep_tail=True)
                own_top = min((q[1] for q in px), default=self.ROWS)
                for (x, y), c in above.items():
                    if y >= self.ROWS:
                        if y - self.ROWS >= own_top:
                            raise ValueError(f'{source}\'s tail reaches {name}\'s ink')
                        px[(x, y - self.ROWS)] = c
        width_px = max((p[0] for p in px), default=0) + 1
        return max(1, (width_px + 7) // 8), px

    def _ink_ttf(self, text):
        from PIL import Image, ImageDraw
        im = Image.new('L', (8 * 64, self.ROWS), 0)
        d = ImageDraw.Draw(im)
        d.fontmode = '1'
        d.text((0, self.y), text, font=self.font, fill=255)
        m = im.load()
        return {(x, y) for y in range(self.ROWS) for x in range(im.width) if m[x, y]}

    def _ink_condensed(self, text):
        kern = self.cfg.get('kern', {})
        ink, x = set(), 0
        for k, ch in enumerate(text):
            if ch not in self.glyphs:
                raise ValueError(f'{ch!r} is not in the condensed label font')
            rows = self.glyphs[ch]
            ink |= {(x + i, y) for y, r in enumerate(rows) for i, c in enumerate(r) if c == '#'}
            x += len(rows[0]) + self.gap + kern.get(text[k:k + 2], 0)
        return ink

    def render(self, text, name='', narrow=False):
        if '|' in text or '@' in text:
            raise ValueError('the label font takes one plain line')
        face = self._face(name)
        if face is not None:
            if 'sheet' in face[1]:
                import tone_font
                return tone_font.render(text, *face, rows=face[1].get('rows', self.ROWS))
            return self._render_face(text, *face)
        if self.tone is not None:
            if name in self.tone_carry:
                self._carry_text[name] = text
            for source, target in self.tone_carry.items():
                if target == name and source not in self._carry_text:
                    raise ValueError(f'{source} (carried into {name}) must come first in its file')
            return self._render_tone(text, name, narrow=narrow)
        ink = self._ink_ttf(text) if any(p.match(name) for p in self.titles) else self._ink_condensed(text)
        if any(y < 1 or y > self.ROWS - 2 for _, y in ink):
            raise ValueError(f'"{text}" has ink outside rows 1-{self.ROWS - 2}')
        left = min((x for x, _ in ink), default=0)
        right = max((x for x, _ in ink), default=0)
        x0 = 1
        for pat, cx in self.center:
            if pat.match(name):
                x0 = max(1, round(cx - (right - left + 1) / 2))
        for pat, lx in self.left:
            if pat.match(name):
                x0 = max(1, lx)
        dy = next((d for pat, d in self.down if pat.match(name)), 0)
        if dy:
            # Tails that would leave the strip are shortened: the rows just under
            # the baseline go, so a tail keeps its end (g its hook).
            base = self.cfg.get('baseline_row', 11)
            excess = max((y for _, y in ink), default=0) + dy - (self.ROWS - 2)
            if excess > 0:
                ink = {(x, y if y <= base else y - excess) for x, y in ink
                       if not base < y <= base + excess}
        ink = {(x - left + x0, y + dy) for x, y in ink}
        if any(y > self.ROWS - 2 for _, y in ink):
            raise ValueError(f'"{text}" moved {dy} down has ink below row {self.ROWS - 2}')
        c = self.cfg
        px = {p: c.get('body', 2) for p in ink}
        # The shadow (below and right of the ink) wins over the edge (above and left).
        for colour, steps in ((c.get('shadow', 3), ((1, 0), (0, 1), (1, 1))),
                              (c.get('outline', 1), ((-1, 0), (0, -1), (-1, -1)))):
            for (x, y) in ink:
                for dx, dy in steps:
                    q = (x + dx, y + dy)
                    if q not in px and 0 <= q[1] < self.ROWS and q[0] >= 0:
                        px[q] = colour
        width_px = max((p[0] for p in px), default=0) + 1
        # A last column of only shadow that would cost a whole tile is dropped:
        # the letters stay whole and the label keeps to its column.
        if width_px % 8 == 1 and all(c == self.cfg.get('shadow', 3)
                                     for (x, _), c in px.items() if x == width_px - 1):
            px = {p: c for p, c in px.items() if p[0] < width_px - 1}
            width_px -= 1
        return max(1, (width_px + 7) // 8), px


def tiles_2bpp(width, px):
    """The strip's bytes: W top tiles, then W bottom tiles."""
    data = bytearray()
    for half in (0, 1):
        for t in range(width):
            for row in range(8):
                y = half * 8 + row
                p0 = p1 = 0
                for col in range(8):
                    c = px.get((t * 8 + col, y), 0)
                    p0 |= (c & 1) << (7 - col)
                    p1 |= ((c >> 1) & 1) << (7 - col)
                data += bytes((p0, p1))
    return bytes(data)


def build(lang, out_dir):
    loc = os.path.join(ROOT, 'locales', lang)
    cfg = json.load(open(os.path.join(loc, 'fonts', 'menu_font.json'), encoding='utf-8'))
    bdf = dialogue_font.read_bdf(os.path.join(loc, 'fonts', cfg['bdf']))
    names_cfg = cfg.get('names')
    names_face = (read_narrow_face(os.path.join(loc, 'fonts', names_cfg['sheet']), names_cfg)
                  if names_cfg else None)
    label_cfg_path = os.path.join(loc, 'fonts', 'label_font.json')
    label_font = (LabelFont(loc, json.load(open(label_cfg_path, encoding='utf-8')))
                  if os.path.exists(label_cfg_path) else None)
    today = datetime.date.today().isoformat()
    tables = sorted(f for f in os.listdir(os.path.join(loc, 'text', 'menutext'))
                    if f.endswith('.asm')) if os.path.isdir(os.path.join(loc, 'text', 'menutext')) else []
    str_dir = os.path.join(loc, 'text', 'menutext', 'strings')
    str_files = sorted(f for f in os.listdir(str_dir) if f.endswith('.asm')) if os.path.isdir(str_dir) else []
    strip_out = [f'; Made by tools/menu_vwf.py for {lang} on {today}; do not edit. Menu text strips\n',
                 f'; (2bpp, W top tiles then W bottom tiles), placed from ${STRIPS_START:06X} by build.asm.\n\n']
    addr = STRIPS_START
    rendered = {}
    too_wide = []

    def alloc_strip(strip_label, data):
        nonlocal addr
        if (addr & 0xFFFF) + len(data) > 0x10000:
            pad = 0x10000 - (addr & 0xFFFF)
            addr += pad
            strip_out.append(f'  .fill {pad}, $00 ; to the end of the bank\n* = ${addr:06X}\n')
        elif (addr & 0xFFFF) == 0 and addr != STRIPS_START:
            strip_out.append(f'* = ${addr:06X} ; a new bank (64tass warns if data runs on into it)\n')
        strip_addr = addr
        strip_out.append(f'{strip_label} ; ${strip_addr:06X}\n')
        for i in range(0, len(data), 16):
            strip_out.append('  .byte ' + ', '.join(f'${b:02X}' for b in data[i:i + 16]) + '\n')
        addr += len(data)
        if addr > 0x500000:
            sys.exit(f'menu text strips end at ${addr:06X}, past bank $4F')
        tag = 0xF0 | ((strip_addr >> 16) - 0x40)
        return tag, strip_addr

    os.makedirs(os.path.join(out_dir, 'text', 'menutext'), exist_ok=True)
    for name in tables:
        src = os.path.join(loc, 'text', 'menutext', name)
        table = read_table(src)
        vanilla = [label for label, _ in read_table(os.path.join(ROOT, 'text', 'menutext', name))]
        labels = [label for label, _ in table]
        if labels != vanilla:
            missing = [l for l in vanilla if l not in labels]
            extra = [l for l in labels if l not in vanilla]
            sys.exit(f'locales/{lang}/text/menutext/{name}: labels differ from text/menutext/{name} '
                     f'(missing {missing[:5]}, extra {extra[:5]}, or the order)')
        stem = name[:-4]
        wrap_tiles = 8 if stem == 'ItemDescriptions' else None
        lines = [f'; Made by tools/menu_vwf.py from locales/{lang}/text/menutext/{name} on {today}; do not edit.\n',
                 '; Each label: a 4-byte menu text descriptor ($F0|(bank-$40), width in tiles, <>strip, 0, 0);\n',
                 '; the strips are in VWFStrips.asm.\n\n']
        for label, text in table:
            try:
                face = names_face if names_face and stem in names_cfg['tables'] else bdf
                width, px = render(text, face, cfg, wrap_tiles=wrap_tiles)
            except ValueError as e:
                sys.exit(f'locales/{lang}/text/menutext/{name}: {label}: {e}')
            strip = f'vwf{stem}_{label}'
            if stem in FIELD_WIDTHS and width > FIELD_WIDTHS[stem][0]:
                too_wide.append(f'{stem}.{label}: "{text}" is {width} tiles; {FIELD_WIDTHS[stem][1]} fits {FIELD_WIDTHS[stem][0]}')
            if stem in FIELD_RIGHT_EDGES and px:
                right = max(x for x, _ in px)
                if right > FIELD_RIGHT_EDGES[stem][0]:
                    too_wide.append(f'{stem}.{label}: "{text}" reaches pixel {right}; '
                                    f'{FIELD_RIGHT_EDGES[stem][1]}: at most {FIELD_RIGHT_EDGES[stem][0]}')
            tag, _ = alloc_strip(strip, tiles_2bpp(width, px))
            rendered[strip] = (text, width, px)
            lines.append(f'{label} .byte ${tag:02X}, {width} ; "{text}"\n  .word <>{strip}\n  .byte $00, $00\n')
        with open(os.path.join(out_dir, 'text', 'menutext', name), 'w', encoding='utf-8') as f:
            f.writelines(lines)

    # The tone copies of name tables (menu_font.json "tone"): each name again,
    # in the menu-8x16 tone sheet, for the screens that show one name large
    # (the status screen's header, the castle screen's title). Each name is set
    # in the regular sheet if it fits the table's widest field there (px), else
    # in the narrow one (squeezed if need be): each of those screens shows one name, so the faces
    # never sit side by side. Tone<Table>.asm has the same labels and 6-byte
    # entries as <Table>.asm, so a pointer into one maps to the other by its
    # offset (rlVWFToneName).
    tone_cfg = cfg.get('tone')
    if tone_cfg:
        import tone_font
        regular = tone_font.read_sheet(os.path.join(loc, 'fonts', tone_cfg['sheet']))
        narrow = tone_font.read_sheet(os.path.join(loc, 'fonts', tone_cfg['narrow']))
        for stem, field in tone_cfg['tables'].items():
            max_px = field['px'] if isinstance(field, dict) else field
            table_spec = dict(tone_cfg, **({'baseline': field['baseline']}
                                           if isinstance(field, dict) and 'baseline' in field else {}))
            name = stem + '.asm'
            lines = [f'; Made by tools/menu_vwf.py from locales/{lang}/text/menutext/{name} on {today}; do not edit.\n',
                     f'; {stem} in the menu-8x16 tone sheet (menu_font.json "tone"): descriptors as in {name}.\n\n']
            for label, text in read_table(os.path.join(loc, 'text', 'menutext', name)):
                # The regular sheet, else the narrow one, else the narrow one
                # with `squeeze_gap` (a glyph's shadow column on the next one's
                # edge column): the first that fits.
                tiers = [(regular, tone_cfg.get('gap', 0)), (narrow, tone_cfg.get('gap', 0))]
                if 'squeeze_gap' in tone_cfg:
                    tiers.append((narrow, tone_cfg['squeeze_gap']))
                try:
                    face, gap = next(((f, g) for f, g in tiers
                                      if tone_font.set_line(text, f, g)[1] <= max_px), tiers[-1])
                    width, px = (tone_font.render(text, face, dict(table_spec, gap=gap))
                                 if text.strip() else (1, {}))
                except ValueError as e:
                    sys.exit(f'locales/{lang}/text/menutext/{name}: {label} (tone): {e}')
                right = max((x for x, _ in px), default=0) + 1
                if right > max_px:
                    too_wide.append(f'Tone{stem}.{label}: "{text}" is {right} px squeezed in the narrow tone sheet; '
                                    f'its field fits {max_px}')
                strip = f'vwfTone{stem}_{label}'
                tag, _ = alloc_strip(strip, tiles_2bpp(width, px))
                rendered[strip] = (text, width, px)
                lines.append(f'{label} .byte ${tag:02X}, {width} ; "{text}"\n  .word <>{strip}\n  .byte $00, $00\n')
            with open(os.path.join(out_dir, 'text', 'menutext', 'Tone' + name), 'w', encoding='utf-8') as f:
                f.writelines(lines)

    if str_files:
        os.makedirs(os.path.join(out_dir, 'text', 'menutext', 'strings'), exist_ok=True)
    dedup_strips = {}
    for fname in str_files:
        van_path = os.path.join(ROOT, 'text', 'menutext', 'strings', fname)
        loc_path = os.path.join(str_dir, fname)
        if not os.path.exists(van_path):
            sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: no matching vanilla file')
        van_entries = read_strings(van_path)
        van_names = {n for n, _, _, _ in van_entries}
        loc_entries = read_strings(loc_path)
        overrides = {}
        for n, raw, _, _ in loc_entries:
            if n not in van_names:
                sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: unknown constant {n}')
            overrides[n] = raw
        if fname == 'DataWindow.asm':
            # The data window's chapter titles come from the title cards' source.
            import chapter_titles
            titles_path = os.path.join(loc, 'text', 'ChapterTitles.txt')
            if os.path.exists(titles_path):
                for i, (_, title) in enumerate(chapter_titles.read_titles(titles_path)):
                    n = f'strDataWindowChapter{i:02d}TitleText'
                    if n in van_names:
                        overrides.setdefault(n, title.replace('"', '""'))
        out_lines = [f'; Made by tools/menu_vwf.py from locales/{lang}/text/menutext/strings/{fname} on {today}; do not edit.\n\n']
        for name, van_raw, has_nl, orig_bytes in van_entries:
            if name not in overrides:
                out_lines.append(f'{name} = "{van_raw}"\n')
                continue
            ov_raw = overrides[name]
            if ov_raw.endswith('\\n') != has_nl:
                sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: {name}: trailing \\n must match vanilla (has_nl={has_nl})')
            body = (ov_raw[:-2] if has_nl else ov_raw).replace('""', '"')
            kept_bytes = len(body) * 2 + (2 if has_nl else 0)
            if body and all(ch in KEPT_SJIS for ch in body) and kept_bytes == orig_bytes:
                out_lines.append(f'{name} = "{ov_raw}"\n')
                continue
            split_rule = next((r for r in STRING_SPLITS if r[0].match(name)), None)
            if split_rule is not None:
                parts = body.split('|')
                if len(parts) != 2:
                    sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: {name}: expected "Part1|Part2"')
                if orig_bytes < 8:
                    sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: {name}: vanilla string is {orig_bytes} bytes (< 8) for split descriptor')
                _, max_w1, max_w2, desc_note = split_rule
                try:
                    w1, px1 = render(parts[0], bdf, cfg)
                    w2, px2 = render(parts[1], bdf, cfg)
                except ValueError as e:
                    sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: {name}: {e}')
                if w1 > max_w1:
                    too_wide.append(f'strings/{fname}.{name}: "{parts[0]}" is {w1} tiles; {desc_note} fits {max_w1}')
                if w2 > max_w2:
                    too_wide.append(f'strings/{fname}.{name}: "{parts[1]}" is {w2} tiles; {desc_note} fits {max_w2}')
                s1 = f'vwfStr_{name}_1'
                t1, a1 = alloc_strip(s1, tiles_2bpp(w1, px1))
                rendered[s1] = (parts[0], w1, px1)
                if parts[1] in dedup_strips:
                    t2, a2, w2 = dedup_strips[parts[1]]
                else:
                    s2 = f'vwfStr_Split_{parts[1]}'
                    t2, a2 = alloc_strip(s2, tiles_2bpp(w2, px2))
                    dedup_strips[parts[1]] = (t2, a2, w2)
                    rendered[s2] = (parts[1], w2, px2)
                desc = (bytes([t1, min(w1, 255), a1 & 0xFF, (a1 >> 8) & 0xFF,
                               t2, min(w2, 255), a2 & 0xFF, (a2 >> 8) & 0xFF])
                        + bytes(orig_bytes - 8))
                out_lines.append(f'{name} = x"{desc.hex().upper()}" ; "{parts[0]}" ({w1}) | "{parts[1]}" ({w2})\n')
                continue
            min_bytes = 6 if has_nl else 4
            if orig_bytes < min_bytes:
                sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: {name}: vanilla string is {orig_bytes} bytes (< {min_bytes}) and cannot hold a 4-byte VWF descriptor')
            wrap_tiles = None
            for pat, wt, _ in STRING_WRAPS:
                if pat.match(name):
                    wrap_tiles = wt
                    break
            try:
                if label_font and label_font.wants(name):
                    width, px = label_font.render(body, name)
                else:
                    width, px = render(body, bdf, cfg, wrap_tiles=wrap_tiles)
            except ValueError as e:
                sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: {name}: {e}')
            for pat, max_w, desc_note in STRING_WIDTHS:
                if pat.match(name):         # the first rule that names the string decides
                    if width > max_w:
                        too_wide.append(f'strings/{fname}.{name}: "{body}" is {width} tiles; {desc_note} fits {max_w}')
                    break
            if any(y >= 16 for _, y in px):
                # A line three tile rows tall: two descriptors, the top 16 rows and
                # the rest, drawn two tile rows apart (rlVWFDrawDataChapterTitle).
                if orig_bytes < 8:
                    sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: {name}: vanilla string is '
                             f'{orig_bytes} bytes (< 8) for a two-part descriptor')
                parts = []
                for k, lo in enumerate((0, 16)):
                    part = {(x, y - lo): c for (x, y), c in px.items() if lo <= y < lo + 16}
                    s_k = f'vwfStr_{name}_{k + 1}'
                    t_k, a_k = alloc_strip(s_k, tiles_2bpp(width, part))
                    rendered[s_k] = (body, width, part)
                    parts.append(bytes([t_k, min(width, 255), a_k & 0xFF, (a_k >> 8) & 0xFF]))
                desc = parts[0] + parts[1] + bytes(orig_bytes - 8)
                out_lines.append(f'{name} = x"{desc.hex().upper()}" ; "{body}" ({width} tiles, 3 rows)\n')
                continue
            strip = f'vwfStr_{name}'
            tag, strip_addr = alloc_strip(strip, tiles_2bpp(width, px))
            rendered[strip] = (body, width, px)
            desc = bytes([tag, min(width, 255), strip_addr & 0xFF, (strip_addr >> 8) & 0xFF]) + bytes(orig_bytes - 4)
            out_lines.append(f'{name} = x"{desc.hex().upper()}" ; "{body}" ({width} tiles)\n')
        with open(os.path.join(out_dir, 'text', 'menutext', 'strings', fname), 'w', encoding='utf-8') as f:
            f.writelines(out_lines)

    strip_out.append(f'.cerror * != ${addr:06X}, "VWFStrips.asm address mismatch with menu_vwf.py"\n')
    with open(os.path.join(out_dir, 'text', 'menutext', 'VWFStrips.asm'), 'w', encoding='utf-8') as f:
        f.writelines(strip_out)
    with open(os.path.join(out_dir, 'text', 'menutext', 'too_wide.txt'), 'w', encoding='utf-8') as f:
        f.write(''.join(t + '\n' for t in too_wide))
    if too_wide:
        print(f'warning: {len(too_wide)} menu strings are wider than their field (not drawn) or run into the next field'
              f' (listed in {os.path.relpath(os.path.join(out_dir, "text", "menutext", "too_wide.txt"), ROOT)})')
    return rendered


def preview(rendered, path):
    from PIL import Image
    pal = [(0, 0, 0), (88, 96, 96), (248, 248, 248), (32, 32, 40)]
    items = list(rendered.values())
    cols = 4
    w = max((r[1] for r in items), default=1) * 8 + 8
    rows = (len(items) + cols - 1) // cols
    im = Image.new('RGB', (cols * w, rows * 16), (40, 56, 88))
    for k, (text, width, px) in enumerate(items):
        ox, oy = (k % cols) * w, (k // cols) * 16
        for (x, y), c in px.items():
            if 0 <= y < 16 and c:
                im.putpixel((ox + x, oy + y), pal[c])
    im.resize((im.width * 2, im.height * 2), Image.NEAREST).save(path)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('lang')
    ap.add_argument('out_dir')
    ap.add_argument('--preview')
    args = ap.parse_args()
    rendered = build(args.lang, args.out_dir)
    print(f'{len(rendered)} menu strings rendered')
    if args.preview:
        preview(rendered, args.preview)
    return 0


if __name__ == '__main__':
    sys.exit(main())
