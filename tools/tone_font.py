#!/usr/bin/env python3
"""A pixel font whose glyphs carry their own tones, kept as an editable sheet.

usage: tools/tone_font.py preview SHEET OUT.png [--gap N] [TEXT ...]
       tools/tone_font.py reference SHEET OUT.png
       tools/tone_font.py --self-test

The other pixel sheets (tools/label_font.py: alagard/condensed-revised.png,
ark-pixel/narrow-names.png) hold one-bit ink, and the renderer adds the edge
and shadow. A tone sheet holds the finished glyph: the light ink, the grey
edge and the dark shadow drawn by hand, as the vanilla menu font
(gcHiraganaFont) draws them. The renderer copies the tones as they are, so
the anti-aliasing is whatever the sheet shows.

Layout (the same as tools/label_font.py's): 16 cells across and 6 down, 16x16
pixels each, for space ($20) to ~ ($7E) in order, left to right, top to
bottom ($7F unused). Characters beyond ASCII go in further rows of cells,
from the first cell of row 7 (cell 96) on, in the order SHEET.txt lists them
(the sheet's path with .txt for .png: one character per line, '#' lines
ignored); the sheet is as many rows tall as they need. In a cell:
  - rows 0-14 are the glyph, from x = 0: colour 1 the edge, 2 the ink, 3 the
    shadow, 0 background. The face's config gives the baseline row
    ("sheet_baseline").
  - row 15 is the advance: colour 4 (red) from x = 0 for as many pixels as
    the glyph is wide, edge and shadow included. Glyphs are set this wide
    plus the face's `gap`. The space's red bar is its width.
  - colour 5 (yellow) is a guide and is ignored.
A sheet saved in RGB(A) works too: each pixel is read as the nearest of the
palette's colours, and transparency is background.

Narrowing: shorten a glyph's red bar and move its pixels left, or give the
face a negative `gap` so a letter's shadow column shares the next letter's
edge column. Where glyphs overlap, ink wins over shadow, shadow over edge.

Faces: menu_vwf.LabelFont takes a tone sheet as a `faces` entry with "sheet"
in place of "ttf" (label_font.json): keys sheet, sheet_baseline, baseline (the
strip row of the baseline), gap, edge/ink/shadow (the colours each tone is
drawn in; default 1, 2, 3), even and rows as for a TTF face.

preview draws TEXT lines (or a specimen) in menu colours, scaled 4x.
reference writes the sheet scaled 4x with each cell's character beside it.
"""

import os
import sys

from PIL import Image, ImageDraw

CELL, COLS, FIRST, LAST = 16, 16, 0x20, 0x7E
ROWS = (LAST - FIRST + 1 + COLS - 1) // COLS
EDGE, INK, SHADOW, WIDTH, GUIDE = 1, 2, 3, 4, 5
PALETTE = [(48, 72, 136), (128, 128, 144), (248, 248, 248), (16, 16, 24), (255, 0, 0), (255, 200, 0)]
PRIORITY = {INK: 3, SHADOW: 2, EDGE: 1}


def _indexed(img):
    if img.mode == 'P' and img.getpalette() and len(set(img.getpalette()[:3 * len(PALETTE)])) > 1 \
            and [tuple(img.getpalette()[3 * i:3 * i + 3]) for i in range(len(PALETTE))] == PALETTE:
        return img.load()
    rgba = img.convert('RGBA')
    src = rgba.load()
    out = Image.new('P', rgba.size, 0)
    px = out.load()
    for y in range(rgba.height):
        for x in range(rgba.width):
            r, g, b, a = src[x, y]
            if a < 128:
                continue
            px[x, y] = min(range(len(PALETTE)), key=lambda i: sum((u - v) ** 2 for u, v in zip((r, g, b), PALETTE[i])))
    return px


def extras_path(path):
    return os.path.splitext(path)[0] + '.txt'


def read_extras(path):
    """The characters of cells 96 on, from SHEET.txt ([] if there is none)."""
    p = extras_path(path)
    if not os.path.exists(p):
        return []
    out = [l.rstrip('\n') for l in open(p, encoding='utf-8')]
    out = [l for l in out if l and not l.startswith('#')]
    for c in out:
        if len(c) != 1:
            sys.exit(f'{p}: {c!r}: one character per line')
    return out


