#!/usr/bin/env python3
"""Build the world map's region and terrain bitmaps (see README.md here).

usage: python3 wip/worldmap_bitmaps/build_bitmaps.py [--terrain-map PATH] [--out DIR]

Inputs: the world map's terrain layer (gfx/scenes/worldmap/WorldMap.png), the
region highlights (gfx/scenes/worldmap/WorldMapHighlights.scene.json, rendered
here), and the user's high-resolution Jugdral terrain map (6144x3456, nine
colour-coded terrain classes; not in this repository, default path below).
Writes WorldMapRegions.png/.json, WorldMapTerrain.png/.json and three preview
PNGs. Needs numpy and scipy besides Pillow.
"""
import argparse
import json
import os
import sys
import tempfile
from collections import Counter, deque

import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import scene_pack  # noqa: E402

TERRAIN_LAYER = os.path.join(ROOT, 'gfx/scenes/worldmap/WorldMap.png')
HIGHLIGHTS = os.path.join(ROOT, 'gfx/scenes/worldmap/WorldMapHighlights.scene.json')
DEFAULT_TERRAIN_MAP = os.path.expanduser('~/Development/Jugdral/terrain_map.png')

# Game map colours
SEA_RAMP = [0x7B8B6A, 0xA4A47B, 0xBDBD94, 0xDED59C, 0xE6D5A4]     # sea stipple, shallow to deep
BROWN = [0x412918, 0x4A3120, 0x7B5A39, 0xAC8352, 0xB4835A]        # coast line, orange edge, border lines
COAST_COLOURS = BROWN + [0xDEB47B, 0xC59C6A, 0x7B8B6A, 0xA4A47B, 0xBDBD94, 0xDED59C]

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
           8: 'Beach'}            # 7 was Rocks; the specks became islands (step 7)
TERRAIN_COLOURS = {0: (40, 90, 170), 1: (90, 160, 230), 2: (85, 85, 85), 3: (200, 230, 140), 4: (40, 130, 60),
                   5: (245, 185, 120), 6: (130, 100, 70), 8: (240, 215, 120)}
OCEAN, LAKE, ROCKY, PLAINS, FOREST, DESERT, MOUNTAINS, ROCKS, BEACH, RIVER = range(10)
INLAND = (PLAINS, FOREST, DESERT, MOUNTAINS)

# The user's terrain map: colour codes (from its Godot shader's COLOR_MAP) and
# the scale and offset that best lay it on the game map before warping.
JUG_CLASSES = [0x006994, 0x7CFC00, 0xA9A9A9, 0x8B4513, 0x808000, 0x696969, 0xD2B48C, 0xFFDF80, 0x87CEFA]
SEA, GRASS, ROAD, MOUNTAIN, HILL, CLIFF, SAND_DESERT, SAND_BEACH, JUG_RIVER = range(9)
FIT_SX, FIT_SY, FIT_OX, FIT_OY = 0.136, 0.166, 88, 237
WARP_SMOOTHING = 2.5          # stiffest warp with no folds that still lines up 92.5% of the land


def packed(img):
    a = np.array(img.convert('RGB')).astype(np.int64)
    return (a[..., 0] << 16) | (a[..., 1] << 8) | a[..., 2]


def ring(m):
    return ndimage.binary_dilation(m, structure=np.ones((3, 3))) & ~m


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


def classify_terrain(G, regions):
    """Step 2: terrain from the game map's colours (coast band up to 12 px wide)."""
    land = regions >= 2
    dw = ndimage.distance_transform_edt(land)
    out = np.full((1024, 1024), 255, np.uint8)
    out[regions == 0], out[regions == 1] = OCEAN, LAKE
    lab, n = ndimage.label(land)
    sz = ndimage.sum(land, lab, range(1, n + 1))
    rocks = land & ~np.isin(lab, np.argsort(sz)[-2:] + 1)      # all but the mainland and Orgahil
    out[rocks] = ROCKS
    main = land & ~rocks
    br = main & np.isin(G, BROWN) & (dw > 5)                     # the old border lines
    lb, nb = ndimage.label(br, structure=np.ones((3, 3)))
    bsz = ndimage.sum(br, lb, range(1, nb + 1))
    borders = np.isin(lb, [i + 1 for i, s in enumerate(bsz) if s >= 16])
    coast = main & np.isin(G, COAST_COLOURS) & (dw <= 12) & ~borders
    coast = (ndimage.binary_closing(coast) & main & (dw <= 12)) | (main & (dw <= 2))
    out[coast] = ROCKY
    inner = main & ~coast
    for col, t in [(0xEEE6B4, PLAINS), (0xDECDA4, PLAINS), (0xE6D5A4, PLAINS), (0xDEB47B, PLAINS),
                   (0xC5CDA4, FOREST), (0xEEDE94, DESERT), (0xD5C583, MOUNTAINS), (0xD5BD7B, MOUNTAINS)]:
        out[inner & (G == col)] = t
    nearest_fill(out, main & (out == 255), main & (out != 255) & (out >= 2))
    return out


