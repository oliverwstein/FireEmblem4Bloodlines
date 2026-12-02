#!/usr/bin/env python3
"""Split the world map picture into layers (one-time steps).

usage: tools/world_map_split.py labels [--force]
       tools/world_map_split.py cities [--force]

The world map (gfx/scenes/worldmap/WorldMap.scene.json) is BG1, 1024x1024
pixels of 16x16 metatiles. The manifest packs a bare map with two overlays
drawn over it in order:

- WorldMap.png: terrain and coastlines.
- WorldMapCities.png: the city dots on their plates (RGBA).
- WorldMapLabels.png: the place names (RGBA).

Drawn together they give back the vanilla picture pixel for pixel, so the
build stays byte-identical. The region highlights are not here: they are a
separate BG2 layer (WorldMapHighlights.scene.json).

labels takes the names out of the vanilla picture. They are drawn into the
tiles: sheet tiles 176-653 of gcWorldMapTiles hold the lettering with the
terrain behind each letter, except tile 633, the open sea. Letters are drawn
in seven dark and anti-aliasing browns (TEXT_COLOURS), the same browns as
coasts and rivers. Each lettering cell is compared with every cell elsewhere
on the map (all four flips); the best match agrees on the pixels that are not
text brown. Text-brown pixels that differ from a close match take its pixels;
in a cell nothing matches closely (text across the edge of a terrain patch,
or on a label plate), they take the commonest colour around them instead,
repeatedly, so rivers and coasts carry on through. City dots (blue rings) are
left alone. Small specks of text brown left near a label afterwards are
filled the same way. It writes WorldMap.png and WorldMapLabels.png.

cities takes the dots out of WorldMap.png as it is now: every blue ring
(DOT_BLUE, 8 pixels or more; 37 towns of 12, 9 castles of 20) with its brown
ring and plate, 2 pixels beyond the blue. The plates are filled from the
terrain around them as above. It writes WorldMapCities.png and rewrites
WorldMap.png.

WorldMap.png was retouched by hand after both steps; the PNGs are the source.
Each step refuses to overwrite its outputs without --force.
"""
import argparse
import os
import sys
from collections import Counter, deque

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import scene_pack
from PIL import Image

MANIFEST = os.path.join(scene_pack.SCENES_DIR, 'worldmap', 'WorldMap.scene.json')
LETTERING_TILES = set(range(176, 654)) - {633}
TEXT_COLOURS = {0x7B5A39, 0xAC8352, 0x4A3120, 0x412918, 0xC59C6A, 0x8B734A, 0x5A4A31, 0x947B4A}
DOT_BLUE = 0x94ACE6
# Colours a fill must not bring in where a letter was: text browns and the dots' blues.
BAD_FILL = TEXT_COLOURS | {DOT_BLUE, 0x5A73BD, 0x29317B, 0x8394C5}
CLOSE = 32     # a match scoring below this fills from the matched cell


def rgb(c):
    return c[0] << 16 | c[1] << 8 | c[2]


def render(manifest):
    """The map as packed now, and the 8x8 cell words, from the committed sheet, tileset and tilemap."""
    m = scene_pack.load_manifest(manifest)
    layer = m['layers'][0]
    cgram = scene_pack.load_palette(m['palette'], m['depth'])
    tiles = [scene_pack.read_seed_sheet(scene_pack.repo_path(scene_pack.sheet_source(s)), m['depth'])
             for s in m['sheets']]
    words = scene_pack.layer_words(layer)
    img = scene_pack._layer_image(words, layer, tiles, cgram, 1 << m['depth'])
    return img, words, layer['width'], layer['height']


def components(mask, W, H):
    """8-connected components of a set of (x, y) pixels: a list of pixel lists."""
    seen, out = set(), []
    for p in mask:
        if p in seen:
            continue
        seen.add(p)
        comp, q = [], deque([p])
        while q:
            x, y = q.popleft()
            comp.append((x, y))
            for dy in (-1, 0, 1):
                for dx in (-1, 0, 1):
                    n = (x + dx, y + dy)
                    if n in mask and n not in seen:
                        seen.add(n)
                        q.append(n)
        out.append(comp)
    return out


def fill(px, holes, W, H):
    """Give each hole pixel the commonest colour among its 8 neighbours that are not holes, repeatedly."""
    holes = set(holes)
    while holes:
        fills = []
        for x, y in holes:
            nb = [px[yy * W + xx] for yy in range(max(y - 1, 0), min(y + 2, H))
                  for xx in range(max(x - 1, 0), min(x + 2, W)) if (xx, yy) not in holes]
            if nb:
                fills.append((x, y, Counter(nb).most_common(1)[0][0]))
        if not fills:
            break
        for x, y, v in fills:
            px[y * W + x] = v
            holes.discard((x, y))