def cells(extras):
    """[(char, cell number)]: ASCII from cell 0, the extras from cell 96."""
    return ([(chr(c), c - FIRST) for c in range(FIRST, LAST + 1)]
            + [(c, ROWS * COLS + i) for i, c in enumerate(extras)])


def read_sheet(path):
    """{char: (width, {(x, y): tone})}, y 0-14 as drawn in the cell."""
    img = Image.open(path)
    extras = read_extras(path)
    rows = ROWS + (len(extras) + COLS - 1) // COLS
    if img.width != COLS * CELL or img.height < rows * CELL or img.height % CELL:
        sys.exit(f'{path}: {img.width}x{img.height}; this tone sheet is {COLS * CELL}x{rows * CELL}'
                 f' (ASCII and the {len(extras)} characters of {os.path.basename(extras_path(path))})')
    px = _indexed(img)
    glyphs = {}
    for ch, k in cells(extras):
        code = ord(ch)
        x0, y0 = k % COLS * CELL, k // COLS * CELL
        width = 0
        while width < CELL and px[x0 + width, y0 + CELL - 1] == WIDTH:
            width += 1
        tones = {}
        for y in range(CELL - 1):
            for x in range(CELL):
                t = px[x0 + x, y0 + y]
                if t in (EDGE, INK, SHADOW):
                    if x >= width:
                        sys.exit(f'{path}: {ch!r} has a pixel at x={x}, past its red width bar ({width})')
                    tones[(x, y)] = t
        glyphs[ch] = (width, tones)
    return glyphs


def write_sheet(glyphs, path):
    """Write the sheet, and SHEET.txt for the characters beyond ASCII (in the
    order of glyphs)."""
    extras = [c for c in glyphs if not FIRST <= ord(c) <= LAST]
    rows = ROWS + (len(extras) + COLS - 1) // COLS
    img = Image.new('P', (COLS * CELL, rows * CELL), 0)
    img.putpalette([v for c in PALETTE for v in c] + [0] * (768 - 3 * len(PALETTE)))
    px = img.load()
    if extras:
        with open(extras_path(path), 'w', encoding='utf-8') as f:
            f.write(f'# The characters of {os.path.basename(path)} beyond ASCII, in cell order from cell 96\n'
                    '# (row 7, column 1), one per line: tools/tone_font.py. Add a line here and draw\n'
                    '# the glyph in the next cell to add a character.\n')
            f.writelines(c + '\n' for c in extras)
    for ch, k in cells(extras):
        if ch not in glyphs:
            continue
        width, tones = glyphs[ch]
        x0, y0 = k % COLS * CELL, k // COLS * CELL
        for (x, y), t in tones.items():
            px[x0 + x, y0 + y] = t
        for x in range(width):
            px[x0 + x, y0 + CELL - 1] = WIDTH
    img.save(path)


def set_line(text, glyphs, gap=0):
    """{(x, y): tone} for one line, y as in the sheet, and its width in px."""
    out, x = {}, 0
    for ch in text:
        if ch not in glyphs:
            raise ValueError(f'{ch!r} is not in the tone font')
        width, tones = glyphs[ch]
        for (gx, gy), t in tones.items():
            q = (x + gx, gy)
            if PRIORITY[t] > PRIORITY.get(out.get(q), 0):
                out[q] = t
        x += width + gap
    return out, max((p[0] for p in out), default=-1) + 1