def warp_terrain_map(path, regions, log):
    """Step 3: warp the user's terrain map onto the game's land; per-pixel class fractions."""
    T = packed(Image.open(path))
    idx = np.zeros(T.shape, np.uint8)
    for i, c in enumerate(JUG_CLASSES):
        idx[T == c] = i

    def big_only(m, mn=50):
        lab, n = ndimage.label(m)
        sz = ndimage.sum(m, lab, range(1, n + 1))
        return np.isin(lab, [i + 1 for i, s in enumerate(sz) if s >= mn])

    yy, xx = np.mgrid[0:1024, 0:1024].astype(np.float32)
    tland = (idx != SEA).astype(np.float32)
    acc = np.zeros((1024, 1024), np.float32)
    for oy in (-.375, -.125, .125, .375):
        for ox in (-.375, -.125, .125, .375):
            acc += ndimage.map_coordinates(tland, [(yy + oy - FIT_OY) / FIT_SY, (xx + ox - FIT_OX) / FIT_SX],
                                           order=0, mode='constant', cval=0)
    gl = big_only(regions >= 2)
    ml = big_only(acc / 16 > 0.5)

    def sdf(m):
        return np.clip(ndimage.distance_transform_edt(m) - ndimage.distance_transform_edt(~m), -40, 40
                       ).astype(np.float32)
    F, M = sdf(gl), sdf(ml)
    u = np.zeros((2, 1024, 1024), np.float32)      # (dy, dx): sample the moving map at x + u
    for size, iters in ((256, 200), (512, 150), (1024, 100)):        # demons, coarse to fine
        k = 1024 // size
        Fs, Ms = ndimage.zoom(F, 1 / k, order=1) / k, ndimage.zoom(M, 1 / k, order=1) / k
        us = np.stack([ndimage.zoom(u[0], 1 / k, order=1) / k, ndimage.zoom(u[1], 1 / k, order=1) / k])
        Y, X = np.mgrid[0:size, 0:size].astype(np.float32)
        for _ in range(iters):
            Mw = ndimage.map_coordinates(Ms, [Y + us[0], X + us[1]], order=1, mode='nearest')
            gy, gx = np.gradient(Mw)
            d = Fs - Mw
            den = gx * gx + gy * gy + d * d + 1e-6
            us[0] += d * gy / den
            us[1] += d * gx / den
            us[0] = ndimage.gaussian_filter(us[0], WARP_SMOOTHING)
            us[1] = ndimage.gaussian_filter(us[1], WARP_SMOOTHING)
        u = np.stack([ndimage.zoom(us[0], k, order=1) * k, ndimage.zoom(us[1], k, order=1) * k])
    Mw = ndimage.map_coordinates(M, [yy + u[0], xx + u[1]], order=1, mode='nearest')
    log(f'warp: land lined up {(gl & (Mw > 0)).sum() / (gl | (Mw > 0)).sum():.1%}')

    frac = np.zeros((9, 1024, 1024), np.float32)
    for oy in (-.375, -.125, .125, .375):
        for ox in (-.375, -.125, .125, .375):
            X, Y = xx + ox + u[1], yy + oy + u[0]
            s = ndimage.map_coordinates(idx, [(Y - FIT_OY) / FIT_SY, (X - FIT_OX) / FIT_SX],
                                        order=0, mode='constant', cval=0)
            for i in range(9):
                frac[i] += s == i
    return frac / 16


