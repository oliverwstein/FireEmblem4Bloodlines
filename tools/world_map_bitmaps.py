#!/usr/bin/env python3
"""The world map's region bitmap, and previews of it and the terrain bitmap.

usage: python3 tools/world_map_bitmaps.py regions [--out DIR]

gfx/scenes/worldmap/WorldMapTerrain.png is the source: painted by hand in its
palette (the indices in WorldMapTerrain.json). regions_from_terrain() makes the
region bitmap (which nation each pixel is) from it, the region highlights
(gfx/scenes/worldmap/WorldMapHighlights.scene.json) and the map's terrain layer
(gfx/scenes/worldmap/WorldMap.png); tools/world_map_render.py calls it, so the
regions always follow the painted terrain. The regions command writes it, with
previews, to --out (default .build/worldmap/) to look at: the regions over the
map, the terrain with the nations and their borders, and, if
wip/worldmap_bitmaps/WorldMapSprings.json exists, the springs rivers start from.

WorldMapTerrain.png was made once, automatically, from the terrain layer,
the highlights and a high-resolution Jugdral terrain map outside this
repository, then painted by hand; that code is in git history (wip/
worldmap_bitmaps/build_bitmaps.py, generate). How both bitmaps were made,
step by step: docs/reference/worldmap_bitmaps.md.

Needs numpy and scipy besides Pillow.
"""
import argparse
import json
import os
import sys
import tempfile

import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import scene_pack  # noqa: E402

TERRAIN_LAYER = os.path.join(ROOT, 'gfx/scenes/worldmap/WorldMap.png')
TERRAIN_PNG = os.path.join(ROOT, 'gfx/scenes/worldmap/WorldMapTerrain.png')
SPRINGS_JSON = os.path.join(ROOT, 'wip/worldmap_bitmaps/WorldMapSprings.json')
HIGHLIGHTS = os.path.join(ROOT, 'gfx/scenes/worldmap/WorldMapHighlights.scene.json')

# Game map colours
SEA_RAMP = [0x7B8B6A, 0xA4A47B, 0xBDBD94, 0xDED59C, 0xE6D5A4]     # sea stipple, shallow to deep

# Where each highlight (a 256x256 screen picture on the unscrolled BG2) sits on
# the 1024x1024 map: the map scroll it is drawn at. Found by matching each
# highlight's edges to the coastline on the 8-pixel grid; Agustria and Verdane
# agree with the Prologue's WM_SCROLL commands before WM_HIGHLIGHT $01 and $00.
HIGHLIGHT_POS = {
    'Verdane': (144, 576), 'Agustria': (160, 368), 'Silesse': (360, 256), 'Aed': (480, 352),
    'Isaach': (584, 256), 'Munster': (560, 504), 'Thracia': (584, 584), 'Miletos': (376, 600),
    'Grannvale': (336, 480),
}
# Land a highlight's screen edge cut off goes to these countries (the user's call).
GAP_OWNERS = ['Thracia', 'Grannvale', 'Agustria', 'Aed', 'Silesse']

REGIONS = ['Ocean', 'Lake', 'Orgahil', 'Verdane', 'Agustria', 'Silesse', 'Aed', 'Isaach', 'Munster',
           'Thracia', 'Miletos', 'Grannvale']
REGION_COLOURS = [(40, 90, 170), (90, 160, 230), (200, 200, 80), (40, 160, 40), (220, 40, 40), (120, 170, 240),
                  (240, 170, 30), (150, 60, 200), (0, 170, 170), (200, 0, 120), (140, 100, 50), (40, 40, 170)]
R = {n: i for i, n in enumerate(REGIONS)}

TERRAIN = {0: 'Ocean', 1: 'Lake', 2: 'Rocky coast', 3: 'Plains', 4: 'Forest', 5: 'Desert', 6: 'Mountains',
           8: 'Beach'}            # 7 was Rocks; the specks became islands (step 6)
OCEAN, LAKE, ROCKY, PLAINS, FOREST, DESERT, MOUNTAINS, ROCKS, BEACH, RIVER = range(10)


def packed(img):
    a = np.array(img.convert('RGB')).astype(np.int64)
    return (a[..., 0] << 16) | (a[..., 1] << 8) | a[..., 2]


def nearest_fill(out, holes, known):
    """Give each hole pixel the value of the nearest known pixel."""
    _, ind = ndimage.distance_transform_edt(~known, return_indices=True)
    out[holes] = out[ind[0][holes], ind[1][holes]]


def highlight_masks():
    """Each region highlight as a 1024x1024 mask at its place, and its pixels on cut screen edges."""
    with tempfile.TemporaryDirectory() as tmp:
        scene_pack.render_scene(HIGHLIGHTS, tmp)
        masks, cuts = {}, {}
        for name, (x, y) in HIGHLIGHT_POS.items():
            h = np.array(Image.open(os.path.join(tmp, f'{name}MapHighlight.png')).getchannel('A')) > 0
            m = np.zeros((1024, 1024), bool)
            m[y:y + 256, x:x + 256] = h
            e = np.zeros_like(h)
            e[0], e[-1] = h[0], h[-1]
            e[:, 0] |= h[:, 0]
            e[:, -1] |= h[:, -1]
            c = np.zeros((1024, 1024), bool)
            c[y:y + 256, x:x + 256] = e
            masks[name], cuts[name] = m, c
    return masks, cuts


