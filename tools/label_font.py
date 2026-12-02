#!/usr/bin/env python3
"""The label font's condensed face as an editable pixel sheet.

usage: tools/label_font.py preview LANG OUT.png [TEXT ...]
       tools/label_font.py reference LANG OUT.png
       tools/label_font.py --self-test

The label font (locales/LANG/fonts/label_font.json; tools/menu_vwf.py
LabelFont) has two faces: a TTF for titles and a condensed face for every
other label, kept as an indexed PNG (its "condensed" entry) that is the
font's source: edit it in any pixel editor.

The sheet is 16 cells across and 6 down, 16x16 pixels each, for the
characters from space ($20) to ~ ($7E) in order, left to right, top to
bottom (the last cell, $7F, is unused). In a cell:
  - rows 0-14 are the glyph: colour 1 (black) is ink, colour 0 (white) is
    background. Row 1 is the top of the capitals; descenders reach row 14.
    Labels get their outline and shadow from the ink, so draw only the ink.
    A colour PNG works too: black is ink, red the width bar, any other
    colour or transparency background.
  - row 15 is the advance: colour 2 (red) from x = 0 for as many pixels as
    the glyph is wide. Letters are set this wide plus the font's `gap`.
    The space's width is its red bar.
Any other colour (3, light grey) is a guide and is ignored.

preview draws TEXT lines (or a specimen) with the outline and shadow, in
the colours of the column headings and of the titles, scaled 3x: check
edits with it. reference writes the sheet scaled 4x with each cell's
character beside it, for finding a glyph.
"""

import json
import os
import sys

from PIL import Image, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CELL, COLS, FIRST, LAST = 16, 16, 0x20, 0x7E
ROWS = (LAST - FIRST + 1 + COLS - 1) // COLS
INK, WIDTH = 1, 2
PALETTE = [(255, 255, 255), (0, 0, 0), (255, 0, 0), (200, 200, 200)]


def read_sheet(path):
    """{char: [row strings of . and #]} (rows 0-14, as wide as the red bar)."""
    img = Image.open(path)
    if img.size != (COLS * CELL, ROWS * CELL):
        sys.exit(f'{path}: {img.width}x{img.height}; the sheet is {COLS * CELL}x{ROWS * CELL}')
    if img.mode != 'P':
        # A colour sheet (as most editors save it): black is ink, red the width
        # bar, anything else (white, grey, transparent) background.
        rgba = img.convert('RGBA')
        src = rgba.load()
        img = Image.new('P', rgba.size, 0)
        px = img.load()
        for y in range(rgba.height):
            for x in range(rgba.width):
                r, g, b, a = src[x, y]
                if a >= 128 and r < 64 and g < 64 and b < 64:
                    px[x, y] = INK
                elif a >= 128 and r >= 192 and g < 64 and b < 64:
                    px[x, y] = WIDTH
    px = img.load()
    glyphs = {}
    for code in range(FIRST, LAST + 1):
        k = code - FIRST
        x0, y0 = k % COLS * CELL, k // COLS * CELL
        width = 0
        while width < CELL and px[x0 + width, y0 + CELL - 1] == WIDTH:
            width += 1
        rows = [''.join('#' if px[x0 + x, y0 + y] == INK else '.' for x in range(width))
                for y in range(CELL - 1)]
        for y in range(CELL - 1):
            for x in range(width, CELL):
                if px[x0 + x, y0 + y] == INK:
                    sys.exit(f'{path}: {chr(code)!r} has ink at x={x}, past its red width bar ({width})')
        glyphs[chr(code)] = rows
    return glyphs


def write_sheet(glyphs, path):
    img = Image.new('P', (COLS * CELL, ROWS * CELL), 0)
    img.putpalette([v for c in PALETTE for v in c] + [0] * (768 - 3 * len(PALETTE)))
    px = img.load()
    for code in range(FIRST, LAST + 1):
        rows = glyphs.get(chr(code))
        if rows is None:
            continue
        k = code - FIRST
        x0, y0 = k % COLS * CELL, k // COLS * CELL
        for y, r in enumerate(rows[:CELL - 1]):
            for x, c in enumerate(r):
                if c == '#':
                    px[x0 + x, y0 + y] = INK
        for x in range(len(rows[0]) if rows else 0):
            px[x0 + x, y0 + CELL - 1] = WIDTH
    img.save(path)


