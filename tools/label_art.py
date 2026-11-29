#!/usr/bin/env python3
"""Redraw label art in a language's copies of vanilla 2bpp tile sheets.

usage: tools/label_art.py LANG [--preview OUT.png]

Some labels are art in a sheet the code draws by tile number (the battle
forecast's 攻撃/守備/命中 in gcMenuLabelsAndIcons). Where the tile numbers
stay and only the pixels change, a language replaces the art: this reads
locales/LANG/fonts/label_art.json,

    {"gfx/build/C00A2B/gcMenuLabelsAndIcons.2bpp.png": {
        "down": 2,
        "runs": [{"text": "Atk", "tiles": [[4, 5, 6], [20, 21, 22]]}, ...]}}

and for each sheet writes locales/LANG/<sheet> from the vanilla one, each
run's tiles (top row, bottom row; sheet tile numbers, decimal) cleared and
the text drawn across them in the label font (locales/LANG/fonts/
label_font.json, condensed face: edge 1, ink 2, shadow 3, the vanilla label
art's colours), centred, `down` pixels lower than the font's strip (the
vanilla art starts 2 rows down). build.py then recompresses a sheet under
gfx/build/ into bank $71. Fails on text wider than its run.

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


def draw(lang):
    import label_font
    font = label_font.label_font(lang)
    spec = json.load(open(os.path.join(ROOT, 'locales', lang, 'fonts', 'label_art.json'), encoding='utf-8'))
    out = {}
    for rel, cfg in spec.items():
        if rel.startswith('_'):
            continue
        sheet = Image.open(os.path.join(ROOT, rel))
        px = sheet.load()
        down = cfg.get('down', 0)
        for run in cfg['runs']:
            rows = run['tiles']
            width = 8 * len(rows[0])
            if any(len(r) != len(rows[0]) for r in rows):
                sys.exit(f'{rel}: "{run["text"]}": its tile rows differ in length')
            for row in rows:
                for t in row:
                    x0, y0 = tile_origin(sheet, t)
                    for y in range(8):
                        for x in range(8):
                            px[x0 + x, y0 + y] = 0
            _, strip = font.render(run['text'])
            ink_w = max(x for x, _ in strip) + 1
            if ink_w > width:
                sys.exit(f'{rel}: "{run["text"]}" is {ink_w} px wide; its run is {width}')
            dx = (width - ink_w) // 2
            for (x, y), c in strip.items():
                cx, cy = x + dx, y + down
                if cy >= 8 * len(rows):
                    sys.exit(f'{rel}: "{run["text"]}" reaches row {cy}; its run has {8 * len(rows)}')
                x0, y0 = tile_origin(sheet, rows[cy // 8][cx // 8])
                px[x0 + cx % 8, y0 + cy % 8] = c
        out[rel] = (sheet, cfg['runs'])
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('lang')
    ap.add_argument('--preview')
    args = ap.parse_args()
    sheets = draw(args.lang)
    if args.preview:
        runs = [(s, r) for s, rs in sheets.values() for r in rs]
        w = max(8 * len(r['tiles'][0]) for _, r in runs)
        img = Image.new('RGB', ((w + 4) * len(runs), 8 * max(len(r['tiles']) for _, r in runs)), (255, 0, 0))
        for i, (s, r) in enumerate(runs):
            for ry, row in enumerate(r['tiles']):
                for rx, t in enumerate(row):
                    x0, y0 = tile_origin(s, t)
                    for y in range(8):
                        for x in range(8):
                            img.putpixel((i * (w + 4) + 8 * rx + x, 8 * ry + y), GREYS[s.getpixel((x0 + x, y0 + y))])
        img.resize((img.width * 4, img.height * 4), Image.NEAREST).save(args.preview)
        return
    for rel, (sheet, runs) in sheets.items():
        dst = os.path.join(ROOT, 'locales', args.lang, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        sheet.save(dst)
        print(f'locales/{args.lang}/{rel}: {", ".join(r["text"] for r in runs)}')


if __name__ == '__main__':
    main()