def beaches_and_rivers(ter, frac):
    """Step 4: coast that is beach in the user's map becomes Beach; rivers (removed in step 5)."""
    coast = ter == ROCKY
    wl = 1 - frac[SEA]

    def share(f, s=4):
        return ndimage.gaussian_filter(f, s) / np.maximum(ndimage.gaussian_filter(wl, s), 1e-3)
    beach, rocky = share(frac[SAND_BEACH]), share(frac[CLIFF] + frac[MOUNTAIN] + frac[HILL])
    is_beach = (beach > 0.12) & (beach > rocky) & (ndimage.gaussian_filter(wl, 4) > 0.05)
    num = ndimage.uniform_filter((is_beach & coast).astype(float), 13)
    den = ndimage.uniform_filter(coast.astype(float), 13)
    is_beach = (num / np.maximum(den, 1e-6)) > 0.5
    out = ter.copy()
    out[coast & is_beach] = BEACH
    land = np.isin(ter, [ROCKY, PLAINS, FOREST, DESERT, MOUNTAINS])
    riv = ndimage.binary_closing((frac[JUG_RIVER] >= 0.15) & land, structure=np.ones((3, 3))) & land
    lab, n = ndimage.label(riv, structure=np.ones((3, 3)))
    sz = ndimage.sum(riv, lab, range(1, n + 1))
    out[np.isin(lab, [i + 1 for i, s in enumerate(sz) if s >= 8])] = RIVER
    return out


def thin_coast(t):
    """Step 5: coast thickness from the old band's width; rivers and shore specks to the land inland."""
    t = t.copy()
    lake = t == LAKE
    lab, n = ndimage.label(t == ROCKS)
    for i in range(1, n + 1):               # "rocks" in the lake are the old "Verdane" label
        c = lab == i
        r = ndimage.binary_dilation(c) & ~c
        if (r & lake).any() and not (r & (t == OCEAN)).any():
            t[c] = LAKE
    dw = ndimage.distance_transform_edt(~(t <= LAKE))
    coast = np.isin(t, [ROCKY, BEACH])
    wid = ndimage.maximum_filter(np.where(coast, dw, 0), size=13)
    shore = coast & (dw <= 1.5)
    _, si = ndimage.distance_transform_edt(~shore, return_indices=True)
    w_at = ndimage.gaussian_filter(np.where(shore, wid, 0).astype(float), 4) / \
        np.maximum(ndimage.gaussian_filter(shore.astype(float), 4), 1e-6)
    w_near, kind = w_at[si[0], si[1]], t[si[0], si[1]]
    lo, hi = np.percentile(w_at[shore], 5), np.percentile(w_at[shore], 95)
    r = np.clip((w_near - lo) / (hi - lo), 0, 1)
    limit = np.where(kind == BEACH, np.round(2 + 4 * r), np.round(1 + 2 * r))   # beach 2-6, rock 1-3
    redo = (coast & (dw > limit)) | (t == RIVER)
    for c in INLAND:                        # near-shore patches that don't reach the interior
        lab, n = ndimage.label(t == c)
        redo |= (t == c) & ~np.isin(lab, np.unique(lab[(t == c) & (dw > 12)]))
    nearest_fill(t, redo, np.isin(t, INLAND) & ~redo)
    return t


def islands(t, frac, regions):
    """Step 6: the rock specks go back to sea; the user's islands that land in the game's sea come in."""
    t = t.copy()
    t[t == ROCKS] = OCEAN
    lab0, n0 = ndimage.label(regions >= 2)
    sz0 = ndimage.sum(regions >= 2, lab0, range(1, n0 + 1))
    game_main = np.isin(lab0, np.argsort(sz0)[-2:] + 1)
    lab, n = ndimage.label(frac[SEA] < 0.5, structure=np.ones((3, 3)))
    to = [None, FOREST, PLAINS, MOUNTAINS, MOUNTAINS, ROCKY, DESERT, BEACH, PLAINS]
    best = frac[1:].argmax(0) + 1
    count = 0
    for i in range(1, n + 1):
        m = lab == i
        if (ndimage.binary_dilation(m, iterations=2) & game_main).any() or not (regions[m] == 0).all():
            continue
        count += 1
        for k in range(1, 9):
            t[m & (best == k)] = to[k]
    return t, count