def label_font(lang):
    sys.path.insert(0, os.path.join(ROOT, 'tools'))
    import menu_vwf
    loc = os.path.join(ROOT, 'locales', lang)
    cfg = json.load(open(os.path.join(loc, 'fonts', 'label_font.json'), encoding='utf-8'))
    # The Alagard faces: label art (label_art.py, genealogy_title.py) is drawn in
    # them; the menu text's `tone` sheet is menu_vwf's alone.
    cfg.pop('tone', None)
    return menu_vwf.LabelFont(loc, cfg)


HEADINGS = [(176, 168, 150), (120, 112, 104), (48, 32, 0), (144, 144, 128)]   # palette 7
TITLES = [(176, 168, 150), (112, 120, 128), (16, 40, 8), (160, 192, 224)]     # palette 4
SPECIMEN = ['ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz', '0123456789 .,:;!?\'"-/()+%&*',
            'Name Class Lv Exp HP Equip Atk Hit Avo Str Mag Skl Spd Lck Def Res',
            'Move Gold Arena Talk Attack Range Avoid Might Wt. Leader Army Lover Status',
            'Sword Lance Axe Bow Staff Fire Thunder Wind Light Dark Item Owner Type Unit',
            'The quick brown fox jumps over the lazy dog', 'SPHINX OF BLACK QUARTZ, JUDGE MY VOW']


def strip_image(font, text, colours):
    width, px = font.render(text)
    img = Image.new('RGB', (width * 8, 16), colours[0])
    for (x, y), c in px.items():
        if x < width * 8:
            img.putpixel((x, y), colours[c])
    return img


def preview(lang, out, lines):
    font = label_font(lang)
    rows = []
    for line in lines or SPECIMEN:
        try:
            rows.append((strip_image(font, line, HEADINGS), strip_image(font, line, TITLES)))
        except ValueError as e:
            print(f'{line!r}: {e}', file=sys.stderr)
    width = max(a.width for a, _ in rows) + 4
    sheet = Image.new('RGB', (width, len(rows) * 36), (50, 50, 60))
    for i, (a, b) in enumerate(rows):
        sheet.paste(a, (2, i * 36 + 1))
        sheet.paste(b, (2, i * 36 + 18))
    sheet.resize((sheet.width * 3, sheet.height * 3), Image.NEAREST).save(out)


def reference(lang, out):
    font = label_font(lang)
    src = Image.open(font.sheet_path).convert('RGB')
    scale, pad = 4, 14
    img = Image.new('RGB', (COLS * (CELL * scale + pad), ROWS * CELL * scale), (50, 50, 60))
    d = ImageDraw.Draw(img)
    for code in range(FIRST, LAST + 1):
        k = code - FIRST
        cx, cy = k % COLS, k // COLS
        cell = src.crop((cx * CELL, cy * CELL, cx * CELL + CELL, cy * CELL + CELL))
        x = cx * (CELL * scale + pad)
        img.paste(cell.resize((CELL * scale, CELL * scale), Image.NEAREST), (x + pad, cy * CELL * scale))
        d.text((x + 2, cy * CELL * scale + 2), 'sp' if code == 0x20 else chr(code), fill=(255, 255, 0))
    img.save(out)


def self_test():
    import tempfile
    glyphs = {'A': ['.##.', '#..#'] + ['....'] * 13, ' ': ['...'] * 15, 'B': ['#'] + ['.'] * 14}
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, 's.png')
        write_sheet(glyphs, p)
        back = read_sheet(p)
        for c, rows in glyphs.items():
            assert back[c] == rows, (c, back[c])
    print('label_font.py self-test passed')


def main():
    a = sys.argv[1:]
    if a == ['--self-test']:
        self_test()
    elif len(a) >= 3 and a[0] == 'preview':
        preview(a[1], a[2], a[3:])
    elif len(a) == 3 and a[0] == 'reference':
        reference(a[1], a[2])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
