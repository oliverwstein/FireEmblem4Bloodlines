#!/usr/bin/env python3
"""Build a language's dialogue font page 0 from a BDF bitmap font.

usage: tools/dialogue_font.py LANG [--check]

Reads locales/LANG/fonts/font.json (the font's sources sit outside the paths the
build mirrors, so they are not build inputs):

    {"bdf": "ark-pixel/ark-pixel-12px-proportional-latin.bdf",
     "name": "...", "baseline": 11, "space": 4}

and locales/LANG/fonts/charset.txt (one glyph per line in byte order
from $10; "space" is the space; "# " starts a comment), and writes, under
locales/LANG/:

  gfx/fonts/DialogueFont.2bpp.png     glyphs 0-511 (page 0 and the start of
                                      page 1): page 0 from the BDF, the rest
                                      copied from the vanilla sheet
  data/dialogue/DialogueFontWidth.asm all 1,280 advance widths: page 0 from
                                      the BDF, the rest vanilla
  data/dialogue/DialogueAdjustPriorCharacterWidth.asm   no kerning flags
  data/dialogue/DialogueCustomWidthAdjust.asm           no kerning pairs
  text/dialogue/DialogueFont.txt      glyph labels: page 0 the charset, the
                                      rest vanilla, with labels that clash
                                      with the charset renamed "[jpn X]"
  text/dialogue/Dialogue.h            the encodings: page 0 the charset, plus
                                      the vanilla page 0 kana (so the
                                      untranslated Japanese files, compiled
                                      in the main tree, still assemble); the
                                      other pages vanilla

How a glyph is drawn: the vanilla glyphs are 16x16 2bpp cells with the ink in
rows 2-13 and a one-pixel shadow down and to the right (colour 3) of the
letter (colour 2), ending by row 14. The BDF glyph is put with its baseline on
row `baseline` (11 for a 12 px font: ink rows 2-13), drawn in colour 2, and
every empty pixel right of, below, or diagonally below-right of the ink gets
colour 3. Its advance width is the BDF's DWIDTH plus 1 for the shadow ("space"
sets the space's). Only page 0 has kerning in the engine
(rsDialogueAdjustCharacterWidthByNextCharacter), and the vanilla tables are
for kana, so both are emptied.

--check builds into memory and exits 1 if a written file differs (run by
`python3 build.py --lang LANG test`).
"""
import argparse
import datetime
import json
import os
import re
import sys

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PAGE = 240            # glyphs per font page (bytes $10-$FF)
CELL = 16
SHEET_GLYPHS = 512    # glyphs in DialogueFont.2bpp.png
TOOL = 'tools/dialogue_font.py'


def read_bdf(path):
    """Return {codepoint: (dwidth, set of (x, y) with y down from the baseline)}."""
    glyphs = {}
    cur = None
    for line in open(path, encoding='utf-8', errors='replace'):
        p = line.split()
        if not p:
            continue
        if p[0] == 'STARTCHAR':
            cur = {}
        elif cur is None:
            continue
        elif p[0] == 'ENCODING':
            cur['enc'] = int(p[1])
        elif p[0] == 'DWIDTH':
            cur['dw'] = int(p[1])
        elif p[0] == 'BBX':
            cur['bbx'] = tuple(map(int, p[1:5]))
        elif p[0] == 'BITMAP':
            cur['rows'] = []
        elif p[0] == 'ENDCHAR':
            w, h, xo, yo = cur['bbx']
            pts = set()
            for r, hexrow in enumerate(cur['rows']):
                bits = int(hexrow, 16)
                nbits = len(hexrow) * 4
                for x in range(w):
                    if bits >> (nbits - 1 - x) & 1:
                        pts.add((xo + x, -(yo + h - 1 - r)))
            glyphs[cur['enc']] = (cur['dw'], pts)
            cur = None
        elif 'rows' in cur:
            cur['rows'].append(p[0])
    return glyphs


def read_charset(path):
    out = []
    for line in open(path, encoding='utf-8'):
        line = line.rstrip('\n')
        if not line or line.startswith('# '):   # a lone # is the glyph
            continue
        out.append(' ' if line == 'space' else line)
    if len(out) > PAGE:
        sys.exit(f'{path}: {len(out)} glyphs; page 0 holds {PAGE}')
    if len(set(out)) != len(out):
        sys.exit(f'{path}: a glyph is listed twice')
    return out