def build_regions(G, log):
    """Step 1: ocean, lake, Orgahil and the nine highlighted countries."""
    water = np.isin(G, SEA_RAMP)
    lab, n = ndimage.label(water)
    edge = set(np.unique(np.concatenate([lab[0], lab[-1], lab[:, 0], lab[:, -1]]))) - {0}
    ocean = np.isin(lab, list(edge))
    sizes = ndimage.sum(water, lab, range(1, n + 1))
    enclosed = [i + 1 for i, s in enumerate(sizes) if i + 1 not in edge and s >= 40]
    lake_id = max(enclosed, key=lambda i: sizes[i - 1])
    lake = lab == lake_id
    near_ocean = ndimage.binary_dilation(ocean, iterations=4)
    for i in enclosed:                      # the Grannvale-Munster inlet, cut off by its coast lines
        if i != lake_id and ((lab == i) & near_ocean).any():
            ocean |= lab == i
    land = ndimage.binary_fill_holes(~(ocean | lake)) & ~lake
    out = np.full((1024, 1024), 255, np.uint8)
    out[ocean], out[lake] = R['Ocean'], R['Lake']

    masks, cuts = highlight_masks()
    claims = np.zeros((1024, 1024), int)
    owner = np.zeros((1024, 1024), int)
    for name, a in masks.items():
        a = a & land
        claims += a
        owner[a] = R[name]
    once = land & (claims == 1)
    out[once] = owner[once]

    # Gaps the highlights' screen edges left, given to the country whose cut edge they touch
    big = ndimage.binary_opening(land & (claims == 0), iterations=2)
    lab, n = ndimage.label(big)
    for i in range(1, n + 1):
        comp = lab == i
        if comp.sum() < 30:
            continue
        near = ndimage.binary_dilation(comp, iterations=3)
        who = [c for c in GAP_OWNERS if (near & cuts[c]).any()]
        ys, xs = np.nonzero(comp)
        if not who and 600 <= xs.min() <= 615 and 375 <= ys.min() <= 390:
            who = ['Silesse']               # the land bridge east of Silesse: its highlight stops short
        if len(who) == 1:
            out[comp] = R[who[0]]
            log(f'gap of {comp.sum()} px at x {xs.min()}-{xs.max()}, y {ys.min()}-{ys.max()}: {who[0]}')
    lab, n = ndimage.label(land)
    for i in range(1, n + 1):               # the island no highlight reaches
        comp = lab == i
        if not (comp & (claims > 0)).any() and comp.sum() > 2000:
            out[comp] = R['Orgahil']
    nearest_fill(out, land & (out == 255), land & (out != 255))

    # A detached bit of one country touching another's main part along under 8 px goes to it
    mains = {}
    for r in range(2, len(REGIONS)):
        lab, n = ndimage.label(out == r)
        if n:
            mains[r] = lab == 1 + int(np.argmax(ndimage.sum(out == r, lab, range(1, n + 1))))
    for r in range(2, len(REGIONS)):
        lab, n = ndimage.label(out == r)
        for i in range(1, n + 1):
            comp = lab == i
            if (comp & mains[r]).any():
                continue
            rg = ndimage.binary_dilation(comp) & ~comp
            for b in range(2, len(REGIONS)):
                if b != r and 0 < (rg & mains[b]).sum() < 8:
                    out[comp] = b
                    break
    return out


def sync_regions(regions, ter, log):
    """Step 8: regions follow the terrain. Ocean is ocean; the Lake region is the Lake terrain that
    overlaps Verdane's lake (from step 1); any other Lake terrain (a spring) is ground, its nation's.
    Land the highlights' regions call water (islands, land drawn on water) joins a nation as a whole,
    nearest first, counting the pieces already joined."""
    lake_parts, _ = ndimage.label(ter == LAKE)
    region_lake = np.isin(lake_parts, np.unique(lake_parts[(regions == R['Lake']) & (ter == LAKE)])) & (ter == LAKE)
    land = (ter != OCEAN) & ~region_lake
    reg = regions.copy()
    reg[ter == OCEAN], reg[region_lake] = R['Ocean'], R['Lake']
    new = land & (regions < 2)
    reg[new] = 255
    lab, n = ndimage.label(new, structure=np.ones((3, 3)))
    pieces = {i: lab == i for i in range(1, n + 1)}
    while pieces:
        known = (reg >= 2) & (reg != 255)
        dist, ind = ndimage.distance_transform_edt(~known, return_indices=True)
        best = min(pieces, key=lambda i: dist[pieces[i]].min())
        m = pieces.pop(best)
        y, x = np.unravel_index(np.argmin(np.where(m, dist, np.inf)), m.shape)
        reg[m] = reg[ind[0][y, x], ind[1][y, x]]
    assert (land == (reg >= 2)).all() and (region_lake == (reg == R['Lake'])).all()
    log(f'{n} pieces of land joined nations')
    return reg


