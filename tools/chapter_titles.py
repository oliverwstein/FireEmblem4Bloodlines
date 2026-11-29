#!/usr/bin/env python3
"""Chapter title cards of the localized builds: render them from text, pack them.

usage: tools/chapter_titles.py render LANG [--preview PNG]
       tools/chapter_titles.py pack PNG OUT_DIR
       tools/chapter_titles.py --self-test

The chapter intro screen (engine/worldmap/chapter_intro.asm) shows the
chapter's number and title on BG1 while the BG2 background waves. The jpn
build draws one line of three tile rows from a sheet that holds all twelve
titles (gfx/ui/layouts/ChapterIntroBanners). A localized build draws a card of
two lines, three tile rows each: the label ("Chapter Five") over the title.
Only the current chapter's card is loaded, so each card has its own tiles
(engine/localization/chapter_title_cards.asm).

render draws the cards into locales/LANG/gfx/ui/ChapterTitleCards.png from
locales/LANG/text/ChapterTitles.txt (one "Label | Title" line per card, in
chapter order) and the fonts and sizes in locales/LANG/fonts/chapter_titles.json.
The lettering is in the vanilla banner style: palette 4 of
aChapterIntroAndUIBGPalettes is black (1), a grey ramp (2-10) and white (11),
and each letter is white to grey, lit from the top left, with a black outline.
The PNG is the art: touch it up by hand after rendering if a glyph needs it,
and render again only to start over.

pack is what build.py runs for a language that has the PNG. The PNG is 256
pixels wide and twelve cards of 48 pixels tall, colours 0-15 of palette 4
(0 is transparent). For each card it writes its tiles (blank tiles and
repeats, flipped or not, stored once) as OUT_DIR/ChapterTitleCardNN.4bpp and
its 6x32 tilemap into OUT_DIR/ChapterTitleCards.asm, which build.asm includes
in bank $70. Tile numbers start at CARD_FIRST_TILE (BG1 tiles 512-1023 are
free on this screen); a blank tile is the screen's fill entry $0053, which is
blank in the vanilla sheet that stays loaded below.
"""

import datetime
import json
import os
import sys

from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import gfx  # noqa: E402

CARDS = 12
CARD_W = 256
CARD_ROWS = 6                   # tile rows per card: label (3) then title (3)
BAND = 24                       # pixels per line
CARD_H = CARD_ROWS * 8
CARD_FIRST_TILE = 512           # BG1 tile number of a card's first tile
CARD_PALETTE = 4
FILL_ENTRY = 0x0053             # rlUnitWindowFillBG3Buffer's fill on this screen: blank

# Palette 4 of aChapterIntroAndUIBGPalettes (engine/core/graphics/palettes.asm).
PALETTE = [0x3000, 0x0000, 0x1084, 0x1CE7, 0x35AD, 0x3DEF, 0x4210, 0x4A52,
           0x5294, 0x5EF7, 0x6318, 0x7FFF, 0x5000, 0x5000, 0x5000, 0x5000]
OUTLINE, INK_DARK, INK_WHITE = 1, 2, 11


