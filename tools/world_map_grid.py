#!/usr/bin/env python3
"""Draw a rendered world map with its 8x8 tile grid, each tile numbered.

usage: python3 tools/world_map_grid.py [--dir DIR] [--scale N] [--all] [--overview N]

Reads DIR/WorldMapRender.png (default .build/eng.worldmap/, where
tools/world_map_render.py writes it) and writes DIR/WorldMapRenderGrid.png: the render at --scale (default 8) over the land
and a tile beyond it (--all: the whole map), with red lines between tiles
(brighter every 16 pixels, the metatile grid) and in each tile:

  x,y     its tile coordinates (pixels / 8; SEA_TILE_SWAPS uses these)
  #n f    its tile number: tiles alike up to a flip share a number, numbered in
          reading order of first use, which is about how the packer numbers
          them; f is the flip (h, v, hv) it is drawn with, if any

A tile nothing else shares (its number seen only once, marked *) is tinted
magenta; one shared by only 2 or 3 cells is tinted a paler blue, as those are
the next to look at. Also writes WorldMapRenderUnique.png: the whole map at
--overview (default 2) with the same tints and no text, to see at a glance
where the tiles go.
"""
import argparse
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TERRAIN_PNG = os.path.join(ROOT, 'gfx', 'scenes', 'worldmap', 'WorldMapTerrain.png')


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--dir', default=os.path.join(ROOT, '.build', 'eng.worldmap'))
    parser.add_argument('--scale', type=int, default=8)
    parser.add_argument('--all', action='store_true')
    parser.add_argument('--overview', type=int, default=2)
    args = parser.parse_args()
    sc = args.scale

    img = Image.open(os.path.join(args.dir, 'WorldMapRender.png')).convert('RGB')
    a = np.array(img)
    ids, uses, cells = {}, {}, {}
    for ty in range(a.shape[0] // 8):
        for tx in range(a.shape[1] // 8):
            t = a[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            forms = {'': t, 'h': t[:, ::-1], 'v': t[::-1], 'hv': t[::-1, ::-1]}
            key = min(f.tobytes() for f in forms.values())
            if key not in ids:
                ids[key] = len(ids)
                uses[key] = 0
            uses[key] += 1
            # Drawn with the flip that turns the first use into this one.
            cells[tx, ty] = (key, forms)
    first = {}
    for (tx, ty), (key, forms) in sorted(cells.items(), key=lambda c: (c[0][1], c[0][0])):
        first.setdefault(key, forms[''].tobytes())

    if args.all:
        x0, y0, x1, y1 = 0, 0, a.shape[1] // 8, a.shape[0] // 8
    else:
        terrain = np.array(Image.open(TERRAIN_PNG))
        ys, xs = np.nonzero(terrain > 1)
        x0, y0 = max(xs.min() // 8 - 1, 0), max(ys.min() // 8 - 1, 0)
        x1, y1 = min(xs.max() // 8 + 2, a.shape[1] // 8), min(ys.max() // 8 + 2, a.shape[0] // 8)
    # Tint each cell by how many cells share its tile.
    TINTS = ((1, (255, 0, 200), 0.45), (3, (40, 120, 255), 0.25))   # (at most this many uses, colour, strength)
    tinted = a.astype(float)
    for (tx, ty), (key, _) in cells.items():
        for most, colour, k in TINTS:
            if uses[key] <= most:
                c = tinted[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
                c[:] = c * (1 - k) + np.array(colour) * k
                break
    tinted = Image.fromarray(tinted.round().astype(np.uint8))
    ov = args.overview
    tinted.resize((tinted.width * ov, tinted.height * ov), Image.NEAREST).save(
        os.path.join(args.dir, 'WorldMapRenderUnique.png'))
    img = tinted

    crop = img.crop((x0 * 8, y0 * 8, x1 * 8, y1 * 8))
    big = crop.resize((crop.width * sc, crop.height * sc), Image.NEAREST)
    d = ImageDraw.Draw(big)
    font = ImageFont.load_default(size=max(sc + 2, 9))
    for tx in range(x0, x1 + 1):
        x = (tx - x0) * 8 * sc
        d.line([(x, 0), (x, big.height)], fill=(255, 0, 0) if tx % 2 == 0 else (200, 60, 60), width=2 if tx % 2 == 0 else 1)
    for ty in range(y0, y1 + 1):
        y = (ty - y0) * 8 * sc
        d.line([(0, y), (big.width, y)], fill=(255, 0, 0) if ty % 2 == 0 else (200, 60, 60), width=2 if ty % 2 == 0 else 1)
    for ty in range(y0, y1):
        for tx in range(x0, x1):
            key, forms = cells[tx, ty]
            flip = next(f for f, t in forms.items() if t.tobytes() == first[key])
            flip = {'': '', 'h': 'h', 'v': 'v', 'hv': 'hv'}[flip]
            px, py = (tx - x0) * 8 * sc + 3, (ty - y0) * 8 * sc + 2
            label = [f'{tx},{ty}', f'#{ids[key]} {flip}'.rstrip() + ('' if uses[key] > 1 else ' *')]
            for i, line in enumerate(label):
                for ox, oy in ((-1, 0), (1, 0), (0, -1), (0, 1)):
                    d.text((px + ox, py + i * (sc + 4) + oy), line, font=font, fill=(255, 255, 255))
                d.text((px, py + i * (sc + 4)), line, font=font, fill=(200, 0, 0))
    out = os.path.join(args.dir, 'WorldMapRenderGrid.png')
    big.save(out)
    print(f'wrote {out}: tiles x {x0}-{x1 - 1}, y {y0}-{y1 - 1} at {sc}x ({big.width}x{big.height}); '
          f'{len(ids)} tile numbers, {sum(1 for k in uses if uses[k] == 1)} used once (marked *, tinted magenta), '
          f'{sum(1 for k in uses if 1 < uses[k] <= 3)} used 2-3 times (tinted blue); and WorldMapRenderUnique.png')


if __name__ == '__main__':
    main()