def draw(cell_px, ox, oy, pts, baseline):
    """Draw a BDF glyph with its shadow into the cell at (ox, oy)."""
    ink = {(x, baseline + y) for x, y in pts}
    for x, y in ink:
        if not (0 <= x < CELL - 1 and 0 <= y < CELL - 1):
            raise ValueError(f'ink at ({x}, {y}) does not fit the cell with its shadow')
    for x, y in ink:
        for dx, dy in ((1, 0), (0, 1), (1, 1)):
            if (x + dx, y + dy) not in ink:
                cell_px[ox + x + dx, oy + y + dy] = 3
    for x, y in ink:
        cell_px[ox + x, oy + y] = 2


def header(src):
    return f'; Made by {TOOL} from {src} on {datetime.date.today().isoformat()}; do not edit.\n'


def build(lang):
    """Return {relative path: bytes} for everything the tool writes."""
    loc = os.path.join(ROOT, 'locales', lang)
    cfg = json.load(open(os.path.join(loc, 'fonts', 'font.json'), encoding='utf-8'))
    bdf_rel = f'locales/{lang}/fonts/{cfg["bdf"]}'
    bdf = read_bdf(os.path.join(ROOT, bdf_rel))
    charset_rel = f'locales/{lang}/fonts/charset.txt'
    charset = read_charset(os.path.join(ROOT, charset_rel))
    baseline = cfg.get('baseline', 11)
    src_note = f'{bdf_rel} and {charset_rel}'
    out = {}

    # Sheet: page 0 from the BDF, the rest of the vanilla sheet kept.
    sheet = Image.open(os.path.join(ROOT, 'gfx', 'fonts', 'DialogueFont.2bpp.png'))
    sheet = sheet.copy()
    px = sheet.load()
    per_row = sheet.width // CELL
    widths_bdf = []
    for i in range(PAGE):
        ox, oy = (i % per_row) * CELL, (i // per_row) * CELL
        for y in range(CELL):
            for x in range(CELL):
                px[ox + x, oy + y] = 0
        if i >= len(charset):
            widths_bdf.append(0)
            continue
        ch = charset[i]
        if ord(ch) not in bdf:
            sys.exit(f'{ch!r} is not in {bdf_rel}')
        dw, pts = bdf[ord(ch)]
        try:
            draw(px, ox, oy, pts, baseline)
        except ValueError as e:
            sys.exit(f'{ch!r}: {e}')
        widths_bdf.append(cfg.get('space', dw + 1) if ch == ' ' else dw + 1)
    import io
    buf = io.BytesIO()
    sheet.save(buf, format='PNG')
    out['gfx/fonts/DialogueFont.2bpp.png'] = buf.getvalue()

    # Labels: page 0 = charset (unused slots get placeholders), the rest
    # vanilla with clashes renamed.
    vanilla_labels = [t for line in open(os.path.join(ROOT, 'text', 'dialogue', 'DialogueFont.txt'), encoding='utf-8')
                      .read().split('\n') if line for t in line.split('\t')]
    labels = [charset[i] if i < len(charset) else f'[{lang} unused {i:02X}]' for i in range(PAGE)]
    taken = set(labels)
    for i, t in enumerate(vanilla_labels[PAGE:], PAGE):
        labels.append(f'[jpn {t}]' if t in taken else t)
    font_txt = ''.join('\t'.join(labels[r:r + 8]) + '\n' for r in range(0, len(labels), 8))
    out['text/dialogue/DialogueFont.txt'] = font_txt.encode('utf-8')

    # Widths
    vanilla_w = []
    vanilla_comments = []
    for line in open(os.path.join(ROOT, 'data', 'dialogue', 'DialogueFontWidth.asm'), encoding='utf-8'):
        m = re.match(r'\s*\.byte\s+\$([0-9A-Fa-f]+)\s*(;.*)?$', line)
        if m:
            vanilla_w.append(int(m.group(1), 16))
            vanilla_comments.append(m.group(2) or '')
    lines = [header(src_note), '; Advance width of each dialogue glyph (aDialogueFontWidth): page 0 from the\n',
             '; BDF (DWIDTH + 1 for the shadow), the other pages vanilla.\n', '\n']
    for i, w in enumerate(widths_bdf):
        label = labels[i] if i < len(charset) else ''
        lines.append(f'  .byte ${w:02X}' + (f' ; {json.dumps(label, ensure_ascii=False)}' if label else '') + '\n')
    for w, c in zip(vanilla_w[PAGE:], vanilla_comments[PAGE:]):
        lines.append(f'  .byte ${w:02X}' + (f' {c}' if c else '') + '\n')
    out['data/dialogue/DialogueFontWidth.asm'] = ''.join(lines).encode('utf-8')

    # Kerning: none.
    n_flags = sum(1 for line in open(os.path.join(ROOT, 'data', 'dialogue', 'DialogueAdjustPriorCharacterWidth.asm'),
                                     encoding='utf-8') if re.match(r'\s*\.byte', line))
    out['data/dialogue/DialogueAdjustPriorCharacterWidth.asm'] = (
        header(src_note) + '; No kerning flags: the vanilla ones are for kana.\n\n'
        + ''.join('  .byte $00\n' for _ in range(n_flags))).encode('utf-8')
    n_ptrs = 256
    out['data/dialogue/DialogueCustomWidthAdjust.asm'] = (
        header(src_note)
        + '; No kerning pairs: every next character points at an empty list (see the\n'
        + '; vanilla data/dialogue/DialogueCustomWidthAdjust.asm for the format).\n\n'
        + 'aDialogueCustomWidthNone\n\n  .word $0200\n\n'
        + 'aDialogueCustomWidthAdjustTable\n\n'
        + ''.join('  .word <>aDialogueCustomWidthNone\n' for _ in range(n_ptrs))).encode('utf-8')

    # Encodings
    van_h = open(os.path.join(ROOT, 'text', 'dialogue', 'Dialogue.h'), encoding='utf-8').read()
    parts = re.split(r'(?m)^(?=\.enc ")', van_h)
    page0 = next(p for p in parts if p.startswith('.enc "DialoguePage0"'))
    h = [header(src_note),
         f'; Dialogue encodings for {lang}: page 0 is the font built from the BDF; the\n',
         '; vanilla page 0 kana stay defined (same bytes) so the Japanese files that are\n',
         '; not translated yet still assemble. Pages 1-5 are vanilla.\n\n',
         '.enc "DialoguePage0"\n', '  .edef "\\n", $02\n']
    for i, ch in enumerate(charset):
        if ch in '"\\':
            sys.exit(f'{ch!r} can\'t be in the charset: process_dialogue.py doesn\'t escape it')
        h.append(f'  .edef "{ch}", ${0x10 + i:02X}\n')
    for m in re.finditer(r'^\s*\.edef "((?:[^"]|"")*)", \$([0-9A-F]{2})\s*$', page0, re.M):
        text = m.group(1).replace('""', '"')
        if text == '\\n' or text in charset:
            continue
        h.append(f'  .edef "{m.group(1)}", ${m.group(2)}\n')
    h.append('\n')
    h.extend(p for p in parts if p.startswith('.enc "DialoguePage') and not p.startswith('.enc "DialoguePage0"'))
    out['text/dialogue/Dialogue.h'] = ''.join(h).encode('utf-8')
    return out


def strip_date(data, path):
    if path.endswith('.png'):
        return data
    return re.sub(rb' on \d{4}-\d{2}-\d{2}; do not edit', b'', data, count=1)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('lang')
    ap.add_argument('--check', action='store_true')
    args = ap.parse_args()
    files = build(args.lang)
    loc = os.path.join(ROOT, 'locales', args.lang)
    stale = []
    for rel, data in files.items():
        path = os.path.join(loc, rel)
        old = open(path, 'rb').read() if os.path.exists(path) else None
        if args.check:
            if old is None or strip_date(old, rel) != strip_date(data, rel):
                stale.append(rel)
            continue
        os.makedirs(os.path.dirname(path), exist_ok=True)
        if old is None or strip_date(old, rel) != strip_date(data, rel):
            with open(path, 'wb') as f:
                f.write(data)
            print(f'wrote locales/{args.lang}/{rel}')
    if args.check:
        for rel in stale:
            print(f'out of date: locales/{args.lang}/{rel} (run {TOOL} {args.lang})')
        return 1 if stale else 0
    return 0


if __name__ == '__main__':
    sys.exit(main())
