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
    (re.compile(r'^strDataWindowChapter.*GoalText$'), 16, 'data window chapter goal slot (16 tiles)'),
    (re.compile(r'^strDataWindow(OwnArmy|Enemy|Allied|Neutral)Text$'), 6, 'data window relation slots (6 tiles)'),
    (re.compile(r'^strSkillName'), 8, 'skill/status detail name slot (8 tiles)'),
    (re.compile(r'^strSkillDescription'), 30, 'skill/status description box (3x10 tiles)'),
    (re.compile(r'^strCondition.*Text$'), 6, 'status/castle condition slot (6 tiles)'),
    (re.compile(r'^strOptionsMenu.*Description$'), 45, 'options description box (5x9 tiles)'),
    (re.compile(r'^strOptionsMenuCaption'), 10, 'options choice caption slot (10 tiles)'),
    (re.compile(r'^strOptionsMenu.*(ValueText|RealText|FastText|CleverText|NormalText|StereoText|MonoText|Animation.*Text|SaveFile.*Text)$'),
     6, 'options value/highlight slots (6 tiles)'),
    (re.compile(r'^strOptionsMenu.*Label$'), 9, 'options label slots (9 tiles)'),
    (re.compile(r'^strDataWindow(Goal|Turn|Army|Units|Castle)Text$'), 4, 'data window 4-tile label slots'),
    (re.compile(r'^strDataWindow(Leader|Relation)Text$'), 5, 'data window 5-tile label slots'),
    (re.compile(r'^strDataWindowLeaderUnitText$'), 8, 'data window detail leader label slot (8 tiles)'),
    (re.compile(r'^strDataWindowNo(Units|LeaderUnit)Text$'), 11, 'data window detail empty slot (11 tiles)'),
    (re.compile(r'^strItemWindow(Hit|Might|Range|Weight)LabelText$'), 4, 'item window stat label slots (4 tiles)'),
    (re.compile(r'^strItemWindow(NoItems|PressB)Text$'), 16, 'item window empty-list slots (16 tiles)'),
    (re.compile(r'^strStatusScreenDeadText$'), 6, 'status screen condition slot (6 tiles)'),
    (re.compile(r'^strStatusScreen(Attack|Commander|Condition|Sword)Label$'), 5, 'status screen 5-tile label slots'),
    (re.compile(r'^strStatusScreenThunderLabel$'), 6, 'status screen Thunder label slot (6 tiles)'),
    (re.compile(r'^strStatusScreen(Range|Avoid|Army|Lover|Talk|Move|ArenaLevel|Lance|Staff|Wind|Light|Dark)Label$'),
     4, 'status screen 4-tile label slots'),
    (re.compile(r'^strStatusScreen(Hit|Strength|Magic|Skill|Speed|Luck|Defense|Resistance|Gold|Axe|Bow|Fire)Label$'),
     3, 'status screen 3-tile label slots'),
    (re.compile(r'^strStatusScreenItem(Hit|Weight)Label$'), 3, 'status screen item 3-tile label slots'),
    (re.compile(r'^strStatusScreenItem(Might|Range)Label$'), 4, 'status screen item 4-tile label slots'),
    (re.compile(r'^strStatusScreen(Personal|Class)SkillText$'), 10, 'status screen skill type slot (10 tiles)'),
    (re.compile(r'^strSkillWindowNoHoldersText$'), 11, 'skill window no-holders slot (11 tiles)'),
    (re.compile(r'^strCastleUnitCommand(Sortie|Guard|ClassChange|Town|Staff|Dance|Give)Text$'),
     10, 'castle unit command slot (10 tiles)'),
    (re.compile(r'^strAuguryTopic.*Text$'), 8, 'castle augury topic row slot (8 tiles)'),
    (re.compile(r'^strUnitWindowSkillsSortLabelText$'), 4, 'unit window skills sort label slot (4 tiles)'),
    (re.compile(r'^strOptionsMenuChoices(RealFast|NormalClever)$'), 10, 'options choice slot (10 tiles)'),
    (re.compile(r'^strCastleInfoLineTurnsLeftText$'), 4, 'castle turns left slot (4 tiles)'),
    (re.compile(r'^strCastleYesNoText$'), 10, 'castle yes/no option bar slot (10 tiles)'),
    (re.compile(r'^strDepotOptionsText$'), 10, 'castle depot option bar slot (10 tiles)'),
    (re.compile(r'^str(Item|Secondhand)ShopOptionsText$'), 10, 'castle shop option bar slot (10 tiles)'),
    (re.compile(r'^strArena(FightQuit|StartQuit)Text$'), 10, 'arena option bar slot (10 tiles)'),
    (re.compile(r'^strArena(LeaveContinue|StartQuit)ChangeWeaponText$'), 17, 'arena submenu bar slot (17 tiles)'),
    (re.compile(r'^strArenaBToQuitText$'), 12, 'arena B to quit slot (12 tiles)'),
    (re.compile(r'^strRevive(ScreenWhom|ScreenNobody|MenuReviveThem|MenuConfirm|MenuWhom)Text$'),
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
    for (ix, iy) in ink:
        for dx, dy in N8:
            q = (ix + dx, iy + dy)
            if q not in ink and 0 <= q[1] < 16:
                px.setdefault(q, cfg.get('outline', 3))
    width_px = max((p[0] for p in px), default=0) + 1
    if wrap_tiles is not None:
        width_px = max(width_px, len(lines) * stride_px)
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
                width, px = render(text, bdf, cfg, wrap_tiles=wrap_tiles)
            except ValueError as e:
                sys.exit(f'locales/{lang}/text/menutext/{name}: {label}: {e}')
            strip = f'vwf{stem}_{label}'
            if stem in FIELD_WIDTHS and width > FIELD_WIDTHS[stem][0]:
                too_wide.append(f'{stem}.{label}: "{text}" is {width} tiles; {FIELD_WIDTHS[stem][1]} fits {FIELD_WIDTHS[stem][0]}')
            tag, _ = alloc_strip(strip, tiles_2bpp(width, px))
            rendered[strip] = (text, width, px)
            lines.append(f'{label} .byte ${tag:02X}, {width} ; "{text}"\n  .word <>{strip}\n  .byte $00, $00\n')
        with open(os.path.join(out_dir, 'text', 'menutext', name), 'w', encoding='utf-8') as f:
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
                width, px = render(body, bdf, cfg, wrap_tiles=wrap_tiles)
            except ValueError as e:
                sys.exit(f'locales/{lang}/text/menutext/strings/{fname}: {name}: {e}')
            for pat, max_w, desc_note in STRING_WIDTHS:
                if pat.match(name) and width > max_w:
                    too_wide.append(f'strings/{fname}.{name}: "{body}" is {width} tiles; {desc_note} fits {max_w}')
                    break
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
        print(f'warning: {len(too_wide)} menu strings are wider than their field and will not be drawn '
              f'(listed in {os.path.relpath(os.path.join(out_dir, "text", "menutext", "too_wide.txt"), ROOT)})')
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
