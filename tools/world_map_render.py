#!/usr/bin/env python3
"""Draw a language's world map from the bitmaps: terrain, borders, cities and labels.

usage: python3 tools/world_map_render.py [--lang eng] [--out DIR] [--zoom N]

build.py runs this for a language with locales/<lang>/gfx/scenes/worldmap/
WorldMapLabels.json: render() gives the three pictures WorldMap.scene.json packs
(WorldMap.png, WorldMapCities.png, WorldMapLabels.png) in place of the vanilla
ones. Run by hand, it writes them to --out (default .build/<lang>.worldmap/) with
WorldMapRender.png (the three drawn together) and WorldMapRenderZoom.png (the
land at --zoom, default 2), and prints the tile counts against the budgets.

It draws, in this order:

1. The ground, from gfx/scenes/worldmap/WorldMapTerrain.png. Water (Ocean, Lake)
   is the vanilla sea itself, pixel for pixel, from vanilla's map without its
   labels (clean_map: WorldMap.png under WorldMapCities.png), so it keeps
   vanilla's few repeating sea tiles and its stipple; our land is drawn over it.
   Vanilla's water is the sea colours joined to the ocean or the lake (vanilla
   paints some land in its palest sea colours, too). Where our water lies on
   vanilla's coast line, foam, rocks or land, the vanilla water at the same
   distance from land on the nearest vanilla shore fills in. SEA_TILE_SWAPS and
   SEA_BLOCK_SWAPS then swap open-sea tiles by hand where the stipple has a
   straight edge. Coast pixels take a ramp by distance from the water: ROCKY for
   Rocky coast, SANDY for Beach (at most BEACH_MAX pixels of it; deeper beach
   takes the inland terrain beside it). Plains, Forest, Desert and Mountains are
   flat fills (INLAND), drawn from a grid of corner samples (TERRAIN_GRID). Then
   the coast itself is redrawn from vanilla's coast tiles, its dark line and land
   shading kept (vanilla_coast, COAST_*), and every island gets an ISLAND_EDGE rim.
2. The borders, from the region bitmap (which nation each pixel is), made from
   the terrain by tools/world_map_bitmaps.py: only where two
   nations meet, never along the sea or Verdane's lake, moved first onto
   vanilla's own border lines where it has them (follow_vanilla_borders; the
   bitmap's borders step where the highlights did). The line is built like
   vanilla's, a mid brown, one dark pixel and a light one (BORDER_*), and where
   it follows vanilla's line, vanilla's own border tiles are used
   (vanilla_border_tiles).
3. The cities, from gfx/scenes/worldmap/WorldMapCities.json: each stamps the
   vanilla plate of its kind (castle 10x10, town 8x8) centred on its x, y.
   The pulsing rings are sprites the scripts place on these centres
   (tools/world_map_cities.py check).
4. The labels, from the language's WorldMapLabels.json (its _comment explains
   the format). Where a border runs under a label it is cleared next to the
   letters and drawn light a little further out (BORDER_CLEAR, BORDER_FADE).
   The labels layer carries those pixels, so the base keeps its borders whole.

Every colour is one of the map's palettes 2-4 as the language's build has
them: scene_pack reads them from aWorldMapMarkerShadowBluePalette, where an
.if LANG block in engine/worldmap/markers.asm changes five colours for this
map. fit_palettes, last of all, recolours any 8x8 tile that would mix palettes.

The tile budget (TILE_BUDGET, 768) is what shapes the drawing. A tile is new
wherever its pixels differ, so an edge that wanders through tiles at the pixel
makes each tile it crosses new, and text is new tiles wherever it lies. Hence:
the terrain patches are drawn from a grid of corner samples (corner_grid), the
borders take vanilla's tiles where they can, labels move a few pixels onto the
tile grid (the labels' snap), and near-duplicate tiles without text are merged
(MERGE_PIXELS). Labels are still most of the tiles: the type sizes in
WorldMapLabels.json are set by the budget too. The steps and what each one
saved are in docs/reference/worldmap_bitmaps.md.

Needs numpy, scipy and Pillow.
"""
import argparse
import json
import os
import re
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont
from scipy import ndimage

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import dialogue_font  # noqa: E402  read_bdf
import scene_pack  # noqa: E402
import world_map_bitmaps  # noqa: E402  regions_from_terrain

MAP_DIR = os.path.join(ROOT, 'gfx', 'scenes', 'worldmap')
TERRAIN_PNG = os.path.join(MAP_DIR, 'WorldMapTerrain.png')
MANIFEST = os.path.join(MAP_DIR, 'WorldMap.scene.json')
VANILLA = os.path.join(MAP_DIR, 'WorldMap.png')            # vanilla's terrain and coasts, no labels
CITIES_JSON = os.path.join(MAP_DIR, 'WorldMapCities.json')
CITIES_PNG = os.path.join(MAP_DIR, 'WorldMapCities.png')


def labels_json(lang):
    return os.path.join(ROOT, 'locales', lang, 'gfx', 'scenes', 'worldmap', 'WorldMapLabels.json')


_clean = None


def clean_map():
    """Vanilla's map without its labels (WorldMap.png under its city plates), packed RGB."""
    global _clean
    if _clean is None:
        img = Image.open(VANILLA).convert('RGBA')
        cities = np.array(Image.open(CITIES_PNG).convert('RGBA'))
        cities[..., 3] = np.where(cities[..., 3] >= 128, 255, 0)   # as scene_pack draws overlays
        img.alpha_composite(Image.fromarray(cities))
        _clean = packed(np.array(img.convert('RGB')))
    return _clean

