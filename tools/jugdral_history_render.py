#!/usr/bin/env python3
"""Draw the Jugdral history of a localized build as pre-rendered rows.

usage: tools/jugdral_history_render.py SRC CONFIG OUT_DIR [--preview PNG] [--list]

The chronology that scrolls after New Game (engine/save/jugdral_history.asm)
draws one 16 px row of the scroll every 16 pixels it scrolls. The Japanese
game types each row's text with the dialogue engine into 160 px of tiles
beside a year drawn in menu-font digits. A localized build instead draws
every row here, in a TrueType face (CONFIG: locales/LANG/fonts/
jugdral_history.json), and the engine copies each row's finished tiles into
VRAM (engine/localization/jugdral_history.asm).

SRC (locales/LANG/text/JugdralHistory.md, or legacy JugdralHistory.txt) is the text.
In Markdown, each #### `Year` heading starts an entry (#### `Heading` for the
title), each non-blank line beneath it starts a new row on screen, and HTML
comments (including <!-- lit: ... -->) are ignored. In the legacy .txt format:

    Heading |History of Jugdral|
    1       |The Kingdom of Grann is founded west of the Yun River.|
    440     |The dark god descends upon Archbishop Galle.|
            |The Loptr cult stirs.|

A line with a year starts an entry; a line with nothing before the bar adds
to the entry above it. Each line's text is wrapped to the margins (CONFIG
left and right) and starts a row of its own, so a line break in SRC is a line
break on screen. Lines starting with ';' and blank lines are ignored. The
scroll is laid out as:

  - the heading, centred;
  - per entry: a blank row, the year with a rule to the right margin, then
    the entry's rows;
  - blank rows until the parchment's four-row pattern ends, then its six
    closing rows (the scroll's bottom edge), blank.

OUT_DIR gets three files, at their paths in the source tree:

  text/JugdralHistoryEntries.asm  the language's aJugdralHistoryEntries:
      per row, the parchment row pattern (aJugdralHistoryBG2Rows), 0 (the
      year: the row draws its own), and the row's number (0 for a blank row).
  text/JugdralHistoryRows.asm     bank $74: aJugdralHistoryRowPointers (a
      long pointer per row) and the rows, each a byte with its first tile
      column, a byte with its column count, then per column the 16 bytes of
      its top tile and the 16 of its bottom one; aJugdralHistoryInkColors
      (BG palette 0: the text), aJugdralHistoryCloudColors (BG palette 4:
      the clouds on BG1, which colour math subtracts from the text) and
      aJugdralHistoryParchmentColors (BG palette 6: the parchment, BG2).
  text/JugdralHistory.dialogue.txt a stub: a localized build has no history
      dialogue (JugdralHistoryTextSection, bank $8D, stays empty).

Tile columns are BG3 columns: screen x + CONFIG hofs. A row may use columns
FIRST to FIRST + COLUMNS - 1, from the margins; the engine gives each of the
16 rows that can be on screen at once 2 * COLUMNS tiles. The build fails if
a line is wider than the margins after wrapping (one word that long), if ink
falls outside those columns, or if the rows outgrow bank $74.

--preview writes all rows as one image over the parchment's middle colour,
scaled 2x. --list prints each row with its width.
"""

import argparse
import datetime
import json
import os
import re
import sys

from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tone_font  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WIDTH, HEIGHT = 256, 16
RING = 16                   # rows the engine keeps tiles for (one 16-row VRAM ring)
PATTERNS, CLOSING = 4, range(4, 10)   # aJugdralHistoryBG2Rows: repeating band, closing rows
BANK_END = 0x750000
LINE = re.compile(r'^(\S*)[ \t]*\|(.*)\|[ \t]*$')


def read_source(path):
    """[(line number, kind, year, text)] with kind 'heading', 'entry' or 'more'."""
    if path.endswith('.md'):
        raw = open(path, encoding='utf-8').read()
        cleaned = re.sub(r'<!--.*?-->', lambda m: '\n' * m.group(0).count('\n'), raw, flags=re.S)
        out = []
        section = None
        seen = False
        for n, line in enumerate(cleaned.splitlines(), 1):
            stripped = line.strip()
            if not stripped:
                continue
            m = re.match(r'^####\s+`?([^`]+?)`?\s*$', stripped)
            if m:
                section = m.group(1).strip()
                seen = False
                continue
            if re.match(r'^#{1,3}\s', stripped):
                continue
            if section is None:
                sys.exit(f'{path}:{n}: text before any #### heading')
            if section == 'Heading':
                out.append((n, 'heading', '', stripped))
            elif not seen:
                out.append((n, 'entry', section, stripped))
                seen = True
            else:
                out.append((n, 'more', '', stripped))
        return out
    out = []
    for n, line in enumerate(open(path, encoding='utf-8'), 1):
        line = line.rstrip('\n')
        if not line.strip() or line.startswith(';'):
            continue
        m = LINE.match(line)
        if not m:
            sys.exit(f'{path}:{n}: expected "YEAR |text|", "|text|" or "Heading |text|"')
        head, text = m.groups()
        if head == 'Heading':
            out.append((n, 'heading', '', text))
        elif head:
            out.append((n, 'entry', head, text))
        elif not out or out[-1][1] == 'heading':
            sys.exit(f'{path}:{n}: a continuation line needs an entry above it')
        else:
            out.append((n, 'more', '', text))
    return out