def cleanup(t):
    """Step 7: plains holes in one other terrain (border leftovers); inland specks under 6 px."""
    t = t.copy()
    lab, n = ndimage.label(t == PLAINS)
    for i, sl in enumerate(ndimage.find_objects(lab)):
        sl = (slice(max(sl[0].start - 1, 0), sl[0].stop + 1), slice(max(sl[1].start - 1, 0), sl[1].stop + 1))
        m = lab[sl] == i + 1
        if m.sum() >= 300:
            continue
        around = set(t[sl][ring(m)].tolist())
        if len(around) == 1 and next(iter(around)) in INLAND:
            t[sl][m] = t[sl][ring(m)][0]
    for _ in range(3):
        changed = 0
        for c in INLAND:
            lab, n = ndimage.label(t == c)
            for i, sl in enumerate(ndimage.find_objects(lab)):
                sl = (slice(max(sl[0].start - 1, 0), sl[0].stop + 1),
                      slice(max(sl[1].start - 1, 0), sl[1].stop + 1))
                m = lab[sl] == i + 1
                if m.sum() >= 6:
                    continue
                r = t[sl][ring(m)]
                if (r <= LAKE).any() or (r == ROCKY).any() or (r == BEACH).any():
                    continue
                t[sl][m] = Counter(r.tolist()).most_common(1)[0][0]
                changed += 1
        if not changed:
            break
    return t


def sync_regions(regions, ter, log):
    """Step 8: regions follow the terrain's land and water; islands join nations nearest first."""
    reg = regions.copy()
    reg[ter == OCEAN], reg[ter == LAKE] = R['Ocean'], R['Lake']
    new = (ter >= 2) & (regions < 2)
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
    assert ((ter >= 2) == (reg >= 2)).all() and ((ter == LAKE) == (reg == R['Lake'])).all()
    log(f'{n} islands joined nations')
    return reg


def save_indexed(a, colours, path):
    img = Image.fromarray(a, 'P')
    pal = []
    for i in range(max(colours) + 1 if isinstance(colours, dict) else len(colours)):
        pal += colours.get(i, (0, 0, 0)) if isinstance(colours, dict) else colours[i]
    img.putpalette(pal + [0] * (768 - len(pal)))
    img.save(path)
    return img


def previews(G_img, regions, ter, out):
    rp = np.array(REGION_COLOURS, np.float32)
    m = regions >= 2
    g = np.array(G_img.convert('RGB')).astype(float)
    g[m] = g[m] * 0.7 + rp[regions[m]] * 0.3
    Image.fromarray(g.astype(np.uint8)).save(os.path.join(out, 'WorldMapRegionsPreview.png'))
    t = np.array(Image.open(os.path.join(out, 'WorldMapTerrain.png')).convert('RGB')).astype(float)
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


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--terrain-map', default=DEFAULT_TERRAIN_MAP)
    ap.add_argument('--out', default=HERE)
    args = ap.parse_args()
    log = print
    G_img = Image.open(TERRAIN_LAYER)
    G = packed(G_img)
    regions = build_regions(G, log)
    ter = classify_terrain(G, regions)
    frac = warp_terrain_map(args.terrain_map, regions, log)
    ter = beaches_and_rivers(ter, frac)
    ter = thin_coast(ter)
    ter, n = islands(ter, frac, regions)
    log(f'{n} islands added')
    ter = cleanup(ter)
    regions = sync_regions(regions, ter, log)
    os.makedirs(args.out, exist_ok=True)
    save_indexed(regions, REGION_COLOURS, os.path.join(args.out, 'WorldMapRegions.png'))
    save_indexed(ter, TERRAIN_COLOURS, os.path.join(args.out, 'WorldMapTerrain.png'))
    with open(os.path.join(args.out, 'WorldMapRegions.json'), 'w') as f:
        json.dump({str(i): n for i, n in enumerate(REGIONS)}, f, indent=2)
    with open(os.path.join(args.out, 'WorldMapTerrain.json'), 'w') as f:
        json.dump({str(k): v for k, v in TERRAIN.items()}, f, indent=2)
    previews(G_img, regions, ter, args.out)
    log({REGIONS[k]: int((regions == k).sum()) for k in range(len(REGIONS))})
    log({v: int((ter == k).sum()) for k, v in TERRAIN.items()})


if __name__ == '__main__':
    main()