OCEAN, LAKE, ROCKY_COAST, PLAINS, FOREST, DESERT, MOUNTAINS, BEACH = 0, 1, 2, 3, 4, 5, 6, 8
# Hand swaps of open-sea tiles, applied to the sea before the land is drawn:
# (to tile x, to tile y, from tile x, from tile y, flip), tile coordinates (pixels / 8),
# "from" a tile of clean_map(), flip '', 'h', 'v' or 'hv'. Only all-water tiles may be
# swapped. Vanilla's sparse tiles: (69, 28) 8% stippled, (67, 28) 22%, (68, 28) 39%.
SEA_TILE_SWAPS = [
    # South-west Verdane: vanilla's stipple ends in a straight edge at x 184 from y 680
    # to 760; scatter sparse tiles past it so the edge is ragged.
    (22, 85, 69, 28, ''), (21, 86, 69, 28, 'h'), (22, 86, 67, 28, ''),
    (21, 88, 69, 28, 'v'), (22, 88, 69, 28, 'hv'),
    (20, 90, 69, 28, ''), (21, 90, 67, 28, 'h'), (22, 90, 68, 28, ''),
    (21, 91, 67, 28, 'v'), (20, 92, 69, 28, 'v'), (21, 92, 69, 28, ''),
    (22, 93, 69, 28, 'hv'), (21, 94, 69, 28, 'h'),
    (22, 95, 69, 28, 'v'), (23, 96, 69, 28, ''),
]
# Hand swaps of blocks of open sea, after SEA_TILE_SWAPS:
# (to tile x, to tile y, from tile x, from tile y, from width, from height, turn), the
# block of clean_map()'s tiles from (x, y), width by height tiles, turned ('' as is,
# 'h', 'v', 'hv' flipped, 'cw' or 'ccw' a quarter turn) and drawn with its top left
# at the target tile. A quarter turn makes new tiles (the hardware only flips) and
# turns the stipple's horizontal dashes upright.
SEA_BLOCK_SWAPS = [
    # West of (24, 89)-(24, 90) the stipple stopped in a sharp line against the coast's
    # dark tiles: the westward fade off Agustria's west coast, tiles (22, 54)-(24, 57),
    # one column west so its dense column meets this coast, which lies a column further out.
    (21, 87, 22, 54, 3, 4, ''),
]
SEA_RAMP = [0x7B8B6A, 0xA4A47B, 0xBDBD94, 0xDED59C, 0xE6D5A4]   # dark (by the coast) to the open sea
INLAND = {PLAINS: 0xEEE6B4, FOREST: 0xC5CDA4, DESERT: 0xEEDE94, MOUNTAINS: 0xD5C583}
# Coast ramps by distance from the water (1, 2, 3+). No dark line along the water:
# the dark browns are kept for the borders between nations.
ROCKY = [0xAC8352, 0xC59C6A, 0xDEB47B]
SANDY = [0xDECD83, 0xDECDA4]   # pale sands, a step off the plains' EEE6B4
ISLAND_MAX = 600                # land smaller than this many pixels is an island
ISLAND_SANDY = [0xDEB47B, 0xDECD83]   # an island's beach: darker than SANDY, and not thinned
BEACH_MAX = 3                  # beach deeper than this many pixels draws as the inland terrain beside it
BORDER = 0x7B5A39
BORDER_LIGHT = 0xDEB47B
# Borders follow vanilla's own border lines where it has them (follow_vanilla_borders):
# the region bitmap's borders step where the highlights did, vanilla's lines meander.
BORDER_VANILLA_LINE = [0x7B5A39, 0xAC8352, 0xB4835A, 0x947B4A]   # its line colours, inland
BORDER_VANILLA_BAND = 10       # pixels each side of our border that may change nation
# And where our border follows vanilla's line, its tiles are vanilla's (vanilla_border_tiles).
BORDER_VANILLA_NEAR = 2        # pixels our line and vanilla's may be apart in a tile for that
BORDER_VANILLA_EDGE = [0xDECDA4, 0xDECD83, 0xDEB47B, 0xD5BD7B]   # pale colours lining vanilla's line
BORDER_CLEAR = 1               # no border within this many pixels of a label's ink
BORDER_FADE = 3                # a light border out to this many
NATIONS_FROM = 2                                   # region indices below this are Ocean and Lake

# The tile budget. BG1 has 768 tiles of VRAM ($0000-$2FFF words); tiles 768-895 are
# the region highlights' (BG2's characters start at $3000), 896-1022 are cleared and
# unused, and 1023 must stay blank (BG2's empty tilemap entries show tile $FF).
TILE_BUDGET = 768
# Tile-economy: edges that run through tiles at any pixel make every tile they
# cross a new one. TERRAIN_GRID (0: pixel-exact, as painted) draws the inland
# terrain patches from samples at the corners of a grid of that many pixels
# (corner_grid), so two cells with the same corners are the same pixels. 8 is the
# tile grid; 4 gives each tile 3x3 samples. (The borders were drawn from such a
# grid too until they followed vanilla's lines: the grid smoothed away their
# meander, and drawn as they are they cost about as few tiles, 756 against 751.)
TERRAIN_GRID = 4
# Softening of the border line's steps (borders): the pale pixel in the inside
# corner of a step takes BORDER_SOFT_INNER, a colour palette 4 has beside the
# border's own (7B5A39, AC8352, C59C6A, DEB47B, EEE6B4).
BORDER_SOFT_INNER = 0xC59C6A
# Vanilla's line is three pixels across: mid brown, one dark, light (lower right).
# So the dark line is one pixel (on the upper-left side of the edge between two
# nations) with BORDER_HALO beside it on its unlit side (left and above). A 1-pixel
# line alone read too faint, a 2-pixel one hard.
BORDER_HALO = 0xAC8352
# After everything is drawn, a tile with no label ink or city plate that differs
# from a more common tile (in any flip) in at most this many pixels becomes that
# tile (merge_near_tiles). 0: off.
MERGE_PIXELS = 6

# The map's palettes, as the language's build has them (scene_pack reads them from
# aWorldMapMarkerShadowBluePalette, whose .if LANG block changes five colours for
# this map). Each 8x8 tile must take every colour from one palette (colour 0 is
# left alone: the hardware shows it as transparent).
MAP_PALETTES = (2, 3, 4)
# The coast is vanilla's (vanilla_coast): its tiles wherever vanilla has a coast,
# its land kept only COAST_LAND pixels in from the water, the rest of the tile plains.
# 8 keeps all of vanilla's shading on the land side (and costs fewer tiles than 5 or 6,
# as more tiles stay vanilla's own and repeat); 4 was a thinner, paler coast.
COAST_LAND = 8
# Vanilla's coast colours changed in copied coast tiles. Only 4A3120: the English
# palette took it out of palette 4, so it becomes 412918, the next dark every palette has.
# (Was a step lighter all round: {412918: 7B5A39, 4A3120: 7B5A39, 7B5A39: AC8352}.)
COAST_LIGHTER = {0x4A3120: 0x412918}
COAST_SOFT = 0xDECDA4          # the innermost kept pixel, near the plains, so the coast blends in
COAST_FILL = 0xEEE6B4          # plains, past COAST_LAND
LIT_MIX = [0xBDBD94, 0xDED59C, 0xE6D5A4]   # what vanilla's orange coast light on the water side becomes
ISLAND_EDGE = 0xAC8352         # a 1 px rim round every island, so they stand out from the sea


def rgb(c):
    return (c >> 16 & 255, c >> 8 & 255, c & 255)


def packed(a):
    a = a.astype(np.int64)
    return a[..., 0] << 16 | a[..., 1] << 8 | a[..., 2]


# --- 1. ground ---------------------------------------------------------------