class Renderer:
    def __init__(self, cfg, cfg_dir):
        self.cfg = cfg
        self.ss = cfg['supersample']
        self.specs = {k: cfg[k] for k in ('text', 'year', 'heading')}
        self.fonts = {}
        for k, spec in self.specs.items():
            if 'sheet' in spec:
                self.fonts[k] = tone_font.read_sheet(os.path.join(cfg_dir, spec['sheet']))
            else:
                self.fonts[k] = self._font(os.path.join(cfg_dir, spec.get('font', cfg.get('font'))), spec)
        self.left, self.right, self.hofs = cfg['left'], cfg['right'], cfg['hofs']
        self.first = (self.left + self.hofs) // 8
        self.columns = (self.right + self.hofs - 1) // 8 - self.first + 1
        levels = sorted(cfg['levels'], reverse=True)
        self.lut = [next((i for t, i in levels if c >= t), 0) for c in range(256)]
        self.shadow = cfg.get('shadow')
        self.offsets = [tuple(o) for o in cfg.get('shadow_offsets', [[1, 0], [0, 1]])]

    def _font(self, path, spec):
        f = ImageFont.truetype(path, spec['px'] * self.ss)
        if 'weight' in spec:
            f.set_variation_by_axes([spec['weight']])
        return f

    def is_sheet(self, kind):
        return 'sheet' in self.specs[kind]

    def width(self, text, kind='text'):
        if self.is_sheet(kind):
            return tone_font.set_line(text, self.fonts[kind], self.specs[kind].get('gap', 0))[1]
        return self.fonts[kind].getlength(text) / self.ss

    def wrap(self, text, where):
        """text as lines no wider than the margins: as few lines as fit, with
        the breaks that make them most even (least squared slack), so a short
        last word isn't left alone on a row."""
        room = self.right - self.left
        words = text.split()
        for w in words:
            if self.width(w) > room:
                sys.exit(f'{where}: "{w}" is {self.width(w):.0f} px; a line has {room}')
        n = len(words)
        width = {(i, j): self.width(' '.join(words[i:j])) for i in range(n) for j in range(i + 1, n + 1)}
        # best[j] = (lines, cost, break) for words[:j]
        best = [(0, 0.0, 0)] + [None] * n
        for j in range(1, n + 1):
            for i in range(j):
                w = width[i, j]
                if w > room or best[i] is None:
                    continue
                lines, cost = best[i][0] + 1, best[i][1] + (room - w) ** 2
                if best[j] is None or (lines, cost) < best[j][:2]:
                    best[j] = (lines, cost, i)
        out, j = [], n
        while j:
            i = best[j][2]
            out.append(' '.join(words[i:j]))
            j = i
        return out[::-1]

    def draw(self, items):
        """A row of colour indices: items are (text, kind, screen x). A TrueType
        face is drawn supersampled, its coverage mapped by levels and shaded; a
        tone sheet's glyphs are copied with their own edge, ink and shadow
        (tools/tone_font.py), the sheet's baseline row on the spec's."""
        ss = self.ss
        big = Image.new('L', (WIDTH * ss, HEIGHT * ss), 0)
        d = ImageDraw.Draw(big)
        sheets = []
        for text, kind, x in items:
            if self.is_sheet(kind):
                sheets.append((text, kind, x))
                continue
            fnt = self.fonts[kind]
            asc, _ = fnt.getmetrics()
            d.text(((x + self.hofs) * ss, self.cfg['baseline'] * ss - asc), text, font=fnt, fill=255)
        img = self.shade(big.resize((WIDTH, HEIGHT), Image.BOX).point(self.lut))
        px = img.load()
        for text, kind, x in sheets:
            spec = self.specs[kind]
            line, _ = tone_font.set_line(text, self.fonts[kind], spec.get('gap', 0))
            dy = spec['baseline'] - spec['sheet_baseline']
            colour = {tone_font.EDGE: spec.get('edge', 1), tone_font.INK: spec.get('ink', 2),
                      tone_font.SHADOW: spec.get('shadow', 3)}
            for (gx, gy), t in line.items():
                X, Y = round(x) + self.hofs + gx, gy + dy
                if not (0 <= X < WIDTH and 0 <= Y < HEIGHT):
                    sys.exit(f'"{text}": a pixel at row {Y}; a row holds 0-{HEIGHT - 1} (change "baseline")')
                px[X, Y] = colour[t]
        return img

    def shade(self, img):
        """With a shadow colour: that colour at each of shadow_offsets
        (default right and below, as the vanilla dialogue font has it) from
        each pixel of the strongest ink (colour 2), where nothing else is
        drawn."""
        if self.shadow is None:
            return img
        px = img.load()
        body = {(x, y) for y in range(HEIGHT) for x in range(WIDTH) if px[x, y] == 2}
        for x, y in body:
            for dx, dy in self.offsets:
                sx, sy = x + dx, y + dy
                if 0 <= sx < WIDTH and 0 <= sy < HEIGHT and px[sx, sy] == 0:
                    px[sx, sy] = self.shadow
        return img

    def text_row(self, text):
        return self.draw([(text, 'text', self.left)])

    def heading_row(self, text, where):
        w = self.width(text, 'heading')
        if w > self.right - self.left:
            sys.exit(f'{where}: the heading is {w:.0f} px; it has {self.right - self.left}')
        return self.draw([(text, 'heading', round((WIDTH - w) / 2))])

    def year_row(self, year):
        img = self.draw([(year, 'year', self.left)])
        rule = self.cfg['rule']
        x0 = round(self.left + self.width(year, 'year') + rule['gap']) + self.hofs
        x1 = self.right + self.hofs - 1
        px = img.load()
        for x in range(x0, x1 + 1):
            px[x, rule['y']] = 2
            if self.shadow is not None:
                px[x, rule['y'] + 1] = self.shadow
        if self.shadow is not None and x1 + 1 < WIDTH:
            px[x1 + 1, rule['y']] = self.shadow
        return img


