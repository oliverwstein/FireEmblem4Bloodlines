#!/usr/bin/env python3
"""A pixel font whose glyphs carry their own tones, kept as an editable sheet.

usage: tools/tone_font.py preview SHEET OUT.png [--gap N] [TEXT ...]
       tools/tone_font.py reference SHEET OUT.png
       tools/tone_font.py compare SHEET_A SHEET_B OUT.png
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
drawn in; default 1, 2, 3), even and rows as for a TTF face, x: blank pixels
before the line (to place it within a tile), and clip: drop
shadow pixels that fall below the strip (a descender's last row when the
baseline is low) instead of failing.

preview draws TEXT lines (or a specimen) in menu colours, scaled 4x.
reference writes the sheet scaled 4x with each cell's character beside it.
compare draws each character of SHEET_A and SHEET_B one above the other
(A on top), scaled 4x, with each glyph's red width bar and its width in
pixels, for choosing between two versions glyph by glyph.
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
    if spec.get('clip'):
        # Drop what falls below the strip, if it is only shadow (a descender's
        # last row when the baseline is low).
        cut = {p: t for p, t in line.items() if p[1] + dy > rows - 1}
        if any(t != SHADOW for t in cut.values()):
            raise ValueError(f'"{text}" has ink or edge below row {rows - 1} (change "baseline")')
        line = {p: t for p, t in line.items() if p not in cut}
    ys = [y + dy for _, y in line]
    if min(ys) < 0 or max(ys) > rows - 1:
        raise ValueError(f'"{text}" has pixels on rows {min(ys)}-{max(ys)}; the strip holds 0-{rows - 1} '
                         f'(change "baseline")')
    tiles = (width + spec.get('x', 0) + 7) // 8
    if spec.get('even') and tiles % 2:
        tiles += 1
    x0 = (tiles * 8 - width) // 2 if spec.get('even') else spec.get('x', 0)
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


def compare(sheet_a, sheet_b, out, scale=4, per_row=12):
    """Each character's glyph in sheet_a over its glyph in sheet_b, with widths."""
    from PIL import ImageFont
    a, b = read_sheet(sheet_a), read_sheet(sheet_b)
    chars = [c for c in a] + [c for c in b if c not in a]
    chars = [c for c in chars if c != ' ']
    try:
        label = ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial Unicode.ttf', 22)
        small = ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial Unicode.ttf', 14)
    except OSError:
        label = small = ImageFont.load_default()
    cell_w, glyph_h, head = (CELL + 4) * scale, (CELL + 1) * scale, 30
    block_h = head + 2 * glyph_h + 16
    rows = (len(chars) + per_row - 1) // per_row
    names = [os.path.splitext(os.path.basename(p))[0] for p in (sheet_a, sheet_b)]
    top = 36
    lines = ['The quick brown fox jumps over the lazy dog.', 'THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG!',
             "Sigurd’s Silver Sword: Hit 85, Wt 7 (1/2)"]
    spec_scale, spec_line = 3, 15 * 3
    spec_h = 2 * (24 + len(lines) * spec_line) + 16
    spec_w = max(set_line(''.join(c if c in g else '?' for c in l), g)[1] for g in (a, b) for l in lines)
    img = Image.new('RGB', (max(per_row * cell_w + 8, spec_w * spec_scale + 32), top + rows * block_h + spec_h),
                    (36, 36, 46))
    d = ImageDraw.Draw(img)
    d.text((8, 6), f'top: {names[0]}    bottom: {names[1]}    (red bar: width; numbers: px)', font=small,
           fill=(230, 230, 230))
    menu = [None, (96, 96, 112), (248, 248, 248), (24, 24, 40)]
    for i, ch in enumerate(chars):
        x0 = 8 + i % per_row * cell_w
        y0 = top + i // per_row * block_h
        d.text((x0 + 4, y0), ch, font=label, fill=(255, 220, 80))
        for k, g in enumerate((a, b)):
            gy = y0 + head + k * glyph_h
            d.rectangle([x0, gy, x0 + cell_w - 8, gy + glyph_h - 2], fill=(24, 32, 88))
            if ch not in g:
                d.text((x0 + 8, gy + 20), 'none', font=small, fill=(255, 120, 120))
                continue
            width, tones = g[ch]
            for (x, y), t in tones.items():
                d.rectangle([x0 + 4 + x * scale, gy + y * scale, x0 + 4 + x * scale + scale - 1,
                             gy + y * scale + scale - 1], fill=menu[t])
            d.rectangle([x0 + 4, gy + 15 * scale + 1, x0 + 4 + width * scale - 1, gy + 15 * scale + 2],
                        fill=(255, 60, 60))
            d.text((x0 + cell_w - 30, gy + 4), str(width), font=small, fill=(255, 255, 255))
        wa = a.get(ch, (None,))[0]
        wb = b.get(ch, (None,))[0]
        if wa is not None and wb is not None and wa != wb:
            d.text((x0 + 30, y0 + 6), f'{wb - wa:+d}', font=small, fill=(120, 230, 120) if wb < wa else (255, 150, 120))
    # The same lines set in each sheet, at gap 0.
    y = top + rows * block_h + 8
    for name, g in zip(names, (a, b)):
        d.text((8, y), name, font=small, fill=(255, 220, 80))
        y += 24
        d.rectangle([8, y, img.width - 8, y + len(lines) * spec_line - 1], fill=(24, 32, 88))
        for k, line in enumerate(lines):
            line = ''.join(c if c in g else '?' for c in line)
            px, _ = set_line(line, g)
            for (x, ly), t in px.items():
                X, Y = 16 + x * spec_scale, y + k * spec_line + (ly - 1) * spec_scale
                if X + spec_scale < img.width - 8:
                    d.rectangle([X, Y, X + spec_scale - 1, Y + spec_scale - 1], fill=menu[t])
        y += len(lines) * spec_line + 8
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
    elif len(a) == 4 and a[0] == 'compare':
        compare(a[1], a[2], a[3])
    elif len(a) == 3 and a[0] == 'reference':
        reference(a[1], a[2])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
