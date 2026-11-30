#!/usr/bin/env python3
"""Captions of the title intro in a localized build: render them from text.

usage: tools/intro_captions.py render LANG [--preview PNG]

The title intro (docs/reference/title.md) shows thirteen one-line captions
under its scenes, each a 256x16 strip of BG1 drawn below scanline 189 by
rlDrawTitleCaptionStrip. The jpn art is gfx/scenes/screens/TitleIntroCaption
NN.png, one per caption, with its own .scene.json.

render draws locales/LANG/gfx/scenes/screens/TitleIntroCaptionNN.png from
locales/LANG/text/IntroCaptions.txt (one caption a line, in order) with the
font and size in locales/LANG/fonts/intro_captions.json, centred on the
screen: a localized build shows every caption at scroll 0
(aTitleCaptionScrolls, engine/title/title_data.asm). build.py packs each PNG
afresh with tools/scene_pack.py into the caption's tile sheet and tilemap
(both compressed; they move to bank $71). The PNG is the art: touch it up by
hand after rendering if a glyph needs it, and render again only to start over.

The letters are anti-aliased white on black like the vanilla captions. While a
caption shows, CGRAM 0-15 hold the grey ramp in RAMP (5-bit levels: index 15
is 25 of 31, and index 1 is black like 0). Each pixel's ink coverage, raised
to 1/gamma, becomes a share of index 15's level, drawn with the index whose
level is nearest. The PNG uses scene_pack's "grey" palette (index i is grey
17 * i). A caption may use at most 64 tiles, its sheet's VRAM budget ($7800-
$7BFF, below the tilemap at $7C00). Tile 0 must be blank: the rows under the
strip show tile 0, and scene_pack numbers tiles in reading order, so tile 0
is the strip's top-left 8x8. A centred caption wider than 240 px would put
ink there (caption 8 of draft C3, 246 px, repeated the top of its "C" along
a row under the strip in Mesen, 2026-11-30), so such a caption is moved
right to start at x = 8; at most 248 px wide, it still fits.
"""

import argparse
import datetime
import json
import os
import sys

from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

CAPTIONS = 13
WIDTH, HEIGHT = 256, 16
MAX_TILES = 64
# CGRAM 0-15 while a caption shows (the same for all thirteen; read in Mesen
# with tools/mesen_title.py), as 5-bit grey levels.
RAMP = [0, 0, 1, 2, 5, 6, 7, 8, 9, 10, 11, 13, 15, 18, 21, 25]


def read_captions(path):
    lines = []
    for n, line in enumerate(open(path, encoding='utf-8'), 1):
        line = line.split('#', 1)[0].strip()
        if line:
            lines.append(line)
    if len(lines) != CAPTIONS:
        sys.exit(f'{path}: {len(lines)} captions; the title intro has {CAPTIONS}')
    return lines


def to_index(cov, gamma):
    """Ramp index for ink coverage 0-255."""
    level = (cov / 255) ** (1 / gamma) * RAMP[-1]
    return min((i for i in range(len(RAMP)) if i != 1), key=lambda i: (abs(RAMP[i] - level), i))


def render_caption(text, fnt, ss, baseline, gamma):
    """The caption as a WIDTH x HEIGHT image of ramp indices, centred."""
    asc, _ = fnt.getmetrics()
    big = Image.new('L', (WIDTH * ss, HEIGHT * ss), 0)
    draw = ImageDraw.Draw(big)
    draw.text((0, 0), text, font=fnt, fill=255)
    box = big.getbbox()
    if not box:
        return Image.new('L', (WIDTH, HEIGHT), 0), 0
    ink_w = box[2] - box[0]
    if ink_w > (WIDTH - 8) * ss:
        sys.exit(f'"{text}" is {ink_w / ss:.0f} px wide; a caption has {WIDTH - 8}')
    # Place the ink centred, on a whole pixel, with the baseline on its row,
    # and clear of the first tile column (tile 0 must stay blank).
    x = max((WIDTH - (ink_w + ss - 1) // ss) // 2, 8) * ss - box[0]
    y = baseline * ss - asc
    big = Image.new('L', (WIDTH * ss, HEIGHT * ss), 0)
    ImageDraw.Draw(big).text((x, y), text, font=fnt, fill=255)
    small = big.resize((WIDTH, HEIGHT), Image.BOX)
    lut = [to_index(v, gamma) for v in range(256)]
    return small.point(lut), ink_w / ss


def tile_count(img):
    tiles = {img.crop((x, y, x + 8, y + 8)).tobytes()
             for y in range(0, HEIGHT, 8) for x in range(0, WIDTH, 8)}
    return len(tiles)


def render(lang, preview=None):
    base = os.path.join(ROOT, 'locales', lang)
    fonts_dir = os.path.join(base, 'fonts')
    cfg = json.load(open(os.path.join(fonts_dir, 'intro_captions.json'), encoding='utf-8'))
    captions = read_captions(os.path.join(base, 'text', 'IntroCaptions.txt'))
    ss = cfg.get('supersample', 4)
    fnt = ImageFont.truetype(os.path.join(fonts_dir, cfg['font']), cfg['px'] * ss)
    if 'weight' in cfg:
        fnt.set_variation_by_axes([cfg['weight']])
    out_dir = os.path.join(base, 'gfx', 'scenes', 'screens')
    os.makedirs(out_dir, exist_ok=True)
    grey = [v for i in range(16) for v in (17 * i,) * 3] + [0] * (768 - 48)
    shots = []
    for n, text in enumerate(captions, 1):
        idx, width = render_caption(text, fnt, ss, cfg['baseline'], cfg.get('gamma', 1.0))
        tiles = tile_count(idx)
        if tiles > MAX_TILES:
            sys.exit(f'caption {n} needs {tiles} tiles; its sheet holds {MAX_TILES}')
        img = Image.new('P', (WIDTH, HEIGHT))
        img.putpalette(grey)
        img.frombytes(idx.tobytes())
        img = img.convert('RGB')
        img.save(os.path.join(out_dir, f'TitleIntroCaption{n:02}.png'))
        shots.append(img)
        print(f'{n:2} {width:5.0f} px {tiles:3} tiles  {text}')
    if preview:
        sheet = Image.new('RGB', (WIDTH, (HEIGHT + 4) * CAPTIONS), (64, 0, 0))
        for i, s in enumerate(shots):
            sheet.paste(s, (0, i * (HEIGHT + 4) + 2))
        sheet.resize((WIDTH * 3, sheet.height * 3), Image.NEAREST).save(preview)
    print(f'{CAPTIONS} captions in {os.path.relpath(out_dir, ROOT)} '
          f'({datetime.date.today().isoformat()})')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = ap.add_subparsers(dest='cmd', required=True)
    r = sub.add_parser('render')
    r.add_argument('lang')
    r.add_argument('--preview')
    args = ap.parse_args()
    if args.cmd == 'render':
        render(args.lang, args.preview)


if __name__ == '__main__':
    main()