def split(manifest):
    img, words, cw, ch = render(manifest)
    W, H = img.size
    orig = [rgb(c) for c in img.convert("RGB").get_flattened_data()]

    def block(px, cx, cy):
        return tuple(px[(cy * 8 + y) * W + cx * 8 + x] for y in range(8) for x in range(8))

    # City dots: blue clusters of 8 pixels or more, kept with a 2-pixel margin.
    blue = {(i % W, i // W) for i, c in enumerate(orig) if c == DOT_BLUE}
    protect = set()
    for comp in components(blue, W, H):
        if len(comp) < 8:
            continue
        xs, ys = [p[0] for p in comp], [p[1] for p in comp]
        protect |= {(x, y) for x in range(min(xs) - 2, max(xs) + 3) for y in range(min(ys) - 2, max(ys) + 3)}
    text = TEXT_COLOURS | {DOT_BLUE}   # a stray blue pixel inside a letter is lettering

    lettering = [(cx, cy) for cy in range(ch) for cx in range(cw)
                 if words[cy * cw + cx] & 0x3FF in LETTERING_TILES]
    letter_set = set(lettering)
    cands = set()
    for cy in range(ch):
        for cx in range(cw):
            if (cx, cy) in letter_set:
                continue
            b = block(orig, cx, cy)
            rows = [b[y * 8:y * 8 + 8] for y in range(8)]
            for hf in (False, True):
                for vf in (False, True):
                    r = rows[::-1] if vf else rows
                    cands.add(tuple(v for row in r for v in (row[::-1] if hf else row)))
    cands = list(cands)

    out = list(orig)
    holes = []
    for cx, cy in lettering:
        b = block(orig, cx, cy)
        free = [b[k] in text and (cx * 8 + k % 8, cy * 8 + k // 8) not in protect for k in range(64)]
        best, best_score = None, None
        for c in cands:
            s = 0
            for k in range(64):
                if c[k] != b[k]:
                    s += 1 if free[k] else 16
                if free[k] and c[k] in BAD_FILL:
                    s += 8
                if best_score is not None and s >= best_score:
                    break
            if best_score is None or s < best_score:
                best, best_score = c, s
        for k in range(64):
            if free[k] and best[k] != b[k]:
                x, y = cx * 8 + k % 8, cy * 8 + k // 8
                if best_score < CLOSE:
                    out[y * W + x] = best[k]
                else:
                    holes.append((x, y))
    fill(out, holes, W, H)

    # Specks: text-brown pieces of 6 pixels or fewer left in or beside a lettering cell.
    near = {(cx + dx, cy + dy) for cx, cy in lettering for dx in (-1, 0, 1) for dy in (-1, 0, 1)}
    brown = {(i % W, i // W) for i, c in enumerate(out)
             if c in text and (i % W, i // W) not in protect and (i % W // 8, i // W // 8) in near}
    specks = [p for comp in components(brown, W, H) if len(comp) <= 6 for p in comp]
    fill(out, specks, W, H)

    base = Image.new('RGB', (W, H))
    base.putdata([(c >> 16, c >> 8 & 255, c & 255) for c in out])
    labels = Image.new('RGBA', (W, H))
    labels.putdata([(c >> 16, c >> 8 & 255, c & 255, 255) if c != o else (0, 0, 0, 0)
                    for c, o in zip(orig, out)])
    return base, labels, len(lettering), sum(1 for c, o in zip(orig, out) if c != o)


def split_cities(base_path):
    """Lift the city dots out of the map: returns (bare map, dots overlay, dot count)."""
    img = Image.open(base_path).convert('RGB')
    W, H = img.size
    px = [rgb(c) for c in img.get_flattened_data()]
    blue = {(i % W, i // W) for i, c in enumerate(px) if c == DOT_BLUE}
    boxes = []
    for comp in components(blue, W, H):
        if len(comp) < 8:
            continue
        xs, ys = [p[0] for p in comp], [p[1] for p in comp]
        boxes.append((min(xs) - 2, min(ys) - 2, max(xs) + 3, max(ys) + 3))
    holes = {(x, y) for x0, y0, x1, y1 in boxes for y in range(y0, y1) for x in range(x0, x1)}
    out = list(px)
    fill(out, holes, W, H)
    base = Image.new('RGB', (W, H))
    base.putdata([(c >> 16, c >> 8 & 255, c & 255) for c in out])
    dots = Image.new('RGBA', (W, H))
    dots.putdata([(c >> 16, c >> 8 & 255, c & 255, 255) if (i % W, i // W) in holes else (0, 0, 0, 0)
                  for i, c in enumerate(px)])
    return base, dots, len(boxes)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('step', choices=('labels', 'cities'))
    ap.add_argument('--force', action='store_true', help="overwrite the step's outputs")
    args = ap.parse_args()
    m = scene_pack.load_manifest(MANIFEST)
    layer = m['layers'][0]
    mdir = os.path.dirname(MANIFEST)
    base_path = os.path.join(mdir, layer['png'])
    overlay = os.path.join(mdir, 'WorldMapLabels.png' if args.step == 'labels' else 'WorldMapCities.png')
    for t in ([base_path] if args.step == 'labels' else []) + [overlay]:
        if os.path.exists(t) and not args.force:
            sys.exit(f'{t} exists; pass --force to replace it')
    if args.step == 'labels':
        base, labels, cells, changed = split(MANIFEST)
        base.save(base_path)
        labels.save(overlay)
        print(f'{cells} lettering cells, {changed} label pixels: {base_path}, {overlay}')
    else:
        base, dots, n = split_cities(base_path)
        base.save(base_path)
        dots.save(overlay)
        print(f'{n} city dots: {overlay}; {base_path} rewritten')


if __name__ == '__main__':
    main()