def save_indexed(a, colours, path):
    img = Image.fromarray(a, 'P')
    pal = []
    for i in range(max(colours) + 1 if isinstance(colours, dict) else len(colours)):
        pal += colours.get(i, (0, 0, 0)) if isinstance(colours, dict) else colours[i]
    img.putpalette(pal + [0] * (768 - len(pal)))
    img.save(path)
    return img


def regions_from_terrain(ter, log=lambda *a: None):
    """The region bitmap (indices into REGIONS) for the terrain bitmap ter (step 8)."""
    bad = set(np.unique(ter).tolist()) - set(TERRAIN)
    if bad:
        raise ValueError(f'WorldMapTerrain.png: indices {sorted(bad)} are no terrain type (see WorldMapTerrain.json)')
    return sync_regions(build_regions(packed(Image.open(TERRAIN_LAYER)), log), ter, log)


def previews(G_img, regions, ter, out):
    rp = np.array(REGION_COLOURS, np.float32)
    m = regions >= 2
    g = np.array(G_img.convert('RGB')).astype(float)
    g[m] = g[m] * 0.7 + rp[regions[m]] * 0.3
    Image.fromarray(g.astype(np.uint8)).save(os.path.join(out, 'WorldMapRegionsPreview.png'))
    t = np.array(Image.open(TERRAIN_PNG).convert('RGB')).astype(float)
    Image.fromarray(t.astype(np.uint8)).save(os.path.join(out, 'WorldMapTerrainPreview.png'))
    o = t.copy()
    o[m] = t[m] * 0.6 + rp[regions[m]] * 0.4
    edge = np.zeros_like(m)
    for dy, dx in ((0, 1), (1, 0)):
        b = np.roll(regions, (-dy, -dx), (0, 1))
        edge |= (regions != b) & (regions >= 2) & (b >= 2)
    o[edge] = (30, 30, 30)
    img = Image.fromarray(o.astype(np.uint8))
    d = ImageDraw.Draw(img)
    for k in range(2, len(REGIONS)):
        lab, n = ndimage.label(regions == k)
        big = np.argmax(ndimage.sum(regions == k, lab, range(1, n + 1))) + 1
        ys, xs = np.nonzero(lab == big)
        cx, cy, w = int(xs.mean()), int(ys.mean()), len(REGIONS[k]) * 6
        d.rectangle((cx - w // 2 - 2, cy - 6, cx + w // 2 + 2, cy + 6), fill=(255, 255, 255))
        d.text((cx - w // 2, cy - 5), REGIONS[k], fill=(0, 0, 0))
    img.save(os.path.join(out, 'WorldMapTerrainRegionsPreview.png'))
    springs = SPRINGS_JSON
    if os.path.exists(springs):                  # the springs, with the game's city dots and names
        o = t.copy()
        land = (regions >= 2) & (ter != LAKE)
        o[land] = t[land] * 0.6 + rp[regions[land]] * 0.4
        o[edge] = (30, 30, 30)
        img = Image.fromarray(o.astype(np.uint8)).convert('RGBA')
        for f in ('WorldMapCities.png', 'WorldMapLabels.png'):
            img.alpha_composite(Image.open(os.path.join(ROOT, 'gfx/scenes/worldmap', f)).convert('RGBA'))
        img = img.convert('RGB')
        d = ImageDraw.Draw(img)
        with open(springs) as f:
            for sp in json.load(f):
                x, y = sp['x'], sp['y']
                d.ellipse((x - 7, y - 7, x + 7, y + 7), outline=(255, 255, 255))
                d.rectangle((x + 8, y - 14, x + 16, y - 4), fill=(255, 255, 255))
                d.text((x + 9, y - 14), str(sp['id']), fill=(0, 0, 0))
        img.save(os.path.join(out, 'SpringsPreview.png'))


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = ap.add_subparsers(dest='cmd', required=True)
    r = sub.add_parser('regions', help='the region bitmap and the previews, to look at')
    r.add_argument('--out', default=os.path.join(ROOT, '.build', 'worldmap'))
    args = ap.parse_args()
    log = print
    os.makedirs(args.out, exist_ok=True)
    ter = np.array(Image.open(TERRAIN_PNG))
    try:
        regions = regions_from_terrain(ter, log)
    except ValueError as e:
        sys.exit(e)
    save_indexed(regions, REGION_COLOURS, os.path.join(args.out, 'WorldMapRegions.png'))
    previews(Image.open(TERRAIN_LAYER), regions, ter, args.out)
    log({REGIONS[k]: int((regions == k).sum()) for k in range(len(REGIONS))})
    log({v: int((ter == k).sum()) for k, v in TERRAIN.items()})
    log(f'wrote WorldMapRegions.png and the previews to {os.path.relpath(args.out, ROOT)}/')


if __name__ == '__main__':
    main()
