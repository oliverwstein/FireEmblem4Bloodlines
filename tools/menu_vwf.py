#!/usr/bin/env python3
"""Render a language's menu text into tile strips (proportional menu text).

usage: tools/menu_vwf.py LANG OUT_DIR [--preview PNG]

For each name table locales/LANG/text/menutext/<Table>.asm, in the same form
as text/menutext/<Table>.asm (`Label .text "text\\n"`, the same labels in the
same order, so the offset tables generated from the vanilla files still
hold), writes:

  OUT_DIR/text/menutext/<Table>.asm   each label followed by a descriptor
                                      in place of its Shift-JIS text:
                                      .byte $FF, W ; .long strip ; .byte 0, 0
  OUT_DIR/text/menutext/VWFStrips.asm every table's strips, placed from
                                      $410000 (build.asm), none crossing a
                                      bank: DMA reads within one bank

A strip is W tiles wide and two tiles high, 2bpp: the W top tiles, then the
W bottom tiles, so one DMA uploads it to 2W consecutive tiles. The drawer
(engine/localization/vwf_menu_text.asm) writes tile n + i above tile
n + W + i. $FF can't start a Shift-JIS string, so the drawer tells a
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
    'ItemDescriptions': (48, 'status screen item description box, 6 rows of 8 tiles (weapons show 1 row of 8)'),
}
TABLE_LINE = re.compile(r'^(\s*)(\w+)(\s+)\.text\s+"((?:[^"]|"")*)"\s*(;.*)?$')
N8 = [(dx, dy) for dx in (-1, 0, 1) for dy in (-1, 0, 1) if dx or dy]


def read_table(path):
    """[(label, text)] from a `Label .text "..."` file."""
    out = []
    for line in open(path, encoding='utf-8'):
        m = TABLE_LINE.match(line)
        if m:
            out.append((m.group(2), m.group(4).replace('""', '"').replace('\\n', '')))
    return out


def render(text, bdf, cfg):
    """Return (width in tiles, {(x, y): colour}) for one string."""
    base = cfg.get('baseline', 12)
    ink = set()
    x = 1
    for ch in text:
        if ch == ' ':
            x += cfg.get('space', 3)
            continue
        if ord(ch) not in bdf:
            raise ValueError(f'{ch!r} is not in the font')
        _, pts = bdf[ord(ch)]
        if not pts:
            x += cfg.get('space', 3)
            continue
        mn = min(px for px, _ in pts)
        ink |= {(x + px - mn, base + py) for px, py in pts}
        x += max(px for px, _ in pts) - mn + 2      # ink width + 1 shared outline column
    px = {p: cfg.get('body', 2) for p in ink}
    for (ix, iy) in ink:
        for dx, dy in N8:
            q = (ix + dx, iy + dy)
            if q not in ink and 0 <= q[1] < 16:
                px.setdefault(q, cfg.get('outline', 3))
    width_px = max((p[0] for p in px), default=0) + 1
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
    strips = []          # (label, bytes)
    rendered = {}
    too_wide = []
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
        lines = [f'; Made by tools/menu_vwf.py from locales/{lang}/text/menutext/{name} on {today}; do not edit.\n',
                 '; Each label: a menu text descriptor ($FF, width in tiles, strip, 0, 0); the strips\n',
                 '; are in VWFStrips.asm.\n\n']
        for label, text in table:
            try:
                width, px = render(text, bdf, cfg)
            except ValueError as e:
                sys.exit(f'locales/{lang}/text/menutext/{name}: {label}: {e}')
            strip = f'vwf{stem}_{label}'
            if stem in FIELD_WIDTHS and width > FIELD_WIDTHS[stem][0]:
                too_wide.append(f'{stem}.{label}: "{text}" is {width} tiles; {FIELD_WIDTHS[stem][1]} fits {FIELD_WIDTHS[stem][0]}')
            strips.append((strip, tiles_2bpp(width, px)))
            rendered[strip] = (text, width, px)
            lines.append(f'{label} .byte $FF, {width} ; "{text}"\n  .long {strip}\n  .byte $00, $00\n')
        with open(os.path.join(out_dir, 'text', 'menutext', name), 'w', encoding='utf-8') as f:
            f.writelines(lines)
    # Strips, laid out from STRIPS_START so that none crosses a bank.
    out = [f'; Made by tools/menu_vwf.py for {lang} on {today}; do not edit. Menu text strips\n',
           f'; (2bpp, W top tiles then W bottom tiles), placed from ${STRIPS_START:06X} by build.asm.\n\n']
    addr = STRIPS_START
    for label, data in strips:
        if (addr & 0xFFFF) + len(data) > 0x10000:
            pad = 0x10000 - (addr & 0xFFFF)
            addr += pad
            out.append(f'  .fill {pad}, $00 ; to the end of the bank\n* = ${addr:06X}\n')
        elif (addr & 0xFFFF) == 0 and addr != STRIPS_START:
            out.append(f'* = ${addr:06X} ; a new bank (64tass warns if data runs on into it)\n')
        out.append(f'{label} ; ${addr:06X}\n')
        for i in range(0, len(data), 16):
            out.append('  .byte ' + ', '.join(f'${b:02X}' for b in data[i:i + 16]) + '\n')
        addr += len(data)
    if addr > 0x500000:
        sys.exit(f'menu text strips end at ${addr:06X}, past bank $4F')
    with open(os.path.join(out_dir, 'text', 'menutext', 'VWFStrips.asm'), 'w', encoding='utf-8') as f:
        f.writelines(out)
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