def rgb(c):
    return tuple((c >> s & 31) * 255 // 31 for s in (0, 5, 10))


def palette_bytes():
    return [v for c in PALETTE for v in rgb(c)] + [0] * (768 - 3 * len(PALETTE))


# --- render -----------------------------------------------------------------

def read_titles(path):
    cards = []
    for n, line in enumerate(open(path, encoding='utf-8'), 1):
        line = line.split('#', 1)[0].strip()
        if not line:
            continue
        if line.count('|') != 1:
            sys.exit(f'{path}:{n}: expected "Label | Title"')
        label, title = (s.strip() for s in line.split('|'))
        cards.append((label, title))
    if len(cards) != CARDS:
        sys.exit(f'{path}: {len(cards)} cards; the game has {CARDS} (Prologue to Final Chapter)')
    return cards


def load_font(fonts_dir, spec, ss):
    f = ImageFont.truetype(os.path.join(fonts_dir, spec['font']), spec['px'] * ss)
    if 'weight' in spec:
        f.set_variation_by_axes([spec['weight']])
    return f


def coverage(text, fnt, ss, tracking=0):
    """Ink coverage (L, 0-255) of text drawn at ss times the size, and the
    baseline's row, both at 1x. The image is cropped to the ink sideways."""
    asc, desc = fnt.getmetrics()
    pad = 4 * ss
    advances = [fnt.getlength(ch) for ch in text]
    width = int(sum(advances) + tracking * ss * len(text)) + 2 * pad
    height = (asc + desc + 2 * pad + ss - 1) // ss * ss
    img = Image.new('L', (width, height), 0)
    draw = ImageDraw.Draw(img)
    if tracking:
        x = pad
        for ch, a in zip(text, advances):
            draw.text((x, pad), ch, font=fnt, fill=255)
            x += a + tracking * ss
    else:
        draw.text((pad, pad), text, font=fnt, fill=255)
    box = img.getbbox()
    if not box:
        return Image.new('L', (0, height // ss)), (pad + asc) / ss
    left = box[0] // ss * ss
    right = (box[2] + ss - 1) // ss * ss
    img = img.crop((left, 0, right, height))
    return img.resize((img.width // ss, img.height // ss), Image.BOX), (pad + asc) / ss


def stylize(cov, threshold):
    """Palette-index image, one pixel bigger on every side: bevelled ink
    (white where lit from the top left, darker toward the bottom right) and a
    black outline around it."""
    w, h = cov.size
    c = cov.load()
    out = Image.new('P', (w + 2, h + 2), 0)
    o = out.load()
    for y in range(h):
        for x in range(w):
            v = c[x, y]
            if v < threshold:
                continue
            up_left = c[x - 1, y - 1] if x and y else 0
            down_right = c[x + 1, y + 1] if x + 1 < w and y + 1 < h else 0
            t = v / 255
            if up_left < threshold:
                pass                    # lit edge: full brightness
            elif down_right < threshold:
                t *= 0.55               # shaded edge
            else:
                t *= 0.85               # inside of a stroke
            o[x + 1, y + 1] = max(INK_DARK, min(INK_WHITE, INK_DARK + round(t * (INK_WHITE - INK_DARK))))
    for y in range(h + 2):
        for x in range(w + 2):
            if o[x, y]:
                continue
            if any(0 <= x + dx < w + 2 and 0 <= y + dy < h + 2 and o[x + dx, y + dy] >= INK_DARK
                   for dy in (-1, 0, 1) for dx in (-1, 0, 1)):
                o[x, y] = OUTLINE
    return out


def render(lang, preview=None):
    base = os.path.join(ROOT, 'locales', lang)
    fonts_dir = os.path.join(base, 'fonts')
    cfg = json.load(open(os.path.join(fonts_dir, 'chapter_titles.json'), encoding='utf-8'))
    cards = read_titles(os.path.join(base, 'text', 'ChapterTitles.txt'))
    ss = cfg.get('supersample', 4)
    threshold = cfg.get('ink_threshold', 70)
    fonts = {k: load_font(fonts_dir, cfg[k], ss) for k in ('label', 'title')}
    sheet = Image.new('P', (CARD_W, CARD_H * CARDS), 0)
    sheet.putpalette(palette_bytes())
    errors = []
    for i, texts in enumerate(cards):
        for line, (kind, text) in enumerate(zip(('label', 'title'), texts)):
            spec = cfg[kind]
            if spec.get('caps'):
                text = text.upper()
            cov, baseline = coverage(text, fonts[kind], ss, spec.get('tracking', 0))
            img = stylize(cov, threshold)
            box = img.getbbox()
            where = f'card {i} {kind} "{text}"'
            if img.width > CARD_W - 2 * cfg.get('margin', 4):
                errors.append(f'{where}: {img.width} px wide; the line holds {CARD_W - 2 * cfg.get("margin", 4)}')
                continue
            x = (CARD_W - img.width) // 2
            y = spec['baseline'] - round(baseline) - 1     # -1: the outline's border
            if box and (y + box[1] < 0 or y + box[3] > BAND):
                errors.append(f'{where}: ink runs from row {y + box[1]} to {y + box[3] - 1}; '
                              f'the line is rows 0-{BAND - 1} (change "baseline" or "px")')
                continue
            sheet.paste(img, (x, i * CARD_H + line * BAND + y),
                        mask=img.point(lambda p: 255 if p else 0, 'L'))
    if errors:
        sys.exit('\n'.join(errors))
    out = os.path.join(base, 'gfx', 'ui', 'ChapterTitleCards.png')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    sheet.save(out)
    print(f'wrote {os.path.relpath(out, ROOT)}')
    if preview:
        write_preview(sheet, preview)
        print(f'wrote {preview}')


def write_preview(sheet, path, scale=3):
    img = sheet.copy()
    pal = palette_bytes()
    pal[0:3] = [24, 20, 48]             # colour 0 is transparent; show it dark
    img.putpalette(pal)
    img.convert('RGB').resize((img.width * scale, img.height * scale), Image.NEAREST).save(path)


# --- pack -------------------------------------------------------------------

def tile_at(px, x0, y0):
    return tuple(px[x0 + x, y0 + y] for y in range(8) for x in range(8))


def flipped(t, h, v):
    return tuple(t[(7 - y if v else y) * 8 + (7 - x if h else x)] for y in range(8) for x in range(8))


def pack_card(px, top):
    """(tiles, tilemap) of the card whose top pixel row is top: tiles as 64
    palette indices each, tilemap as CARD_ROWS*32 BG entries."""
    tiles, index, tilemap = [], {}, []
    for ty in range(CARD_ROWS):
        for tx in range(CARD_W // 8):
            t = tile_at(px, tx * 8, top + ty * 8)
            if not any(t):
                tilemap.append(FILL_ENTRY)
                continue
            for h, v in ((0, 0), (1, 0), (0, 1), (1, 1)):
                n = index.get(flipped(t, h, v))
                if n is not None:
                    break
            else:
                n, h, v = len(tiles), 0, 0
                index[t] = n
                tiles.append(t)
            tilemap.append((CARD_FIRST_TILE + n) | CARD_PALETTE << 10 | h << 14 | v << 15)
    return tiles, tilemap


def tiles_4bpp(tiles):
    out = bytearray()
    for t in tiles:
        planes = bytearray(32)
        for y in range(8):
            for x in range(8):
                c = t[y * 8 + x]
                for k in range(4):
                    planes[16 * (k // 2) + 2 * y + k % 2] |= (c >> k & 1) << (7 - x)
        out += planes
    return bytes(out)


def read_sheet(path):
    img = Image.open(path)
    if img.mode != 'P':
        sys.exit(f'{path}: not an indexed PNG (mode {img.mode})')
    if img.size != (CARD_W, CARD_H * CARDS):
        sys.exit(f'{path}: {img.width}x{img.height}; the cards are {CARD_W}x{CARD_H * CARDS}')
    px = img.load()
    for y in range(img.height):
        for x in range(img.width):
            if px[x, y] > 15:
                sys.exit(f'{path}: pixel ({x}, {y}) is colour {px[x, y]}; palette 4 has 0-15')
    return img


def pack(png, out_dir, src_rel=None):
    img = read_sheet(png)
    px = img.load()
    os.makedirs(out_dir, exist_ok=True)
    src_rel = src_rel or os.path.relpath(png, ROOT)
    lines = [f'; Made by tools/chapter_titles.py from {src_rel} on {datetime.date.today()}; do not edit.',
             '; The localized chapter title cards: for each chapter, its tiles (BG1',
             f'; tiles {CARD_FIRST_TILE} on, palette {CARD_PALETTE}) and its {CARD_ROWS}x32 BG1 tilemap.',
             '; Read by rlLoadChapterTitleCard (engine/localization/chapter_title_cards.asm).',
             '; build.asm includes this in bank $70; each DMA source stays in the bank.',
             '; The tile files sit beside this file (.binary paths are relative to it).',
             '',
             '      aChapterTitleCardTiles ; source of each card\'s tiles',
             '        .word ' + ', '.join(f'<>gChapterTitleCard{i:02}Tiles' for i in range(CARDS)),
             '',
             '      aChapterTitleCardTileSizes ; bytes',
             '        .word ' + ', '.join(f'size(gChapterTitleCard{i:02}Tiles)' for i in range(CARDS)),
             '',
             '      aChapterTitleCardTilemaps',
             '        .word ' + ', '.join(f'<>acChapterTitleCard{i:02}Tilemap' for i in range(CARDS)),
             '']
    total = 0
    for i in range(CARDS):
        tiles, tilemap = pack_card(px, i * CARD_H)
        if CARD_FIRST_TILE + len(tiles) > 1024:
            sys.exit(f'{png}: card {i} needs {len(tiles)} tiles; BG1 has {1024 - CARD_FIRST_TILE} free')
        name = f'ChapterTitleCard{i:02}.4bpp'
        with open(os.path.join(out_dir, name), 'wb') as f:
            f.write(tiles_4bpp(tiles))
        total += len(tiles)
        lines += [f'      gChapterTitleCard{i:02}Tiles .binary "{name}" ; {len(tiles)} tiles',
                  '', f'      acChapterTitleCard{i:02}Tilemap']
        for r in range(CARD_ROWS):
            lines.append('        .word ' + ', '.join(f'${e:04X}' for e in tilemap[r * 32:r * 32 + 32]))
        lines.append('')
    with open(os.path.join(out_dir, 'ChapterTitleCards.asm'), 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines))
    return total


# --- self-test --------------------------------------------------------------

def unpack_card(tiles, tilemap):
    img = Image.new('P', (CARD_W, CARD_H), 0)
    px = img.load()
    for k, e in enumerate(tilemap):
        if e == FILL_ENTRY:
            continue
        t = flipped(tiles[(e & 0x3FF) - CARD_FIRST_TILE], e >> 14 & 1, e >> 15 & 1)
        tx, ty = k % 32, k // 32
        for y in range(8):
            for x in range(8):
                px[tx * 8 + x, ty * 8 + y] = t[y * 8 + x]
    return img


def self_test():
    import random
    rng = random.Random(4)
    img = Image.new('P', (CARD_W, CARD_H * CARDS), 0)
    px = img.load()
    base = [tuple(rng.randrange(16) for _ in range(64)) for _ in range(5)]
    for i in range(CARDS):
        for ty in range(CARD_ROWS):
            for tx in range(0, 32, 3):
                t = flipped(base[(i + tx + ty) % 5], (tx >> 1) & 1, ty & 1)
                for y in range(8):
                    for x in range(8):
                        px[tx * 8 + x, i * CARD_H + ty * 8 + y] = t[y * 8 + x]
    for i in range(CARDS):
        tiles, tilemap = pack_card(px, i * CARD_H)
        assert len(tiles) <= 5, len(tiles)
        back = unpack_card(tiles, tilemap).load()
        for y in range(CARD_H):
            for x in range(CARD_W):
                assert back[x, y] == px[x, i * CARD_H + y], (i, x, y)
        data = tiles_4bpp(tiles)
        assert len(data) == 32 * len(tiles)
    # the 4bpp encoding agrees with tools/gfx.py
    one = Image.new('P', (8, 8))
    one.putpalette(palette_bytes())     # without one, saving merges the colours
    one.putdata(list(base[0]))
    import tempfile
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, 't.4bpp.png')
        one.save(p)
        assert gfx.png_to_bpp(p, 4) == tiles_4bpp([base[0]])
    print('chapter_titles.py self-test passed')


def main():
    args = sys.argv[1:]
    if args == ['--self-test']:
        self_test()
    elif len(args) in (2, 4) and args[0] == 'render' and (len(args) == 2 or args[2] == '--preview'):
        render(args[1], args[3] if len(args) == 4 else None)
    elif len(args) == 3 and args[0] == 'pack':
        n = pack(args[1], args[2])
        print(f'{args[1]}: {n} tiles in {CARDS} cards')
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
