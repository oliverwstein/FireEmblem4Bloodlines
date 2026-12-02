#!/usr/bin/env python3
"""Redraw label art in a language's copies of vanilla 2bpp tile sheets.

usage: tools/label_art.py LANG [--preview OUT.png]

Some labels are art in a sheet that code or a tilemap draws by tile number
(the battle forecast's 攻撃/守備/命中 in gcMenuLabelsAndIcons, the castle
town's buttons in ShopLabels). A language replaces the art: this reads
locales/LANG/fonts/label_art.json, one entry per vanilla sheet, and writes
locales/LANG/<sheet> (and any layout CSV it changes) from the vanilla files.
Text is drawn in the label font (locales/LANG/fonts/label_font.json: its
`tone` sheet, the narrow cut where a fixed run is too narrow or the run says
"narrow": true; Alagard's condensed face without one; edge 1, ink 2, shadow
3, the vanilla label art's colours),
`down` pixels lower than the font's 16-row strip (a run's own "down" wins).
Shadow pixels below the run are dropped, so a descender may lose its last
row; any other pixel past the run is an error.

A run names its tiles in one of two ways:

  - "tiles": [[top row], [bottom row]], sheet tile numbers (decimal), where
    code draws a fixed run (the forecast). The text is centred in them.

  - "row" and "centre" (or "right"), where a layout CSV places the label: the sheet's
    "layout" gives the CSV, the tile number of the sheet's first tile in it
    ("base"), the entry's palette and flags ("entry", as in the CSV: "7p")
    and the "fill" entry. The run's cells on tilemap rows `row` and
    `row` + 1 are as many columns as the text covers with its centre at
    pixel x `centre` (or its ink ending just before pixel x `right`), and
    take tiles from the sheet's "free" list ([first, last] ranges, all
    cleared first) in order. The layout's "clear_rows" are set to "fill"
    before the runs are placed, and then its "cells" ([row, column, entry],
    for tiles the labels sit beside) are set.

build.py builds a changed sheet (a plain one, or a gfx/build/ one, which it
recompresses into bank $71) and layout CSVs (grid layers; a compressed
tilemap moves to bank $71 too) per language.
Fails on text wider than its run, or on running out of free tiles.

--preview writes every run at 4x in grey to OUT.png.
"""
import argparse
import json
import os
import sys

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
GREYS = [(40, 40, 48), (120, 112, 104), (248, 248, 248), (16, 16, 16)]


def tile_origin(sheet, t):
    cols = sheet.width // 8
    return t % cols * 8, t // cols * 8


def clear_tile(px, sheet, t):
    x0, y0 = tile_origin(sheet, t)
    for y in range(8):
        for x in range(8):
            px[x0 + x, y0 + y] = 0


def draw(lang):
    """{sheet rel: (Image, [(text, tile rows)])} and {layout rel: [CSV lines]}."""
    import label_font
    font = label_font.label_font(lang)
    spec = json.load(open(os.path.join(ROOT, 'locales', lang, 'fonts', 'label_art.json'), encoding='utf-8'))
    sheets, layouts = {}, {}
    for rel, cfg in spec.items():
        if rel.startswith('_'):
            continue
        sheet = Image.open(os.path.join(ROOT, rel))
        px = sheet.load()
        down = cfg.get('down', 0)
        free = [t for a, b in cfg.get('free', []) for t in range(a, b + 1)]
        for t in free:
            clear_tile(px, sheet, t)
        layout = cfg.get('layout')
        if layout:
            lines = open(os.path.join(ROOT, layout['csv']), encoding='utf-8').read().splitlines()
            cells = [line.split(',') for line in lines]
            for r in layout.get('clear_rows', []):
                cells[r] = [layout['fill']] * len(cells[r])
            for r, c, entry in layout.get('cells', []):
                cells[r][c] = entry
        drawn = []
        for run in cfg['runs']:
            text = run['text']
            _, strip = font.render(text, narrow=run.get('narrow', False))
            ink_w = max(x for x, _ in strip) + 1
            if 'tiles' in run:
                rows = run['tiles']
                width = 8 * len(rows[0])
                if ink_w > width and font.tone is not None and not run.get('narrow'):
                    # The narrow cut of the tone sheet when the regular one is too wide.
                    _, strip = font.render(text, narrow=True)
                    ink_w = max(x for x, _ in strip) + 1
                if ink_w > width:
                    sys.exit(f'{rel}: "{text}" is {ink_w} px wide; its run is {width}')
                for row in rows:
                    for t in row:
                        clear_tile(px, sheet, t)
                left = (width - ink_w) // 2           # x of the ink in the run
            else:
                if 'right' in run:
                    start = run['right'] - ink_w      # x of the ink on the tilemap
                else:
                    start = run['centre'] - ink_w // 2
                col0, col1 = start // 8, (start + ink_w - 1) // 8
                rows = []
                for r in range(2):
                    row = []
                    for col in range(col0, col1 + 1):
                        if not free:
                            sys.exit(f'{rel}: no free tiles left for "{text}"')
                        t = free.pop(0)
                        row.append(t)
                        cells[run['row'] + r][col] = f'{layout["base"] + t:X}:{layout["entry"]}'
                    rows.append(row)
                left = start - 8 * col0
            run_down = run.get('down', down)
            for (x, y), c in strip.items():
                cx, cy = x + left, y + run_down
                if cy >= 8 * len(rows):
                    if c == 3:
                        continue                  # a descender's shadow: dropped
                    sys.exit(f'{rel}: "{text}" reaches row {cy}; its run has {8 * len(rows)}')
                x0, y0 = tile_origin(sheet, rows[cy // 8][cx // 8])
                px[x0 + cx % 8, y0 + cy % 8] = c
            drawn.append((text, rows))
        sheets[rel] = (sheet, drawn)
        if layout:
            layouts[layout['csv']] = [','.join(c) for c in cells]
    return sheets, layouts


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('lang')
    ap.add_argument('--preview')
    args = ap.parse_args()
    sheets, layouts = draw(args.lang)
    if args.preview:
        runs = [(s, rows) for s, drawn in sheets.values() for _, rows in drawn]
        w = max(8 * len(rows[0]) for _, rows in runs)
        img = Image.new('RGB', ((w + 4) * len(runs), 16), (255, 0, 0))
        for i, (s, rows) in enumerate(runs):
            for ry, row in enumerate(rows):
                for rx, t in enumerate(row):
                    x0, y0 = tile_origin(s, t)
                    for y in range(8):
                        for x in range(8):
                            img.putpixel((i * (w + 4) + 8 * rx + x, 8 * ry + y), GREYS[s.getpixel((x0 + x, y0 + y))])
        img.resize((img.width * 4, img.height * 4), Image.NEAREST).save(args.preview)
        return
    for rel, (sheet, drawn) in sheets.items():
        dst = os.path.join(ROOT, 'locales', args.lang, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        sheet.save(dst)
        print(f'locales/{args.lang}/{rel}: {", ".join(t for t, _ in drawn)}')
    for rel, lines in layouts.items():
        dst = os.path.join(ROOT, 'locales', args.lang, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
        print(f'locales/{args.lang}/{rel}')


if __name__ == '__main__':
    main()