def layout(entries, r, where):
    """[(kind, label, image or None)] for each row of the scroll."""
    rows = []
    for n, kind, year, text in entries:
        at = f'{where}:{n}'
        if kind == 'heading':
            rows.append(('heading', text, r.heading_row(text, at)))
            continue
        if kind == 'entry':
            rows.append(('blank', '', None))
            rows.append(('year', year, r.year_row(year)))
        for line in r.wrap(text, at):
            rows.append(('text', line, r.text_row(line)))
    while len(rows) % PATTERNS:
        rows.append(('blank', '', None))
    return rows


def ink_columns(img, r, label):
    """(first column, count) of the row's ink, checked against the margins."""
    box = img.getbbox()
    if not box:
        return None
    lo, hi = box[0] // 8, (box[2] - 1) // 8
    if lo < r.first or hi >= r.first + r.columns:
        sys.exit(f'"{label}": ink in tile columns {lo}-{hi}; a row has {r.first}-{r.first + r.columns - 1}')
    return lo, hi - lo + 1


def column_bytes(img, col):
    """The column's top and bottom 2bpp tiles, 32 bytes."""
    px = img.load()
    out = bytearray()
    for half in (0, 1):
        for y in range(8):
            lo = hi = 0
            for x in range(8):
                v = px[col * 8 + x, half * 8 + y]
                lo |= (v & 1) << (7 - x)
                hi |= ((v >> 1) & 1) << (7 - x)
            out += bytes((lo, hi))
    return bytes(out)


def bgr555(rgb):
    r, g, b = rgb
    return r | g << 5 | b << 10


def words(values):
    return ', '.join(f'${bgr555(v):04X}' for v in values)


