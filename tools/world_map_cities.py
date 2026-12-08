#!/usr/bin/env python3
"""The world map's cities, and the pulsing rings the scripts place on them.

usage: tools/world_map_cities.py extract [--force]
       tools/world_map_cities.py check [--lang LANG] [--verbose]

gfx/scenes/worldmap/WorldMapCities.json lists the 46 cities of the world
map (BG1, 1024x1024): each one's id (its label in CastleNames, the castle
list the menus name it by), the centre of its dot in map pixels, and its
kind (the 9 large dots are "castle", the 37 small ones "town"). Its
"markers" give, for each marker type the scripts show, the cities its rings
sit on. The dots themselves are drawn in WorldMapCities.png, one of the
scene's overlays; the JSON and the PNG must agree.

The dots never move or change colour. The pulse is a sprite: the marker
types in data/worldmap/WorldMapMarkerSprites.csv point at sprite arrays in
engine/worldmap/markers.asm, each a list of 16x16 rings (tile $21), and
rsCycleWorldMapSpriteColors cycles colour 5 of sprite palettes 1 and 2. A
script places a marker with WM_MARKER (events) or DIALOGUE_WMM (dialogue
text) at a screen position, while the map is scrolled by the last
WM_SCROLL. A ring at sprite offset (dx, dy) is centred on map pixel

    scroll + position + (dx, dy) + 8

so moving a city's dot leaves its ring behind. check replays every world
map script (events/*/Event*WorldMap.asm, and the dialogue each WM_DIALOGUE
shows, in LANG's text where it has its own) and fails unless every ring
lands on its city:

  - "rings" markers (one ring per city, or a set such as the six duchies):
    each ring within TOLERANCE (3) pixels of its city. A ring placed off the
    screen (the duchies' seventh, under Miletos) is listed as null.
  - "route" markers (rings appearing one by one along a road): the first
    ring on the "from" city, and the last ring "end" pixels from the "to"
    city, as vanilla has it (some routes stop short of their city).

The epilogue's Grannvale pieces (dialogueChapterEpilogueWorldMap_Grannvale_
Piece_*) are chosen by code, not by WM_DIALOGUE: each is shown under the
scroll of the WM_DIALOGUE whose label begins its own.

extract made the JSON from the vanilla dots and scripts (a one-time step;
it refuses to overwrite without --force).
Its names for the 21 cities no marker points at come from the vanilla label
art. The JSON is the source afterwards: move a city there and in
WorldMapCities.png together, then fix the scripts check names.
"""
import argparse
import csv
import datetime
import glob
import json
import os
import re
import sys

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CITIES_JSON = 'gfx/scenes/worldmap/WorldMapCities.json'
CITIES_PNG = 'gfx/scenes/worldmap/WorldMapCities.png'
MARKER_CSV = 'data/worldmap/WorldMapMarkerSprites.csv'
MARKERS_ASM = 'engine/worldmap/markers.asm'
CASTLE_NAMES = 'text/menutext/CastleNames.asm'
TOLERANCE = 3      # vanilla: Edda's and Peruluke's rings sit 2 px off their dots, the Ribaut-Dahna route starts 2.2 px off
SCREEN = (256, 224)

# extract: the cities no single-ring marker names, by the vanilla label beside
# each dot (map pixel of the dot's centre -> CastleNames label).
NAMED_BY_LABEL = {
    (348, 332): 'Orgahil', (412, 364): 'Sailane', (580, 372): 'Rubeck',
    (340, 396): 'Madino', (284, 420): 'Sylvale', (260, 460): 'Anphony',
    (364, 476): 'Agusti', (332, 524): 'Mackily', (212, 540): 'Heirhein',
    (260, 580): 'Nordion', (316, 604): 'Evans', (196, 644): 'Verdane',
    (460, 692): 'Miletos', (692, 692): 'Cappadocia', (268, 708): 'Marpha',
    (388, 708): 'Genoa', (620, 716): 'Lutetia', (756, 724): 'Thracia',
    (524, 724): 'Kronos', (460, 748): 'Rhodos', (660, 788): 'Galatia',
}