def vanilla_water(clean, ours=None):
    """Vanilla's water: sea-coloured pixels joined edge to edge to the map's border
    (the ocean) or to the largest enclosed body (Verdane's lake). Vanilla paints
    some land in its palest sea colours too; those patches are cut off from the
    water by the coast line, so they are not water here. Given our water (ours),
    an enclosed body lying mostly under it is water too: the inlet south of Dahna
    to Melgen, which vanilla's coast lines pinch shut near its mouth."""
    lab, n = ndimage.label(np.isin(clean, SEA_RAMP))
    edge = set(np.unique(np.concatenate([lab[0], lab[-1], lab[:, 0], lab[:, -1]]))) - {0}
    sizes = np.bincount(lab.ravel())
    inner = [i for i in np.argsort(sizes)[::-1] if i and i not in edge]
    keep = list(edge) + inner[:1]
    if ours is not None:
        under = np.bincount(lab[ours], minlength=n + 1)
        keep += [i for i in inner[1:] if under[i] > sizes[i] / 2]
    return np.isin(lab, keep)


def sea(out, water):
    """Water is vanilla's own sea, pixel for pixel, from the label-free map
    (clean_map()). Our water where vanilla has none (its coast line, foam and rocks,
    or land where our coast lies further in) takes the vanilla water pixel at the
    same distance from land on the nearest vanilla shore, so the stipple keeps
    its gradient."""
    clean = clean_map()
    vwater = vanilla_water(clean, water)
    out[water & vwater] = clean[water & vwater]
    fill = water & ~vwater
    if fill.any():
        d = np.rint(ndimage.distance_transform_edt(water)).astype(int)
        vd = np.rint(ndimage.distance_transform_edt(vwater)).astype(int)
        for k in np.unique(d[fill]):
            want = fill & (d == k)
            src = vwater & (vd == k)
            if not src.any():
                src = vwater
            _, (iy, ix) = ndimage.distance_transform_edt(~src, return_indices=True)
            out[want] = clean[iy[want], ix[want]]
    for tx, ty, sx, sy, flip in SEA_TILE_SWAPS:
        if not water[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8].all():
            sys.exit(f'SEA_TILE_SWAPS: tile ({tx}, {ty}) is not all water')
        t = clean[sy * 8:sy * 8 + 8, sx * 8:sx * 8 + 8]
        t = t[:, ::-1] if 'h' in flip else t
        t = t[::-1] if 'v' in flip else t
        out[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8] = t
    for tx, ty, sx, sy, sw, sh, turn in SEA_BLOCK_SWAPS:
        b = clean[sy * 8:(sy + sh) * 8, sx * 8:(sx + sw) * 8]
        b = {'': b, 'h': b[:, ::-1], 'v': b[::-1], 'hv': b[::-1, ::-1],
             'cw': np.rot90(b, -1), 'ccw': np.rot90(b, 1)}[turn]
        ys, xs = slice(ty * 8, ty * 8 + b.shape[0]), slice(tx * 8, tx * 8 + b.shape[1])
        if not water[ys, xs].all():
            sys.exit(f'SEA_BLOCK_SWAPS: the block at tile ({tx}, {ty}) is not all water')
        out[ys, xs] = b


def corner_grid(field, valid, g, fallback):
    """field (an index per pixel) redrawn from samples at the corners of a g-pixel grid.

    Each grid point keeps the valid value with the largest share of the g x g
    window centred on it (none where it has no valid pixel). Each g x g cell is
    then drawn from its own four corners alone: every pixel takes the value whose
    weight, interpolated bilinearly from the corners, is greatest there (a
    marching-squares edge; fallback where no corner has a value). So two cells
    with the same corners are the same pixels, and along a shared side two cells
    agree, since there only that side's two corners count. An edge crosses a
    cell's side only at its middle, so it runs straight, at 45 degrees or turns
    square. Small patches (under about g pixels across) are lost."""
    h, w = field.shape
    ny, nx = h // g + 1, w // g + 1
    gy, gx = np.minimum(np.arange(ny) * g, h - 1), np.minimum(np.arange(nx) * g, w - 1)
    vals = np.unique(field[valid])
    wt = np.stack([ndimage.uniform_filter(((field == v) & valid).astype(float), g, mode='constant')[gy][:, gx]
                   for v in vals])
    top = wt.argmax(0)
    wt = ((np.arange(len(vals))[:, None, None] == top) & (wt.max(0) > 0)).astype(float)
    t = (np.arange(g) + 0.5) / g
    wy, wx = np.meshgrid(t, t, indexing='ij')
    out = np.full(((ny - 1) * g, (nx - 1) * g), fallback, field.dtype)
    for cy in range(ny - 1):
        for cx in range(nx - 1):
            c = wt[:, cy:cy + 2, cx:cx + 2]
            act = np.nonzero(c.max((1, 2)) > 0)[0]
            if len(act) == 0:
                continue
            cell = np.s_[cy * g:cy * g + g, cx * g:cx * g + g]
            if len(act) == 1:
                out[cell] = vals[act[0]]
                continue
            c = c[act]
            f = (c[:, 0, 0, None, None] * (1 - wy) * (1 - wx) + c[:, 0, 1, None, None] * (1 - wy) * wx
                 + c[:, 1, 0, None, None] * wy * (1 - wx) + c[:, 1, 1, None, None] * wy * wx)
            out[cell] = vals[act][f.argmax(0)]
    return out[:h, :w]


def ground(ter, log=print):
    h, w = ter.shape
    out = np.zeros((h, w), np.int64)
    water = (ter == OCEAN) | (ter == LAKE)
    land = ~water

    sea(out, water)

    inland_ter = ter
    if TERRAIN_GRID:
        # Plains, Forest, Desert and Mountains from the grid; the coast and the water as painted.
        inland = np.isin(ter, list(INLAND))
        inland_ter = np.where(inland, corner_grid(ter, inland, TERRAIN_GRID, PLAINS), ter)
    for t_, c in INLAND.items():
        out[inland_ter == t_] = c
    dist_land = np.rint(ndimage.distance_transform_edt(land)).astype(int)   # on land: distance to water
    for kind, ramp in ((ROCKY_COAST, ROCKY), (BEACH, SANDY)):
        m = ter == kind
        k = np.clip(dist_land - 1, 0, len(ramp) - 1)
        out[m] = np.array(ramp)[k[m]]
    # Thin the beaches: past BEACH_MAX the nearest inland terrain's colour.
    inland = np.isin(ter, list(INLAND))
    _, (iy, ix) = ndimage.distance_transform_edt(~inland, return_indices=True)
    lab, n = ndimage.label(land)
    sizes = np.bincount(lab.ravel())
    island = (sizes[lab] < ISLAND_MAX) & land
    deep = (ter == BEACH) & (dist_land > BEACH_MAX) & ~island
    out[deep] = out[iy[deep], ix[deep]]
    # Sandy islands are darker than the mainland's beaches, to stand out from the sea.
    m = (ter == BEACH) & island
    k = np.clip(dist_land - 1, 0, len(ISLAND_SANDY) - 1)
    out[m] = np.array(ISLAND_SANDY)[k[m]]
    unknown = set(np.unique(ter)) - {OCEAN, LAKE, ROCKY_COAST, BEACH} - set(INLAND)
    if unknown:
        sys.exit(f'WorldMapTerrain.png: terrain {sorted(unknown)} has no colour here')
    return vanilla_coast(out, ter, log)