def render(text, glyphs, spec, rows=16):
    """(width in tiles, {(x, y): colour}) for a strip, as LabelFont's faces return."""
    line, width = set_line(text, glyphs, spec.get('gap', 0))
    if not line:
        raise ValueError('nothing to draw')
    dy = spec.get('baseline', spec.get('sheet_baseline', 10)) - spec.get('sheet_baseline', 10)
    ys = [y + dy for _, y in line]
    if min(ys) < 0 or max(ys) > rows - 1:
        raise ValueError(f'"{text}" has pixels on rows {min(ys)}-{max(ys)}; the strip holds 0-{rows - 1} '
                         f'(change "baseline")')
    tiles = (width + 7) // 8
    if spec.get('even') and tiles % 2:
        tiles += 1
    x0 = (tiles * 8 - width) // 2 if spec.get('even') else 0
    colour = {EDGE: spec.get('edge', 1), INK: spec.get('ink', 2), SHADOW: spec.get('shadow', 3)}
    return tiles, {(x + x0, y + dy): colour[t] for (x, y), t in line.items()}


SPECIMEN = ['ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz', '0123456789 .,:;!?\'"-/()+%&*',
            'Sigurd   Lord Knight   Lv 12', 'Silver Sword   Hit 85   Wt 7',
            "Quan's Leaf Lance: +5 Str, -2 Spd", 'The quick brown fox jumps over the lazy dog']
MENU = [(24, 32, 88), (96, 96, 112), (248, 248, 248), (24, 24, 40)]


def preview(sheet, out, lines, gap=0):
    glyphs = read_sheet(sheet)
    strips = []
    for line in lines or SPECIMEN:
        px, w = set_line(line, glyphs, gap)
        strips.append((px, w))
    width = max(w for _, w in strips) + 8
    img = Image.new('RGB', (width, 16 * len(strips) + 8), MENU[0])
    for i, (px, _) in enumerate(strips):
        for (x, y), t in px.items():
            img.putpixel((4 + x, 4 + i * 16 + y), MENU[t])
    img.resize((img.width * 4, img.height * 4), Image.NEAREST).save(out)


def reference(sheet, out):
    src = Image.open(sheet).convert('RGB')
    scale, pad = 4, 14
    img = Image.new('RGB', (COLS * (CELL * scale + pad), src.height * scale), (50, 50, 60))
    d = ImageDraw.Draw(img)
    for ch, k in cells(read_extras(sheet)):
        code = ord(ch)
        cx, cy = k % COLS, k // COLS
        cell = src.crop((cx * CELL, cy * CELL, cx * CELL + CELL, cy * CELL + CELL))
        x = cx * (CELL * scale + pad)
        img.paste(cell.resize((CELL * scale, CELL * scale), Image.NEAREST), (x + pad, cy * CELL * scale))
        d.text((x + 2, cy * CELL * scale + 2), 'sp' if code == 0x20 else ch, fill=(255, 255, 0))
    img.save(out)


def self_test():
    import tempfile
    glyphs = {'A': (3, {(0, 0): EDGE, (1, 0): INK, (2, 0): SHADOW}), ' ': (4, {}), 'B': (2, {(0, 1): INK, (1, 1): SHADOW}),
              '’': (1, {(0, 2): INK}), 'é': (2, {(1, 14): SHADOW})}
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, 's.png')
        write_sheet(glyphs, p)
        back = read_sheet(p)
        for c, g in glyphs.items():
            assert back[c] == g, (c, back[c])
        Image.open(p).convert('RGBA').save(os.path.join(d, 'rgba.png'))
        assert read_sheet(os.path.join(d, 'rgba.png'))['A'] == glyphs['A']
    line, w = set_line('AA', glyphs, gap=-1)          # the second A's edge falls on the first's shadow
    assert w == 5 and line[(2, 0)] == SHADOW and line[(3, 0)] == INK, (w, line)
    tiles, px = render('A B', glyphs, {'sheet_baseline': 0, 'baseline': 3, 'ink': 1, 'edge': 3})
    assert tiles == 2 and px[(1, 3)] == 1 and px[(0, 3)] == 3 and px[(7, 4)] == 1, px
    print('tone_font.py self-test passed')


def main():
    a = sys.argv[1:]
    gap = 0
    if '--gap' in a:
        i = a.index('--gap')
        gap = int(a[i + 1])
        del a[i:i + 2]
    if a == ['--self-test']:
        self_test()
    elif len(a) >= 3 and a[0] == 'preview':
        preview(a[1], a[2], a[3:], gap)
    elif len(a) == 3 and a[0] == 'reference':
        reference(a[1], a[2])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