def path(rel):
    return os.path.join(ROOT, rel)


def number(expr):
    """A script coordinate: a number or simple arithmetic (17.5 * 16)."""
    if not re.fullmatch(r'[\d.\s*+\-/()]+', expr):
        raise ValueError(f'not a coordinate: {expr!r}')
    value = eval(expr, {'__builtins__': {}})
    if value != int(value):
        raise ValueError(f'coordinate {expr!r} is not a whole pixel')
    return int(value)


def read_dots():
    """The dots in WorldMapCities.png: [(centre_x, centre_y, size)], by connected opaque pixels."""
    im = Image.open(path(CITIES_PNG)).convert('RGBA')
    w, h = im.size
    alpha = im.getchannel('A').load()
    seen = set()
    dots = []
    for y in range(h):
        for x in range(w):
            if alpha[x, y] and (x, y) not in seen:
                stack, pixels = [(x, y)], []
                seen.add((x, y))
                while stack:
                    px, py = stack.pop()
                    pixels.append((px, py))
                    for nx, ny in ((px + 1, py), (px - 1, py), (px, py + 1), (px, py - 1)):
                        if 0 <= nx < w and 0 <= ny < h and alpha[nx, ny] and (nx, ny) not in seen:
                            seen.add((nx, ny))
                            stack.append((nx, ny))
                xs = [p[0] for p in pixels]
                ys = [p[1] for p in pixels]
                size = max(xs) - min(xs) + 1
                if size != max(ys) - min(ys) + 1 or len(pixels) != size * size:
                    raise ValueError(f'dot at ({min(xs)}, {min(ys)}) is not a filled square')
                dots.append((min(xs) + size // 2, min(ys) + size // 2, size))
    return dots


def read_sprites():
    """Marker type -> list of ring offsets (dx, dy), from the CSV and markers.asm."""
    src = open(path(MARKERS_ASM)).read()
    arrays = {}
    for m in re.finditer(r'^\s*(aWorldMapSprite\d+) ;.*\n((?:\s*_Sprites.*\n)+)', src, re.M):
        arrays[m.group(1)] = [(int(dx), int(dy)) for dx, dy in
                              re.findall(r'\(\s*(-?\d+),\s*(-?\d+)\)', m.group(2))]
    sprites = {}
    with open(path(MARKER_CSV)) as f:
        for row in csv.reader(f):
            if row and row[0].startswith('WMM_'):
                sprites[row[0]] = arrays[row[1]]
    return sprites


_SCRIPTS = None


def dialogue_source(rel, lang):
    """The .txt a dialogue include is built from (tools/dialogue_md.py writes them to
    .build/dialogue/), LANG's if it translates the script."""
    global _SCRIPTS
    if _SCRIPTS is None:
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        import dialogue_md
        _SCRIPTS = dialogue_md.expand(quiet=True)
    script = rel[len('text/dialogue/compiled/'):-len('.dialogue.txt')]
    out = _SCRIPTS.get(lang, {}).get(script) or _SCRIPTS['jpn'][script]
    return os.path.relpath(out, ROOT)


def replay(lang):
    """Every marker the world map scripts show: [(where, marker type, [(x, y) ring centres], [on screen])]."""
    build = open(path('build.asm')).read()
    dialogues = dict(re.findall(r'^\s*(dialogue\w+)\s+\.include\s+"([^"]+)"', build, re.M))
    sprites = read_sprites()
    wmm = re.compile(r'(?:WM_MARKER|DIALOGUE_WMM) \[([^,\]]+),([^\]]+)\],\s*\w+,\s*(\w+)')
    shown = []
    scrolls = {}       # dialogue label -> scroll it is shown under

    def place(where, scroll, text):
        for m in wmm.finditer(text):
            x, y, kind = number(m.group(1)), number(m.group(2)), m.group(3)
            rings, visible = [], []
            for dx, dy in sprites[kind]:
                sx, sy = x + dx + 8, y + dy + 8
                rings.append((scroll[0] + sx, scroll[1] + sy))
                visible.append(0 <= sx < SCREEN[0] and 0 <= sy < SCREEN[1])
            shown.append((where, kind, rings, visible))

    for event in sorted(glob.glob(path('events/*/Event*WorldMap.asm'))):
        name = os.path.basename(event)[:-4]
        scroll = None
        for n, line in enumerate(open(event), 1):
            m = re.search(r'WM_SCROLL \[([^,\]]+),([^\]]+)\]', line)
            if m:
                scroll = (number(m.group(1)), number(m.group(2)))
            if 'WM_MARKER' in line:
                place(f'{name}:{n}', scroll, line)
            m = re.search(r'WM_DIALOGUE (\w+)', line)
            if m:
                label = m.group(1)
                scrolls[label] = scroll
                src = dialogue_source(dialogues[label], lang)
                place(f'{name}:{n} {src}', scroll, open(path(src)).read())

    # Dialogue no WM_DIALOGUE shows (the epilogue's Grannvale pieces) takes the
    # scroll of the longest shown label that begins its own.
    for label, rel in dialogues.items():
        if label in scrolls or '/' not in rel:
            continue
        src = dialogue_source(rel, lang)
        if not os.path.exists(path(src)) or not wmm.search(open(path(src)).read()):
            continue
        parents = [p for p in scrolls if label.replace('_', '').startswith(p.replace('_', ''))]
        if not parents:
            raise ValueError(f'{src}: shows markers, but no world map script reaches {label}')
        place(f'{label} {src}', scrolls[max(parents, key=len)], open(path(src)).read())
    return shown


def distance(a, b):
    return ((a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2) ** 0.5


def nearest(cities, point):
    return min(cities, key=lambda c: distance(point, cities[c]))


def cmd_extract(force):
    out = path(CITIES_JSON)
    if os.path.exists(out) and not force:
        sys.exit(f'{CITIES_JSON} exists; it is the source now (--force to overwrite)')
    order = re.findall(r'^(\w+)\s+\.text', open(path(CASTLE_NAMES)).read(), re.M)
    dots = {(x, y): size for x, y, size in read_dots()}
    names = {}
    for where, kind, rings, visible in replay('jpn'):
        if len(rings) == 1:
            ring = rings[0]
            dot = min(dots, key=lambda d: distance(d, ring))
            if distance(dot, ring) > TOLERANCE:
                sys.exit(f'{where}: {kind} lands on no dot')
            label = re.sub(r'Ch(\d\d|P)$', '', kind[4:])
            label = {'Peruluke': 'Peruluke'}.get(label, label)
            names.setdefault(dot, label)
    names.update(NAMED_BY_LABEL)
    if set(names) != set(dots) or sorted(names.values()) != sorted(order):
        sys.exit('the dots and the castle list do not pair up')
    cities = {names[d]: d for d in dots}
    entries = [{'id': c, 'x': cities[c][0], 'y': cities[c][1],
                'kind': 'castle' if dots[cities[c]] == 10 else 'town'} for c in order]

    markers = {}
    for where, kind, rings, visible in replay('jpn'):
        if kind in markers:
            continue
        if len(rings) == 1 or all(distance(r, cities[nearest(cities, r)]) <= TOLERANCE
                                  for r, v in zip(rings, visible) if v):
            markers[kind] = {'rings': [nearest(cities, r) if v else None
                                       for r, v in zip(rings, visible)]}
        else:
            start, end = nearest(cities, rings[0]), nearest(cities, rings[-1])
            markers[kind] = {'route': [start, end],
                             'end': [rings[-1][0] - cities[end][0], rings[-1][1] - cities[end][1]]}

    today = datetime.date.today().isoformat()
    doc = {
        '_comment': (f'Made by tools/world_map_cities.py extract from {CITIES_PNG} and the world map '
                     f'scripts on {today}; the source from then on: edit by hand, with '
                     f'{CITIES_PNG}, and run tools/world_map_cities.py check. x and y are '
                     'the centre of the dot in map pixels (a ring sprite at x - 8, y - 8 covers it). '
                     'id is the CastleNames label; a language names the city from its CastleNames. '
                     'markers: the cities each marker type\'s rings sit on (see the tool).'),
        'cities': entries,
        'markers': dict(sorted(markers.items())),
    }
    with open(out, 'w') as f:
        f.write(format_json(doc))
    print(f'wrote {CITIES_JSON}: {len(entries)} cities, {len(markers)} marker types')


def format_json(doc):
    """One city or marker per line."""
    lines = ['{', f'  "_comment": {json.dumps(doc["_comment"], ensure_ascii=False)},', '  "cities": [']
    lines += [f'    {json.dumps(c)}' + (',' if i < len(doc['cities']) - 1 else '')
              for i, c in enumerate(doc['cities'])]
    lines += ['  ],', '  "markers": {']
    items = list(doc['markers'].items())
    lines += [f'    {json.dumps(k)}: {json.dumps(v)}' + (',' if i < len(items) - 1 else '')
              for i, (k, v) in enumerate(items)]
    lines += ['  }', '}', '']
    return '\n'.join(lines)


def cmd_check(lang, verbose):
    doc = json.load(open(path(CITIES_JSON)))
    cities = {c['id']: (c['x'], c['y']) for c in doc['cities']}
    errors = []

    order = re.findall(r'^(\w+)\s+\.text', open(path(CASTLE_NAMES)).read(), re.M)
    if sorted(cities) != sorted(order):
        errors.append(f'{CITIES_JSON}: ids are not the CastleNames labels '
                      f'(missing {sorted(set(order) - set(cities))}, extra {sorted(set(cities) - set(order))})')
    dots = {(x, y): size for x, y, size in read_dots()}
    for c in doc['cities']:
        size = dots.pop((c['x'], c['y']), None)
        if size is None:
            errors.append(f'{c["id"]}: no dot centred at ({c["x"]}, {c["y"]}) in {CITIES_PNG}')
        elif (size == 10) != (c['kind'] == 'castle'):
            errors.append(f'{c["id"]}: a {size}-pixel dot, but kind {c["kind"]}')
    for (x, y), size in dots.items():
        errors.append(f'{CITIES_PNG}: the dot at ({x}, {y}) is no city in {CITIES_JSON}')

    shown = replay(lang)
    for where, kind, rings, visible in shown:
        spec = doc['markers'].get(kind)
        if spec is None:
            errors.append(f'{where}: {kind} is not in {CITIES_JSON}\'s markers')
            continue
        if 'rings' in spec:
            if len(spec['rings']) != len(rings):
                errors.append(f'{where}: {kind} has {len(rings)} rings, the JSON {len(spec["rings"])}')
                continue
            for ring, city, v in zip(rings, spec['rings'], visible):
                if city is None:
                    continue
                if not v:
                    errors.append(f'{where}: {kind}\'s ring for {city} is off the screen')
                elif distance(ring, cities[city]) > TOLERANCE:
                    errors.append(f'{where}: {kind}\'s ring at {ring} is not on {city} {cities[city]}')
        else:
            start, end = spec['route']
            want_end = (cities[end][0] + spec['end'][0], cities[end][1] + spec['end'][1])
            if distance(rings[0], cities[start]) > TOLERANCE:
                errors.append(f'{where}: {kind} starts at {rings[0]}, not on {start} {cities[start]}')
            if distance(rings[-1], want_end) > TOLERANCE:
                errors.append(f'{where}: {kind} ends at {rings[-1]}, not at {want_end} by {end}')
        if verbose:
            print(f'{where}: {kind} {rings[0]}' + (f' .. {rings[-1]}' if len(rings) > 1 else ''))

    for e in errors:
        print(e, file=sys.stderr)
    if errors:
        sys.exit(f'{len(errors)} problem(s)')
    print(f'{len(cities)} cities, {len(shown)} markers shown ({lang}): every ring on its city')


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = parser.add_subparsers(dest='cmd', required=True)
    p = sub.add_parser('extract')
    p.add_argument('--force', action='store_true')
    p = sub.add_parser('check')
    p.add_argument('--lang', default='jpn')
    p.add_argument('--verbose', action='store_true')
    args = parser.parse_args()
    if args.cmd == 'extract':
        cmd_extract(args.force)
    else:
        cmd_check(args.lang, args.verbose)


if __name__ == '__main__':
    main()