def tile_mask(tiles):
    return np.repeat(np.repeat(tiles, 8, 0), 8, 1)


def vanilla_coast(out, ter, log=print):
    """Redraw the coast from vanilla's own coast tiles (clean_map()).

    Every tile with land within 4 px of vanilla's water is copied whole, unless
    vanilla has land there that we made sea. In those tiles vanilla's land is
    kept only COAST_LAND pixels in from the water, its dark line a step lighter
    (COAST_LIGHTER) and its innermost kept pixel COAST_SOFT; the rest is plains.
    The orange (DEB47B) vanilla lights the line with on the water side takes
    the colour of the nearest sea pixel.
    Each distinct vanilla tile then takes the result it got most often, so the
    copies stay alike and cost one tile (the cut by distance looks across tile
    edges, which would make copies differ). Land vanilla mostly lacks (islands
    we added) is drawn over the copies, and every island gets an ISLAND_EDGE rim."""
    from collections import Counter, defaultdict
    ours = out.copy()
    clean = clean_map()
    water = (ter == OCEAN) | (ter == LAKE)
    vw = vanilla_water(clean, water)
    land = ~water
    lab, n = ndimage.label(land)
    size = np.bincount(lab.ravel(), minlength=n + 1)
    in_vanilla = np.bincount(lab.ravel(), weights=(~vw).ravel(), minlength=n + 1)
    new = (in_vanilla < 0.5 * size)[lab] & land
    near = ndimage.binary_dilation(vw, iterations=4) & ~vw
    copied = np.zeros((out.shape[0] // 8, out.shape[1] // 8), bool)
    for ty, tx in np.ndindex(*copied.shape):
        s = np.s_[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
        if vw[s].all() or not near[s].any() or (~vw[s] & water[s]).sum() > 16:
            continue
        out[s] = np.where(new[s], out[s], clean[s])
        copied[ty, tx] = True
    in_copy = tile_mask(copied)
    w2 = vanilla_water(out, water)
    dist = ndimage.distance_transform_edt(~w2)   # on land: distance to the water
    inner = ~w2 & land & in_copy & (dist > COAST_LAND + 0.5)
    out[inner] = COAST_FILL
    rim = ~w2 & ~inner
    out[rim] = np.vectorize(lambda c: COAST_LIGHTER.get(c, c))(out[rim])
    soft = rim & land & in_copy & (dist > COAST_LAND - 0.5) & (out != COAST_FILL)
    out[soft] = COAST_SOFT
    # Vanilla lights its coast line on the water side in orange; that reads as a strip in the sea.
    # Each such pixel takes one of LIT_MIX by its place in the tile, so the strip
    # is a mix of the stipple's lighter tones; the pattern is the same under a flip,
    # so alike tiles (flipped or not) stay alike.
    # (No LIT_MIX: vanilla's orange stays.)
    if LIT_MIX:
        lit = (out == 0xDEB47B) & in_copy & ndimage.binary_dilation(w2, structure=np.ones((3, 3)))
        yy, xx = np.indices(out.shape) % 8
        xx, yy = np.minimum(xx, 7 - xx), np.minimum(yy, 7 - yy)   # the same under the tile's flips
        mix = np.array(LIT_MIX)[(2 * xx + yy) % len(LIT_MIX)]
        out[lit] = mix[lit]
    votes = defaultdict(Counter)
    plain = [(ty, tx) for ty, tx in zip(*np.nonzero(copied))
             if not new[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8].any()]
    for ty, tx in plain:
        s = np.s_[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
        votes[clean[s].tobytes()][out[s].tobytes()] += 1
    for ty, tx in plain:
        s = np.s_[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
        out[s] = np.frombuffer(votes[clean[s].tobytes()].most_common(1)[0][0], np.int64).reshape(8, 8)
    island = (size < ISLAND_MAX)[lab] & land
    out[island] = ours[island]
    out[island & (ndimage.distance_transform_edt(island) <= 1)] = ISLAND_EDGE
    return sea_specks(out, land, log)


FLIPS = (lambda t: t, lambda t: t[:, ::-1], lambda t: t[::-1], lambda t: t[::-1, ::-1])


def sea_specks(out, land, log=print):
    """Vanilla's stipple has flecks of land colours in it (orange DEB47B, plains
    EEE6B4), its rocks or shoals, baked into its repeating sea tiles; beside our
    lighter coast they read as orange dots. A fleck is a clump of such colours
    touching none of our land. Each tile holding one is cleaned once, its flecks
    taking the open sea's colour (the lightest, SEA_RAMP[-1]), and the same
    clean tile replaces every copy of it on the map in any flip (an exact copy
    is vanilla sea, even where our coast line runs a pixel or two out under it),
    so the copies stay alike and cost no new tiles."""
    other = ~np.isin(out, SEA_RAMP)
    lab, n = ndimage.label(other, structure=np.ones((3, 3)))
    on_land = np.zeros(n + 1, bool)
    on_land[np.unique(lab[land])] = True
    speck = other & ~on_land[lab]
    h, w = out.shape
    cleaned = {}                                      # tile bytes (any flip) -> clean tile
    for ty, tx in zip(*np.nonzero(speck.reshape(h // 8, 8, w // 8, 8).any((1, 3)))):
        s = np.s_[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
        if out[s].tobytes() in cleaned:
            continue
        t = np.where(speck[s], SEA_RAMP[-1], out[s])
        for f in FLIPS:
            cleaned.setdefault(f(out[s]).tobytes(), f(t))
    copies = 0
    for ty, tx in np.ndindex(h // 8, w // 8):
        s = np.s_[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
        t = cleaned.get(out[s].tobytes())
        if t is not None:
            out[s] = t
            copies += 1
    log(f'  sea flecks: {len(cleaned) // 4} or so distinct tiles cleaned, {copies} copies replaced')
    return out

# --- 2. borders --------------------------------------------------------------

def vanilla_border_lines(regions):
    """(vanilla's border lines, distance to our nearest border). The lines are the
    BORDER_VANILLA_LINE colours of clean_map() over 6 px from its water, in pieces
    that come within 6 px of one of our borders (so rivers and specks are left out)."""
    clean = clean_map()
    vw = vanilla_water(clean)
    nation = regions >= NATIONS_FROM
    edge = np.zeros_like(nation)
    edge[:, 1:] |= (regions[:, 1:] != regions[:, :-1]) & nation[:, 1:] & nation[:, :-1]
    edge[1:, :] |= (regions[1:, :] != regions[:-1, :]) & nation[1:, :] & nation[:-1, :]
    dedge = ndimage.distance_transform_edt(~edge)
    vline = np.isin(clean, BORDER_VANILLA_LINE) & (ndimage.distance_transform_edt(~vw) > 6)
    lab, n = ndimage.label(vline, structure=np.ones((3, 3)))
    keep = np.zeros(n + 1, bool)
    keep[np.unique(lab[vline & (dedge <= 6)])] = True
    keep[0] = False
    return keep[lab], dedge


def vanilla_border_tiles(out, ground, regions, line, light):
    """Draw the borders with vanilla's own pixels in the tiles where ours follow its line.

    Vanilla's borders come from a small set of tiles used again and again (about 50
    distinct in 198 tiles); ours, drawn along the line pixel by pixel, are mostly new
    tiles. So in each tile where vanilla has a border line (vanilla_border_lines) and
    our line runs within BORDER_VANILLA_NEAR pixels of it (and it of ours), our line
    there is taken out (the ground put back) and vanilla's stroke drawn instead: its
    line colours and the pale ones touching them (BORDER_VANILLA_EDGE), clear of the
    city plates. Where the ground under it is as vanilla's, the tile is vanilla's
    tile and repeats as it did there. Elsewhere our line stays. line and light are
    updated (vanilla's line colours, and the rest of its stroke) for clear_borders.
    Returns the number of tiles."""
    clean = clean_map()
    vline, _ = vanilla_border_lines(regions)
    ring = ndimage.binary_dilation(vline, np.ones((3, 3))) & ~vline & np.isin(clean, BORDER_VANILLA_EDGE)
    plates = np.zeros_like(vline)
    for c in json.load(open(CITIES_JSON))['cities']:
        plates[max(c['y'] - 7, 0):c['y'] + 8, max(c['x'] - 7, 0):c['x'] + 8] = True
    stroke = (vline | ring) & ~plates
    ours = line | light
    d_ours = ndimage.distance_transform_edt(~ours)
    d_van = ndimage.distance_transform_edt(~vline)
    h, w = out.shape
    n = 0
    for ty in range(h // 8):
        for tx in range(w // 8):
            s = np.s_[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            if not vline[s].any() or not line[s].any():
                continue
            if d_ours[s][vline[s]].max() > BORDER_VANILLA_NEAR or d_van[s][line[s]].max() > BORDER_VANILLA_NEAR:
                continue
            t = ground[s].copy()
            t[stroke[s]] = clean[s][stroke[s]]
            out[s] = t
            line[s] = vline[s] & stroke[s]
            light[s] = ring[s] & stroke[s]
            n += 1
    return n


def follow_vanilla_borders(regions):
    """The regions, with the borders between nations moved onto vanilla's border lines.

    Vanilla's lines are the BORDER_VANILLA_LINE colours inland (over 6 px from its
    water), in pieces that come within 6 px of one of our borders (so rivers and
    specks elsewhere are left out). Within BORDER_VANILLA_BAND of our borders every
    land pixel is given again: each nation floods out from its land beyond the band,
    edge to edge, and may not cross a vanilla line; the line's own pixels, and any
    left unreached, take the nearest flooded nation. So where vanilla draws a line
    the border lies on it, and where its line stops short the floods meet about
    where our border was."""
    nation = regions >= NATIONS_FROM
    vline, dedge = vanilla_border_lines(regions)
    band = nation & (dedge <= BORDER_VANILLA_BAND)
    lbl = np.where(nation & ~band, regions, 0)
    free = band & ~vline
    while True:
        changed = False
        for dy, dx in ((0, 1), (0, -1), (1, 0), (-1, 0)):
            nb = np.roll(lbl, (dy, dx), (0, 1))
            m = free & (lbl == 0) & (nb >= NATIONS_FROM)
            if m.any():
                lbl[m] = nb[m]
                changed = True
        if not changed:
            break
    left = nation & (lbl == 0)
    _, (iy, ix) = ndimage.distance_transform_edt(lbl == 0, return_indices=True)
    lbl[left] = lbl[iy[left], ix[left]]
    out = regions.copy()
    out[nation] = lbl[nation]
    return out


def borders(out, regions, ter):
    """Draw the borders between nations of regions (moved onto vanilla's lines
    already) into out; returns (the dark line, the pixels lit or widened beside it)."""
    nation = regions >= NATIONS_FROM
    line = np.zeros_like(nation)
    for dy, dx in ((0, 1), (1, 0)):
        a = regions[:regions.shape[0] - dy, :regions.shape[1] - dx]
        b = regions[dy:, dx:]
        edge = (a != b) & (a >= NATIONS_FROM) & (b >= NATIONS_FROM)
        line[:line.shape[0] - dy, :line.shape[1] - dx] |= edge
    light = np.zeros_like(line)
    light[:, 1:] |= line[:, :-1]
    light[1:, :] |= line[:-1, :]
    inland = np.isin(ter, list(INLAND))
    light &= ~line & inland
    out[light] = BORDER_LIGHT
    out[line & nation] = BORDER
    line &= nation
    # Soften the line's steps: count the line pixels in each 3x3 neighbourhood.
    # Beside a straight run a pixel sees 3; in the inside corner of a step, 5 or more.
    n = ndimage.convolve(line.astype(int), np.ones((3, 3), int), mode='constant')
    inner = ~line & ~light & inland & (n >= 5)
    out[inner] = BORDER_SOFT_INNER
    light = light | inner
    # Widen the line on its unlit side (left and above), as vanilla's lines have a
    # mid brown beside the dark.
    halo = ndimage.binary_dilation(line, ndimage.generate_binary_structure(2, 1)) & ~line & ~light & inland
    out[halo] = BORDER_HALO
    light = light | halo
    return line, light


def clear_borders(lab, ground_only, line, light):
    """Paint the ground back over border pixels near label ink, into the labels layer.

    Within BORDER_CLEAR pixels of the ink the border is gone; out to
    BORDER_FADE the line is drawn in BORDER_LIGHT and its lit edge is gone.
    The base picture keeps its borders whole, so each language's labels
    carry their own gaps."""
    a = np.array(lab)
    ink = a[..., 3] > 0
    dist = ndimage.distance_transform_edt(~ink)
    gone = (line | light) & (dist <= BORDER_CLEAR)
    faded_line = line & ~gone & (dist <= BORDER_FADE)
    faded_light = light & ~gone & (dist <= BORDER_FADE)
    for m, colours in ((gone | faded_light, ground_only), (faded_line, None)):
        m &= ~ink
        if colours is None:
            a[m, :3] = rgb(BORDER_LIGHT)
        else:
            a[m, 0], a[m, 1], a[m, 2] = colours[m] >> 16 & 255, colours[m] >> 8 & 255, colours[m] & 255
        a[m, 3] = 255
    return Image.fromarray(a)


# --- 3. cities ---------------------------------------------------------------

def plates():
    """size -> the commonest vanilla plate of that size (an RGBA array)."""
    src = np.array(Image.open(CITIES_PNG).convert('RGBA'))
    found = {}
    for c in json.load(open(CITIES_JSON))['cities']:
        size = 10 if c['kind'] == 'castle' else 8
        x0, y0 = c['x'] - size // 2, c['y'] - size // 2
        p = src[y0:y0 + size, x0:x0 + size]
        found.setdefault(size, {}).setdefault(p.tobytes(), [0, p])[0] += 1
    return {s: max(v.values(), key=lambda e: e[0])[1] for s, v in found.items()}


def cities_layer(size):
    """The city plates, an RGBA picture of the map's size."""
    img = Image.new('RGBA', size, (0, 0, 0, 0))
    stamps = plates()
    for c in json.load(open(CITIES_JSON))['cities']:
        p = stamps[10 if c['kind'] == 'castle' else 8]
        s = p.shape[0]
        img.alpha_composite(Image.fromarray(p), (c['x'] - s // 2, c['y'] - s // 2))
    return img


# --- 4. labels ---------------------------------------------------------------

class Face:
    """A style's font: ink(text) -> (L coverage array, cap-centre row)."""

    def __init__(self, spec, fonts_dir):
        self.spec = spec
        font = os.path.join(fonts_dir, spec['font'])
        self.caps = spec.get('caps', False)
        self.tracking = spec.get('tracking', 0)
        if font.endswith('.bdf'):
            self.bdf = dialogue_font.read_bdf(font)
            cap = [y for _, y in self.bdf[ord('H')][1]]
            self.cap_mid = (min(cap) + max(cap)) / 2
        else:
            self.bdf = None
            self.ss = spec.get('supersample', 4)
            self.font = ImageFont.truetype(font, spec['px'] * self.ss)
            if 'weight' in spec:
                self.font.set_variation_by_axes([spec['weight']])
            top = self.font.getbbox('H', anchor='ls')[1]
            self.cap_mid = top / 2 / self.ss          # rows above the baseline are negative

    def ink(self, text):
        """(coverage 0-255 as a float array, baseline row)."""
        if self.caps:
            text = text.upper()
        if self.bdf is not None:
            pts, x = set(), 0
            for ch in text:
                if ord(ch) not in self.bdf:
                    sys.exit(f'{ch!r} is not in {self.spec["font"]}')
                dw, glyph = self.bdf[ord(ch)]
                pts |= {(x + gx, gy) for gx, gy in glyph}
                x += dw + self.tracking
            top = min(y for _, y in pts)
            h = max(y for _, y in pts) - top + 1
            w = max(px for px, _ in pts) + 1
            a = np.zeros((h, w))
            for px, py in pts:
                a[py - top, px] = 255
            return a, -top
        ss = self.ss
        asc, desc = self.font.getmetrics()
        pad = 2 * ss
        width = int(sum(self.font.getlength(ch) for ch in text) + self.tracking * ss * len(text)) + 2 * pad
        height = (asc + desc + 2 * pad + ss - 1) // ss * ss
        width = (width + ss - 1) // ss * ss
        slant = self.spec.get('slant', 0)
        lean = int(slant * height) // ss * ss + ss if slant else 0
        im = Image.new('L', (width + lean, height), 0)
        draw = ImageDraw.Draw(im)
        x = pad
        for ch in text:
            draw.text((x, pad + asc), ch, font=self.font, fill=255, anchor='ls')
            x += self.font.getlength(ch) + self.tracking * ss
        if slant:
            # Lean right about the baseline: a row r above it moves r * slant to the right.
            im = im.transform(im.size, Image.AFFINE, (1, slant, -slant * (pad + asc), 0, 1, 0),
                              resample=Image.BILINEAR)
        im = im.resize((im.width // ss, height // ss), Image.BOX)
        a = np.array(im, float)
        cols = np.nonzero(a.max(0) > 0)[0]
        rows = np.nonzero(a.max(1) > 0)[0]
        a = a[rows[0]:rows[-1] + 1, cols[0]:cols[-1] + 1]
        return a, (pad + asc) / ss - rows[0]


def paint(layer, cov, x0, y0, spec):
    """Draw coverage into the RGBA layer at (x0, y0) in the style's ink ramp, with its outline."""
    ramp = [(int(t), rgb(int(c, 16))) for t, c in spec.get('ink', [[128, '412918'], [72, '7B5A39'], [32, 'AC8352']])]
    h, w = cov.shape
    solid = np.zeros((h, w), bool)
    colours = {}
    for y in range(h):
        for x in range(w):
            for t, c in ramp:
                if cov[y, x] >= t:
                    colours[(x, y)] = c
                    solid[y, x] = True
                    break
    if 'outline' in spec:
        oc = rgb(int(spec['outline'], 16))
        grown = ndimage.binary_dilation(np.pad(solid, 1), np.ones((3, 3)) if spec.get('outline_corners', True)
                                        else ndimage.generate_binary_structure(2, 1))
        for y, x in zip(*np.nonzero(grown & ~np.pad(solid, 1))):
            put(layer, x0 + x - 1, y0 + y - 1, oc)
    for (x, y), c in colours.items():
        put(layer, x0 + x, y0 + y, c)


def put(layer, x, y, c):
    if 0 <= x < layer.width and 0 <= y < layer.height:
        layer.putpixel((x, y), c + (255,))


def city_names(path):
    return dict(re.findall(r'^(\w+)\s+\.text\s+"(.*?)(?:\\n)?"', open(path, encoding='utf-8').read(), re.M))


def labels(size, path):
    """The labels of the WorldMapLabels.json at path, an RGBA picture of the map's size."""
    doc = json.load(open(path))
    fonts_dir = os.path.join(ROOT, doc['fonts_dir'])
    faces = {k: Face(v, fonts_dir) for k, v in doc['styles'].items() if not k.startswith('_')}
    layer = Image.new('RGBA', size, (0, 0, 0, 0))
    cities = {c['id']: c for c in json.load(open(CITIES_JSON))['cities']}
    names = city_names(os.path.join(ROOT, doc['city_names']))
    default = doc['city_default']
    snap = doc.get('snap', 0)
    for entry in doc['cities']:
        e = dict(default, **entry)
        if e.get('hide'):
            continue
        c = cities[e['city']]
        face = faces[e['style']]
        cov, base = face.ink(e.get('text', names[e['city']]))
        h, w = cov.shape
        mid = base + face.cap_mid                       # row of the cap-height midline in cov
        half = (10 if c['kind'] == 'castle' else 8) // 2
        dx, dy = e['dx'], e['dy']
        if e['side'] == 'right':
            x0, y0 = c['x'] + half + dx, c['y'] + dy - mid
        elif e['side'] == 'left':
            x0, y0 = c['x'] - half - dx - w, c['y'] + dy - mid
        elif e['side'] == 'above':
            x0, y0 = c['x'] - w / 2 + dx, c['y'] - half - dy - h
        elif e['side'] == 'below':
            x0, y0 = c['x'] - w / 2 + dx, c['y'] + half + dy
        else:
            sys.exit(f'{e["city"]}: side {e["side"]!r}')
        paint_block(layer, [(cov, int(round(x0)), int(round(y0)), doc['styles'][e['style']])], snap)
    for lab in doc['labels']:
        lines = lab['text']
        styles = lab['style'] if isinstance(lab['style'], list) else [lab['style']] * len(lines)
        inked = [faces[s].ink(t) for s, t in zip(lines and styles, lines)]
        gap = lab.get('leading', 2)
        total = sum(cov.shape[0] for cov, _ in inked) + gap * (len(inked) - 1)
        y = lab['at'][1] - total / 2
        block = []
        for (cov, _), s in zip(inked, styles):
            x = lab['at'][0] - cov.shape[1] / 2
            block.append((cov, int(round(x)), int(round(y)), doc['styles'][s]))
            y += cov.shape[0] + gap
        paint_block(layer, block, snap)
    return layer


def paint_block(layer, block, snap):
    """Paint a label's lines [(coverage, x, y, style), ...], first moved together by
    up to snap pixels each way to where they cover the fewest 8x8 tiles (the
    smallest move among equals). Text is new tiles wherever it lies, so a label
    that spans one tile row fewer saves a tile per 8 pixels of its width."""
    def tiles(dx, dy):
        n = 0
        for cov, x, y, spec in block:
            pad = 1 if 'outline' in spec else 0
            h, w = cov.shape[0] + 2 * pad, cov.shape[1] + 2 * pad
            x, y = x + dx - pad, y + dy - pad
            n += ((x + w - 1) // 8 - x // 8 + 1) * ((y + h - 1) // 8 - y // 8 + 1)
        return n
    r = range(-snap, snap + 1)
    _, _, dx, dy = min((tiles(dx, dy), abs(dx) + abs(dy), dx, dy) for dx in r for dy in r)
    for cov, x, y, spec in block:
        paint(layer, cov, x + dx, y + dy, spec)


def target_palettes(lang):
    """{palette: set of usable colours (slots 1-15)} in lang's build."""
    m = scene_pack.load_manifest(MANIFEST)
    cg = scene_pack.load_palette(m['palette'], m['depth'], lang)
    return {p: {c[0] << 16 | c[1] << 8 | c[2] for c in cg[p * 16 + 1:(p + 1) * 16]} for p in MAP_PALETTES}


def report(img, lang):
    """Print the tiles that fit no palette, and the distinct tile and metatile counts."""
    a = packed(np.array(img.convert('RGB')))
    pals = target_palettes(lang)
    bad, tiles = [], set()
    for ty in range(a.shape[0] // 8):
        for tx in range(a.shape[1] // 8):
            t = a[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            if not any(set(np.unique(t).tolist()) <= q for q in pals.values()):
                bad.append((tx * 8, ty * 8))
            tiles.add(min(t.tobytes(), t[:, ::-1].tobytes(), t[::-1].tobytes(), t[::-1, ::-1].tobytes()))
    metas = {a[y:y + 16, x:x + 16].tobytes() for y in range(0, a.shape[0], 16) for x in range(0, a.shape[1], 16)}
    print(f'  {len(tiles)} distinct 8x8 tiles (budget {TILE_BUDGET}), {len(metas)} metatiles (1024); '
          f'{len(bad)} tiles fit no palette' + (f', first at {bad[:5]}' if bad else ''))


def merge_near_tiles(base, full, over):
    """Replace near-duplicate tiles in base (and full) by a more common one (MERGE_PIXELS).

    Only tiles that no label or city plate covers (over) change, and
    only into another such tile: text and plates are new tiles anyway, and a
    plate or a letter copied into the terrain would show. Tiles are taken by
    how often they occur (any flip counts as the same tile); one within
    MERGE_PIXELS differing pixels of a tile already kept becomes it, flipped
    to fit best. Returns the number of distinct tiles merged away."""
    if not MERGE_PIXELS:
        return 0
    from collections import Counter
    h, w = base.shape
    cells = lambda a: a.reshape(h // 8, 8, w // 8, 8).swapaxes(1, 2)
    b, f = cells(base), cells(full)
    free = ~cells(over).any((2, 3))
    canon = {}
    count = Counter()
    for ty, tx in zip(*np.nonzero(free)):
        t = b[ty, tx]
        k = min(fl(t).tobytes() for fl in FLIPS)
        canon[ty, tx] = k
        count[k] += 1
        count.setdefault(k, 0)
    rep = {canon[c]: b[c].copy() for c in canon}
    kept = np.zeros((0, 64), base.dtype)
    into = {}
    for k in sorted(rep, key=lambda k: (-count[k], k)):
        t = rep[k]
        flips = np.stack([fl(t).reshape(64) for fl in FLIPS])
        if len(kept):
            d = (kept[:, None, :] != flips[None]).sum(2)          # kept x flip
            j, fi = np.unravel_index(d.argmin(), d.shape)
            if d[j, fi] <= MERGE_PIXELS:
                # t flipped by FLIPS[fi] is near kept[j]: so t is near kept[j] flipped back the same way
                into[k] = FLIPS[fi](kept[j].reshape(8, 8))
                continue
        kept = np.concatenate([kept, t.reshape(1, 64)])
    for c, k in canon.items():
        if k in into:
            t = b[c]
            # into[k] matches rep[k]'s orientation; rep[k] is t in some flip
            fl = next(fl for fl in FLIPS if fl(t).tobytes() == rep[k].tobytes())
            new = fl(into[k])
            b[c] = new
            f[c] = new
    return len(into)


def fit_palettes(base, full, lab, over, lang):
    """Recolour every tile of full that fits none of the map's palettes, so it does.

    The tile takes the palette it misses by the fewest pixels, and each of those
    pixels the nearest colour (in RGB) that palette has. Where the pixel is the
    base picture's (no label ink, no city plate) base changes with it; otherwise
    the labels layer (lab, RGBA) takes the new colour, opaque, so the base stays
    as drawn (over: where the cities or labels cover the base). Such tiles mix colours no one palette holds: vanilla coast browns
    of palette 3 beside plains, or label ink and the border's light on desert
    beside the coast's pale sand. Returns the number of tiles recoloured."""
    pals = {p: np.array(sorted(c)) for p, c in target_palettes(lang).items()}
    h, w = full.shape
    n = 0
    for ty in range(h // 8):
        for tx in range(w // 8):
            s = np.s_[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            t = full[s]
            miss = {p: ~np.isin(t, c) for p, c in pals.items()}
            if any(not m.any() for m in miss.values()):
                continue
            p = min(miss, key=lambda p: miss[p].sum())
            c = pals[p]
            rgb3 = lambda a: np.stack([a >> 16 & 255, a >> 8 & 255, a & 255], -1)
            d = ((rgb3(t[miss[p]])[:, None, :] - rgb3(c)[None, :, :]) ** 2).sum(-1)
            new = t.copy()
            new[miss[p]] = c[d.argmin(1)]
            own = (base[s] == t) & ~over[s]               # the base's own pixels
            changed = new != t
            base[s] = np.where(changed & own, new, base[s])
            l = lab[s]
            put_lab = changed & ~own
            l[put_lab, 0], l[put_lab, 1], l[put_lab, 2] = new[put_lab] >> 16 & 255, new[put_lab] >> 8 & 255, new[put_lab] & 255
            l[put_lab, 3] = 255
            full[s] = new
            n += 1
    return n


def inputs(lang):
    """Every file render(lang) reads (build.py's dependencies)."""
    doc = json.load(open(labels_json(lang)))
    fonts_dir = os.path.join(ROOT, doc['fonts_dir'])
    fonts = sorted({os.path.join(fonts_dir, v['font']) for k, v in doc['styles'].items() if not k.startswith('_')})
    hl = world_map_bitmaps.HIGHLIGHTS
    highlights = [hl, *(os.path.join(os.path.dirname(hl), l['grid'])
                        for l in scene_pack.load_manifest(hl)['layers'] if 'grid' in l),
                  *(os.path.join(ROOT, s['png']) for s in scene_pack.load_manifest(hl)['sheets'] if 'png' in s)]
    return [TERRAIN_PNG, *highlights, MANIFEST, VANILLA, CITIES_JSON, CITIES_PNG, labels_json(lang),
            os.path.join(ROOT, doc['city_names']), *fonts,
            *{os.path.join(ROOT, s['asm']) for s in scene_pack.load_manifest(MANIFEST)['palette'] if 'asm' in s},
            os.path.abspath(__file__), os.path.join(HERE, 'scene_pack.py'), os.path.join(HERE, 'dialogue_font.py'),
            os.path.join(HERE, 'world_map_bitmaps.py')]


def render(lang, log=print):
    """lang's map: {'WorldMap.png': base (RGB), 'WorldMapCities.png': the plates (RGBA),
    'WorldMapLabels.png': the labels (RGBA)}, the names WorldMap.scene.json packs,
    and 'render': the three drawn together (RGB), as scene_pack draws them."""
    ter = np.array(Image.open(TERRAIN_PNG))
    regions = world_map_bitmaps.regions_from_terrain(ter)
    out = ground(ter, log)
    ground_only = out.copy()
    regions = follow_vanilla_borders(regions)
    line, light = borders(out, regions, ter)
    n = vanilla_border_tiles(out, ground_only, regions, line, light)
    log(f'  {n} border tiles drawn with vanilla\'s line (vanilla_border_tiles)')
    size = (out.shape[1], out.shape[0])
    cities = cities_layer(size)
    lab = clear_borders(labels(size, labels_json(lang)), ground_only, line, light)
    full = to_img(out).convert('RGBA')
    full.alpha_composite(cities)
    full.alpha_composite(lab)
    full_px = packed(np.array(full.convert('RGB')))
    lab = np.array(lab)
    over = (np.array(cities)[..., 3] > 0) | (lab[..., 3] > 0)
    merged = merge_near_tiles(out, full_px, over)
    if merged:
        log(f'  near-duplicate tiles: {merged} merged into others (MERGE_PIXELS {MERGE_PIXELS})')
    fixed = fit_palettes(out, full_px, lab, over, lang)
    if fixed:
        log(f'  {fixed} tiles recoloured to fit a palette (fit_palettes)')
    layers = {'WorldMap.png': to_img(out), 'WorldMapCities.png': cities, 'WorldMapLabels.png': Image.fromarray(lab)}
    # The layers drawn as scene_pack draws them (an overlay pixel at alpha 128 or
    # more replaces the one below) must be the picture the tiles were counted on.
    check = layers['WorldMap.png'].convert('RGBA')
    for name in ('WorldMapCities.png', 'WorldMapLabels.png'):
        a = np.array(layers[name])
        a[..., 3] = np.where(a[..., 3] >= 128, 255, 0)
        check.alpha_composite(Image.fromarray(a))
    if (packed(np.array(check.convert('RGB'))) != full_px).any():
        raise ValueError('world_map_render: the layers do not draw the rendered map')
    layers['render'] = to_img(full_px)
    return layers


def to_img(a):
    return Image.fromarray(np.stack([a >> 16 & 255, a >> 8 & 255, a & 255], -1).astype(np.uint8))


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--lang', default='eng')
    parser.add_argument('--out', help='folder for the pictures (default .build/<lang>.worldmap/)')
    parser.add_argument('--zoom', type=int, default=2)
    args = parser.parse_args()
    if not os.path.exists(labels_json(args.lang)):
        sys.exit(f'{os.path.relpath(labels_json(args.lang), ROOT)}: no labels for {args.lang}')
    out_dir = args.out or os.path.join(ROOT, '.build', f'{args.lang}.worldmap')
    os.makedirs(out_dir, exist_ok=True)
    layers = render(args.lang)
    full = layers.pop('render')
    for name, img in layers.items():
        img.save(os.path.join(out_dir, name))
    full.save(os.path.join(out_dir, 'WorldMapRender.png'))
    land = np.array(Image.open(TERRAIN_PNG)) > LAKE
    ys, xs = np.nonzero(land)
    box = (max(xs.min() - 24, 0), max(ys.min() - 24, 0), min(xs.max() + 25, 1024), min(ys.max() + 25, 1024))
    crop = full.crop(box)
    crop.resize((crop.width * args.zoom, crop.height * args.zoom), Image.NEAREST).save(
        os.path.join(out_dir, 'WorldMapRenderZoom.png'))
    report(full, args.lang)
    print(f'wrote {", ".join(layers)}, WorldMapRender.png and WorldMapRenderZoom.png to '
          f'{os.path.relpath(out_dir, ROOT)}/')


if __name__ == '__main__':
    main()