def write_outputs(rows, r, cfg, out_dir, header):
    entries, pointers, records = [], [], []
    number = 0
    for i, (kind, label, img) in enumerate(rows):
        span = ink_columns(img, r, label) if img is not None else None
        if span is None:
            entries.append((i % PATTERNS, 0, label))
            continue
        number += 1
        first, count = span
        data = b''.join(column_bytes(img, c) for c in range(first, first + count))
        pointers.append(f'aJugdralHistoryRow{number:03}')
        records.append((number, kind, label, first, count, data))
        entries.append((i % PATTERNS, number, label))
    for p in CLOSING:
        entries.append((p, 0, ''))

    path = os.path.join(out_dir, 'text', 'JugdralHistoryEntries.asm')
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w', encoding='utf-8') as f:
        f.write(header)
        f.write('; aJugdralHistoryEntries for a localized build: parchment row pattern, 0,\n'
                '; row number (aJugdralHistoryRowPointers; 0 = blank).\n')
        for pattern, num, label in entries:
            f.write(f'        .word ${pattern:04X}, $0000, ${num:04X}' + (f' ; {label}' if label else '') + '\n')
        f.write('        .word $FFFF, $FFFF, $FFFF\n')

    path = os.path.join(out_dir, 'text', 'JugdralHistoryRows.asm')
    with open(path, 'w', encoding='utf-8') as f:
        f.write(header)
        f.write('; The localized Jugdral history\'s rows, drawn by tools/jugdral_history_render.py\n'
                '; (engine/localization/jugdral_history.asm copies them to VRAM). Bank $74.\n\n')
        f.write(f'JUGDRAL_HISTORY_FIRST_COLUMN = {r.first}\n')
        f.write(f'JUGDRAL_HISTORY_COLUMNS = {r.columns}\n\n')
        f.write(f'aJugdralHistoryInkColors\n        .word {words(cfg["ink"])}\n\n')
        for name, key in (('aJugdralHistoryCloudColors', 'clouds'), ('aJugdralHistoryParchmentColors', 'parchment')):
            p = cfg[key]
            f.write(f'{name}\n        .word {words(p[:8])}\n        .word {words(p[8:])}\n\n')
        f.write('aJugdralHistoryRowPointers\n')
        for name in pointers:
            f.write(f'        .long {name}\n')
        for number, kind, label, first, count, data in records:
            f.write(f'\naJugdralHistoryRow{number:03} ; {kind}: {label}\n')
            f.write(f'        .byte {first}, {count}\n')
            for k in range(0, len(data), 32):
                f.write('        .byte ' + ', '.join(f'${b:02X}' for b in data[k:k + 32]) + '\n')
        f.write('\n        .cerror * > $%06X, "the Jugdral history\'s rows overflow bank $74"\n' % BANK_END)

    path = os.path.join(out_dir, 'text', 'JugdralHistory.dialogue.txt')
    with open(path, 'w', encoding='utf-8') as f:
        f.write(header)
        f.write('; A localized build draws the Jugdral history from pre-rendered rows\n'
                '; (text/JugdralHistoryRows.asm), so it has no history dialogue.\n')
    size = sum(2 + len(rec[5]) for rec in records) + 3 * len(records) + 40
    return len(entries), len(records), size


def preview(rows, r, cfg, path):
    mid = tuple(v * 255 // 31 for v in cfg['parchment'][4])
    ink = [mid] + [tuple(v * 255 // 31 for v in c) for c in cfg['ink'][1:]]
    sheet = Image.new('RGB', (WIDTH, HEIGHT * len(rows)), mid)
    for i, (_, _, img) in enumerate(rows):
        if img is None:
            continue
        px = img.load()
        for y in range(HEIGHT):
            for x in range(WIDTH):
                if px[x, y]:
                    sheet.putpixel(((x - r.hofs) % WIDTH, i * HEIGHT + y), ink[px[x, y]])
    sheet.resize((WIDTH * 2, sheet.height * 2), Image.NEAREST).save(path)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('src')
    ap.add_argument('config')
    ap.add_argument('out_dir')
    ap.add_argument('--preview')
    ap.add_argument('--list', action='store_true')
    a = ap.parse_args()
    cfg = json.load(open(a.config, encoding='utf-8'))
    r = Renderer(cfg, os.path.dirname(os.path.abspath(a.config)))
    if 2 * r.columns * RING > 0x3FF:
        sys.exit(f'{RING} rows of {r.columns} columns need {2 * r.columns * RING} BG3 tiles; '
                 'there are 1023 (tile $3FF is the blank)')
    rows = layout(read_source(a.src), r, a.src)
    rel = lambda p: os.path.relpath(os.path.abspath(p), ROOT).replace(os.sep, '/')
    header = (f'; Made by tools/jugdral_history_render.py from {rel(a.src)} and {rel(a.config)} '
              f'on {datetime.date.today().isoformat()}; do not edit.\n')
    n_entries, n_rows, size = write_outputs(rows, r, cfg, a.out_dir, header)
    if a.list:
        for kind, label, img in rows:
            w = r.width(label, 'year' if kind == 'year' else 'heading' if kind == 'heading' else 'text') if label else 0
            print(f'{kind:8} {w:4.0f} px  {label}')
    if a.preview:
        preview(rows, r, cfg, a.preview)
    print(f'{n_entries} rows on the scroll, {n_rows} drawn, about {size} bytes in bank $74')


if __name__ == '__main__':
    main()
