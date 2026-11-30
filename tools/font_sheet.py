#!/usr/bin/env python3
"""Rasterise a TTF into an editable pixel sheet, or preview sheets as menu text.

usage: tools/font_sheet.py make TTF OUT.png (--cap N | --px N) [--weight W]
                                [--threshold T] [--baseline B] [--supersample S]
       tools/font_sheet.py preview OUT.png SHEET[:BASELINE] ... [--text LINE ...]

make draws the printable ASCII characters ($20-$7E) of TTF into a sheet in
tools/label_font.py's format (16 cells of 16x16 across, 6 down; rows 0-14 the
glyph, colour 1 ink; row 15 the advance as a red bar), the format of
locales/<lang>/fonts/ark-pixel/narrow-names.png. The sheet is a starting point
for hand editing, as narrow-names.png was: a TTF reduced to a few pixels
always needs touching up.

  --cap N        size the font so its capitals (H) are N pixels tall; the
                 menu font's (Ark Pixel 12 px) are 9
  --px N         or give the size directly (a pixel font at its native size)
  --weight W     a variable font's wght axis (Cinzel 400-900, EB Garamond
                 400-800)
  --threshold T  coverage (0-255) at which a pixel is ink, after drawing at
                 --supersample times the size and averaging (default 110)
  --baseline B   the row of the H's bottom in a cell, the sheet's baseline
                 row (default: the H's top on row 1, as in narrow-names.png,
                 whose baseline is row 9); printed when done

A glyph's cell is its ink, cropped left and right; the red bar is that width
(as in the other sheets, letters are set this wide plus a gap, one pixel in
the menu font), the space's bar its advance.

preview draws each SHEET's specimen lines (or --text lines) in the menu's
three-tone colours (ink light, edge grey above and left, shadow dark below and
right) on parchment, 3x, one block per sheet, for comparing faces. BASELINE
(default 9) is the sheet's baseline row; lines are aligned on it.
"""
import argparse
import os
import sys

from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import label_font  # noqa: E402

FIRST, LAST = 0x20, 0x7E
SPECIMEN = ['Steel Sword  Iron Lance  Sigurd  Naoise',
            'Battle Anim  Terrain Win  Text Speed  Stereo',
            'Unit  Item  Data  Skill  Config  Save  End Turn',
            'Knight Lord  Holy Blood  Pursuit  Healthy  1~2',
            'Blocks enemy attack damage.']
PAPER = (176, 168, 150)
COLOURS = {1: (88, 96, 96), 2: (248, 248, 248), 3: (32, 32, 40)}


def load_font(path, px, weight):
    f = ImageFont.truetype(path, px)
    if weight is not None:
        try:
            f.set_variation_by_axes([weight])
        except Exception as e:
            sys.exit(f'{path}: no wght axis to set ({e})')
    return f


