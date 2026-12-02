#!/usr/bin/env python3
"""Draw a language's title on the genealogy wheel (the status screen's holy
blood page, opened with A).

usage: tools/genealogy_title.py LANG TEXT
       tools/genealogy_title.py LANG TEXT --preview OUT.png

The vanilla title, 神々の系図, is art in gcGenealogyWheelTiles: a parchment
plaque on BG1 rows 1-2, columns 9-21, in palette 5. Its tiles left to right
are $110 $111 $119 $112-$118 $119 $11A $11B (and $120-$12B below): the ends,
the plain parchment $119 on both sides, and seven tiles (56 px) of text.

The label font's condensed face is too wide for most titles in 56 px, so the
two $119 columns become text too, in tiles $100-$103 (blank, and in neither
wheel tilemap): 72 px. This writes, under locales/LANG/:
  gfx/build/DD0000/gcGenealogyWheelTiles.4bpp.png   the sheet, title redrawn
  gfx/ui/layouts/GenealogyWheel.csv                 both wheel tilemaps, with
  gfx/ui/layouts/GenealogyWheelLoptous.csv          the new tiles in place
from the vanilla files, each time (edit those, or this tool, not the outputs).
build.py moves the recompressed sheet to bank $71 and builds the tilemaps.

The text is the label font (locales/LANG/fonts/label_font.json: its tone
sheet, the narrow cut if the regular one is too wide; else Alagard's condensed
face) on parchment repeated from $119/$129, in the plaque's colours: ink 1
(dark brown), its shadow below and right 14 (olive), its edge above and left
8 (light). Descenders don't fit: the plaque has 13 rows inside its border.
"""
import argparse
import os
import sys

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))

SHEET = 'gfx/build/DD0000/gcGenealogyWheelTiles.4bpp.png'
LAYOUTS = ['gfx/ui/layouts/GenealogyWheel.csv', 'gfx/ui/layouts/GenealogyWheelLoptous.csv']
ROW, FIRST_COL = 1, 11                  # the text area's top-left cell
TOP = [0x100] + list(range(0x112, 0x119)) + [0x101]
BOTTOM = [0x102] + list(range(0x122, 0x129)) + [0x103]
FILL_TOP, FILL_BOTTOM = 0x119, 0x129
WIDTH = 8 * len(TOP)                    # 72 px
INSIDE = (1, 13)                        # the rows inside the plaque's border
COLOURS = {1: 8, 2: 1, 3: 14}           # label font edge, ink, shadow -> palette 5


def tile_box(t):
    return (t % 16 * 8, t // 16 * 8)


def render(lang, text):
    import label_font
    sheet = Image.open(os.path.join(ROOT, SHEET))
    px = sheet.load()
    font = label_font.label_font(lang)
    width, strip = font.render(text)
    ink_w = max(x for x, _ in strip) + 1
    if ink_w > WIDTH and font.tone is not None:
        # The narrow cut of the tone sheet when the regular one is too wide.
        width, strip = font.render(text, narrow=True)
        ink_w = max(x for x, _ in strip) + 1
    rows = [y for _, y in strip]
    if ink_w > WIDTH:
        sys.exit(f'"{text}" is {ink_w} px wide; the plaque holds {WIDTH}')
    dy = INSIDE[0] - min(rows)
    if max(rows) + dy > INSIDE[1]:
        sys.exit(f'"{text}" is {max(rows) - min(rows) + 1} rows tall (a descender?); '
                 f'the plaque holds {INSIDE[1] - INSIDE[0] + 1}')
    dx = (WIDTH - ink_w) // 2

    # Parchment: $119 over $129 in every column, every other one mirrored.
    for i, (top, bottom) in enumerate(zip(TOP, BOTTOM)):
        for fill, tile in ((FILL_TOP, top), (FILL_BOTTOM, bottom)):
            fx, fy = tile_box(fill)
            tx, ty = tile_box(tile)
            for y in range(8):
                for x in range(8):
                    sx = 7 - x if i % 2 else x
                    px[tx + x, ty + y] = px[fx + sx, fy + y]
    for (x, y), c in strip.items():
        cx, cy = x + dx, y + dy
        tile = (TOP if cy < 8 else BOTTOM)[cx // 8]
        tx, ty = tile_box(tile)
        px[tx + cx % 8, ty + cy % 8] = COLOURS[c]
    return sheet


def write_layouts(lang):
    for rel in LAYOUTS:
        lines = open(os.path.join(ROOT, rel), encoding='utf-8').read().splitlines()
        for r, tiles in ((ROW, TOP), (ROW + 1, BOTTOM)):
            cells = lines[r].split(',')
            for i, t in enumerate(tiles):
                old = cells[FIRST_COL + i]
                cells[FIRST_COL + i] = f'{t:X}' + old[old.index(':'):]
            lines[r] = ','.join(cells)
        out = os.path.join(ROOT, 'locales', lang, rel)
        os.makedirs(os.path.dirname(out), exist_ok=True)
        open(out, 'w', encoding='utf-8').write('\n'.join(lines) + '\n')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('lang')
    ap.add_argument('text')
    ap.add_argument('--preview', help='write the plaque at 4x (in palette 5) to this PNG instead')
    args = ap.parse_args()
    sheet = render(args.lang, args.text)
    if args.preview:
        # In the sheet's own preview colours, which show the layout; the game's
        # are palette 5.
        plaque = Image.new('P', (WIDTH + 32, 16))
        plaque.putpalette(sheet.getpalette())
        row_top = [0x110, 0x111] + TOP + [0x11A, 0x11B]
        row_bottom = [0x120, 0x121] + BOTTOM + [0x12A, 0x12B]
        for i, (a, b) in enumerate(zip(row_top, row_bottom)):
            plaque.paste(sheet.crop(tile_box(a) + (tile_box(a)[0] + 8, tile_box(a)[1] + 8)), (8 * i, 0))
            plaque.paste(sheet.crop(tile_box(b) + (tile_box(b)[0] + 8, tile_box(b)[1] + 8)), (8 * i, 8))
        plaque.resize((plaque.width * 4, plaque.height * 4), Image.NEAREST).save(args.preview)
        return
    out = os.path.join(ROOT, 'locales', args.lang, SHEET)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    sheet.save(out)
    write_layouts(args.lang)
    print(f'locales/{args.lang}/{SHEET} and {len(LAYOUTS)} layouts: "{args.text}"')


if __name__ == '__main__':
    main()