def coverage(font, ch, ss):
    """The glyph drawn at ss times the size and averaged down: (image, origin
    x, baseline y), both in output pixels."""
    asc, desc = font.getmetrics()
    pad = 4 * ss
    w = int(font.getlength(ch)) + 2 * pad + 8 * ss
    big = Image.new('L', (w + (-w) % ss, asc + desc + 2 * pad + (-(asc + desc + 2 * pad)) % ss), 0)
    ImageDraw.Draw(big).text((pad, pad), ch, font=font, fill=255)
    small = big.resize((big.width // ss, big.height // ss), Image.BOX)
    return small, pad // ss, (pad + asc) / ss


def cap_height(path, px, weight, ss, threshold):
    font = load_font(path, px * ss, weight)
    img, _, _ = coverage(font, 'H', ss)
    ys = [y for y in range(img.height) for x in range(img.width) if img.getpixel((x, y)) >= threshold]
    return max(ys) - min(ys) + 1 if ys else 0


def make(args):
    ss = args.supersample
    if args.px:
        px = args.px
    else:
        px = next((p for p in (q / 4 for q in range(16, 160))
                   if cap_height(args.ttf, p, args.weight, ss, args.threshold) >= args.cap), None)
        if px is None:
            sys.exit(f'{args.ttf}: no size gives {args.cap} px capitals')
    font = load_font(args.ttf, round(px * ss), args.weight)
    # Every glyph is drawn from the same origin, so one offset places them all:
    # the H's top on row 1, or its bottom on --baseline.
    img, _, _ = coverage(font, 'H', ss)
    hs = [y for y in range(img.height) for x in range(img.width) if img.getpixel((x, y)) >= args.threshold]
    offset = 1 - min(hs) if args.baseline is None else args.baseline - max(hs)
    baseline = max(hs) + offset
    glyphs, clipped = {}, []
    for code in range(FIRST, LAST + 1):
        ch = chr(code)
        img, ox, _ = coverage(font, ch, ss)
        ink = {(x, y) for y in range(img.height) for x in range(img.width)
               if img.getpixel((x, y)) >= args.threshold}
        if not ink:
            w = max(1, round(font.getlength(ch) / ss))
            glyphs[ch] = ['.' * w] * 15
            continue
        x0 = min(x for x, _ in ink)
        w = max(x for x, _ in ink) - x0 + 1
        rows = [['.'] * w for _ in range(15)]
        for x, y in ink:
            r = y + offset
            if 0 <= r < 15 and x - x0 < 16:
                rows[r][x - x0] = '#'
            else:
                clipped.append(ch)
        glyphs[ch] = [''.join(r) for r in rows] if w <= 16 else [''.join(r[:16]) for r in rows]
    label_font.write_sheet(glyphs, args.out)
    print(f'{os.path.relpath(args.out, ROOT)}: {os.path.basename(args.ttf)} at {px:g} px'
          + (f', weight {args.weight}' if args.weight is not None else '')
          + f', capitals {cap_height(args.ttf, px, args.weight, ss, args.threshold)} px, baseline row {baseline}'
          + (f'; clipped: {"".join(sorted(set(clipped)))}' if clipped else ''))


def draw_line(glyphs, text, baseline, gap=1):
    """Three-tone pixels of a line: {(x, y): colour}, the baseline (the H's
    bottom row) on row 11."""
    ink, x = set(), 1
    for ch in text:
        rows = glyphs.get(ch) or glyphs['?']
        for y, r in enumerate(rows):
            for cx, c in enumerate(r):
                if c == '#':
                    ink.add((x + cx, y - baseline + 11))
        x += len(rows[0]) + gap
    px = {p: 2 for p in ink}
    for ix, iy in ink:
        for d in ((1, 0), (0, 1), (1, 1)):
            q = (ix + d[0], iy + d[1])
            if q not in ink:
                px[q] = 3
    for ix, iy in ink:
        for d in ((-1, 0), (0, -1)):
            q = (ix + d[0], iy + d[1])
            if q not in ink:
                px.setdefault(q, 1)
    return px, x


def preview(args):
    blocks = []
    for spec in args.sheets:
        path, _, b = spec.partition(':')
        glyphs = label_font.read_sheet(path)
        lines = [draw_line(glyphs, t, int(b or 9)) for t in (args.text or SPECIMEN)]
        rel = os.path.relpath(path, ROOT)
        blocks.append((rel if not rel.startswith('..') else os.path.basename(path), lines))
    width = max(w for _, ls in blocks for _, w in ls) + 4
    height = sum(12 + 18 * len(ls) + 6 for _, ls in blocks)
    img = Image.new('RGB', (width, height), (24, 24, 32))
    d = ImageDraw.Draw(img)
    y = 2
    for name, lines in blocks:
        d.text((2, y), name, fill=(220, 220, 220))
        y += 12
        for px, w in lines:
            d.rectangle((0, y, width - 1, y + 17), fill=PAPER)
            for (x, yy), c in px.items():
                if 0 <= yy < 18:
                    img.putpixel((x + 1, y + yy), COLOURS[c])
            y += 18
        y += 6
    img.resize((img.width * 3, img.height * 3), Image.NEAREST).save(args.out)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = ap.add_subparsers(dest='cmd', required=True)
    m = sub.add_parser('make')
    m.add_argument('ttf')
    m.add_argument('out')
    g = m.add_mutually_exclusive_group(required=True)
    g.add_argument('--cap', type=int)
    g.add_argument('--px', type=float)
    m.add_argument('--weight', type=float)
    m.add_argument('--threshold', type=int, default=110)
    m.add_argument('--baseline', type=int)
    m.add_argument('--supersample', type=int, default=8)
    p = sub.add_parser('preview')
    p.add_argument('out')
    p.add_argument('sheets', nargs='+')
    p.add_argument('--text', action='append')
    args = ap.parse_args()
    make(args) if args.cmd == 'make' else preview(args)


if __name__ == '__main__':
    main()
