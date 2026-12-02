#!/usr/bin/env python3
"""Build a language's dialogue font page 0 from a BDF bitmap font.

usage: tools/dialogue_font.py LANG [--check]

Reads locales/LANG/fonts/font.json (the font's sources sit outside the paths the
build mirrors, so they are not build inputs):

    {"bdf": "ark-pixel/ark-pixel-16px-proportional-latin.bdf",
     "name": "...", "baseline": 12, "space": 4, "smooth": true}

and locales/LANG/fonts/charset.txt (one glyph per line in byte order
from $10; "space" is the space; "# " starts a comment), and writes, under
locales/LANG/:

  gfx/fonts/DialogueFont.2bpp.png     glyphs 0-511 (page 0 and the start of
                                      page 1): the charset from the BDF, the
                                      rest of page 0 and on vanilla
  data/dialogue/DialogueFontWidth.asm all 1,280 advance widths: the charset
                                      from the BDF, the rest vanilla
  data/dialogue/DialogueAdjustPriorCharacterWidth.asm   no kerning flags
  data/dialogue/DialogueCustomWidthAdjust.asm           no kerning pairs
  text/dialogue/DialogueFont.txt      glyph labels: the charset, then
                                      vanilla, with labels that clash
                                      with the charset (the vanilla bold
                                      A-Z, ".") renamed "[jpn X]"
  text/dialogue/Dialogue.h            the encodings: page 0 the charset, plus
                                      the vanilla page 0 kana (so the
                                      untranslated Japanese files, compiled
                                      in the main tree, still assemble); the
                                      other pages vanilla

How a glyph is drawn: the vanilla glyphs are 16x16 2bpp cells with the ink in
rows 2-13 and a one-pixel shadow down and to the right (colour 3) of the
letter (colour 2), ending by row 14. The BDF glyph is put with its baseline on
row `baseline`, drawn in colour 2. With "smooth", the inside corner of each
staircase step gets the grey (colour 1) the vanilla glyphs use (smoothing()).
Every empty pixel right of, below, or diagonally below-right of the ink or grey
gets colour 3, the shadow. The vanilla capitals take rows 3-13 and the kana
4-13. Ark Pixel 16 px has the same 11-row capitals; with baseline 12 they take
rows 2-12 and the 3-row descenders 13-15 (a row-15 pixel's shadow below is
cut off). Its advance width is the BDF's DWIDTH plus 1 for the shadow ("space"
sets the space's). Only page 0 has kerning in the engine
(rsDialogueAdjustCharacterWidthByNextCharacter), and the vanilla tables are
for kana, so both are emptied.

font.json "drawn" maps a character to a glyph drawn by hand ({"top", "advance",
"rows": strings of .123}), used in place of the BDF's.

font.json may list extra "faces", each {"name", "sheet" (a pixel sheet in
tools/label_font.py's format), "sheet_baseline" (its baseline row), "baseline"
(the row in the 16-row cell), "smooth", "gap", "space"}, or a tone sheet
(tools/tone_font.py) with "tone": true, copied with its own tones: a copy of the font with
page 0 redrawn from the sheet where it has the glyph, written as
gfx/fonts/<name>Font.2bpp.png and data/dialogue/<name>Font.asm (graphics and
widths), for a screen that points the engine at it.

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


def smoothing(ink):
    """The grey (colour 1) pixels the vanilla glyphs put in the inside corner of
    each staircase step: a blank pixel with ink beside it and above or below it,
    where the pixel diagonally between those two is blank. Re-deriving the grey
    of the vanilla fullwidth Latin, digits and kana this way finds 89% of it,
    and 82% of what it adds is grey there."""
    out = set()
    xs = [x for x, _ in ink] or [0]
    ys = [y for _, y in ink] or [0]
    for x in range(min(xs) - 1, max(xs) + 2):
        for y in range(min(ys) - 1, max(ys) + 2):
            if (x, y) in ink:
                continue
            for dx in (-1, 1):
                for dy in (-1, 1):
                    if (x + dx, y) in ink and (x, y + dy) in ink and (x + dx, y + dy) not in ink:
                        out.add((x, y))
    return out


def draw(cell_px, ox, oy, pts, baseline, smooth=False):
    """Draw a BDF glyph with its shadow (and, with smooth, its grey) into the
    cell at (ox, oy)."""
    ink = {(x, baseline + y) for x, y in pts}
    grey = smoothing(ink) if smooth else set()
    body = ink | grey
    for x, y in body:
        if not (0 <= x < CELL - 1 and 0 <= y < CELL):
            raise ValueError(f'ink at ({x}, {y}) does not fit the cell with its shadow')
    for x, y in body:
        for dx, dy in ((1, 0), (0, 1), (1, 1)):
            if (x + dx, y + dy) not in body and y + dy < CELL:   # a row-15 descender loses its shadow below
                cell_px[ox + x + dx, oy + y + dy] = 3
    for x, y in grey:
        cell_px[ox + x, oy + y] = 1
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
    drawn = {k: v for k, v in cfg.get('drawn', {}).items() if not k.startswith('_')}
    src_note = f'{bdf_rel} and {charset_rel}'
    out = {}

    vanilla_labels = [t for line in open(os.path.join(ROOT, 'text', 'dialogue', 'DialogueFont.txt'), encoding='utf-8')
                      .read().split('\n') if line for t in line.split('\t')]
    vanilla_w = []
    vanilla_comments = []
    for line in open(os.path.join(ROOT, 'data', 'dialogue', 'DialogueFontWidth.asm'), encoding='utf-8'):
        m = re.match(r'\s*\.byte\s+\$([0-9A-Fa-f]+)\s*(;.*)?$', line)
        if m:
            vanilla_w.append(int(m.group(1), 16))
            vanilla_comments.append(m.group(2) or '')

    # Sheet: page 0 from the BDF up to the end of the charset; the slots after
    # it keep their vanilla glyph (and width and label), so the untranslated
    # Japanese text still shows those kana and no glyph has width 0 (a 0 width
    # makes rsDialogueAdvancePixelOffset queue a 1 KB upload when the buffer
    # offset is 0, which stalled the castle name pop-up in testing).
    sheet = Image.open(os.path.join(ROOT, 'gfx', 'fonts', 'DialogueFont.2bpp.png'))
    sheet = sheet.copy()
    px = sheet.load()
    per_row = sheet.width // CELL
    widths_bdf = []
    for i in range(PAGE):
        ox, oy = (i % per_row) * CELL, (i // per_row) * CELL
        if i >= len(charset):
            widths_bdf.append(vanilla_w[i])
            continue
        for y in range(CELL):
            for x in range(CELL):
                px[ox + x, oy + y] = 0
        ch = charset[i]
        if ch in drawn:
            # A glyph drawn by hand in font.json "drawn", tones and all.
            g = drawn[ch]
            for r, row in enumerate(g['rows']):
                for x, c in enumerate(row):
                    if c in '123':
                        px[ox + x, oy + g['top'] + r] = int(c)
            widths_bdf.append(g['advance'])
            continue
        if ord(ch) not in bdf:
            sys.exit(f'{ch!r} is not in {bdf_rel}')
        dw, pts = bdf[ord(ch)]
        try:
            draw(px, ox, oy, pts, baseline, cfg.get('smooth', False))
        except ValueError as e:
            sys.exit(f'{ch!r}: {e}')
        widths_bdf.append(cfg.get('space', dw + 1) if ch == ' ' else dw + 1)
    import io
    buf = io.BytesIO()
    sheet.save(buf, format='PNG')
    out['gfx/fonts/DialogueFont.2bpp.png'] = buf.getvalue()

    # Labels: page 0 = charset (unused slots get placeholders), the rest
    # vanilla with clashes renamed.
    taken = set(charset)
    labels = list(charset) + [f'[jpn {t}]' if t in taken else t for t in vanilla_labels[len(charset):]]
    font_txt = ''.join('\t'.join(labels[r:r + 8]) + '\n' for r in range(0, len(labels), 8))
    out['text/dialogue/DialogueFont.txt'] = font_txt.encode('utf-8')

    # Widths
    lines = [header(src_note), '; Advance width of each dialogue glyph (aDialogueFontWidth): page 0 from the\n',
             '; BDF (DWIDTH + 1 for the shadow), the other pages vanilla.\n', '\n']
    for i, w in enumerate(widths_bdf):
        lines.append(f'  .byte ${w:02X} ; {json.dumps(labels[i], ensure_ascii=False)}\n')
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

    # Extra faces (font.json "faces"): a copy of the font above with page 0
    # redrawn from a pixel sheet (tools/label_font.py's format, made with
    # tools/font_sheet.py), for screens that switch the engine to it.
    for face in cfg.get('faces', []):
        out.update(build_face(lang, face, sheet, widths_bdf, vanilla_w[PAGE:], charset, labels))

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


def build_face(lang, face, base_sheet, page0_w, rest_w, charset, labels):
    """{relative path: bytes} for one extra face: gfx/fonts/<name>Font.2bpp.png,
    glyphs 0-511 of the language's font with each charset glyph the face's sheet
    has redrawn from it (the rest keep the font's), and data/dialogue/<name>Font.asm,
    the graphics (g2bpp<name>Font) and all 1,280 widths (a<name>FontWidth)."""
    import label_font
    name = face['name']
    sheet_rel = f'locales/{lang}/fonts/{face["sheet"]}'
    if face.get('tone'):
        return build_tone_face(lang, face, sheet_rel, base_sheet, page0_w, rest_w, charset, labels)
    glyphs = label_font.read_sheet(os.path.join(ROOT, sheet_rel))
    sheet = base_sheet.copy()
    px = sheet.load()
    per_row = sheet.width // CELL
    widths = list(page0_w)
    gap = face.get('gap', 1)
    for i, ch in enumerate(charset):
        if ch == ' ':
            widths[i] = face.get('space', widths[i])
            continue
        if ch not in glyphs:
            continue                      # keeps the font's glyph and width
        rows = glyphs[ch]
        pts = {(x, y - face['sheet_baseline']) for y, r in enumerate(rows) for x, c in enumerate(r) if c == '#'}
        ox, oy = (i % per_row) * CELL, (i // per_row) * CELL
        for y in range(CELL):
            for x in range(CELL):
                px[ox + x, oy + y] = 0
        try:
            draw(px, ox, oy, pts, face['baseline'], face.get('smooth', False))
        except ValueError as e:
            sys.exit(f'{name} face, {ch!r}: {e}')
        widths[i] = len(rows[0]) + gap + 1          # ink, the gap, the shadow
    return face_files(name, sheet_rel, lang, sheet, widths, rest_w, labels)


def build_tone_face(lang, face, sheet_rel, base_sheet, page0_w, rest_w, charset, labels):
    """build_face for a tone sheet (face "tone": true; tools/tone_font.py): its
    glyphs carry their own edge, ink and shadow, in the dialogue font's roles
    (1 grey, 2 ink, 3 shadow), so they are copied as they are, the sheet's
    baseline row on the cell's `baseline`; each advances its width plus `gap`."""
    import tone_font
    glyphs = tone_font.read_sheet(os.path.join(ROOT, sheet_rel))
    sheet = base_sheet.copy()
    px = sheet.load()
    per_row = sheet.width // CELL
    widths = list(page0_w)
    gap = face.get('gap', 0)
    dy = face['baseline'] - face.get('sheet_baseline', 10)
    for i, ch in enumerate(charset):
        if ch not in glyphs:
            continue                      # keeps the font's glyph and width
        width, tones = glyphs[ch]
        ox, oy = (i % per_row) * CELL, (i // per_row) * CELL
        for y in range(CELL):
            for x in range(CELL):
                px[ox + x, oy + y] = 0
        for (x, y), t in tones.items():
            if not (0 <= x < CELL and 0 <= y + dy < CELL):
                sys.exit(f'{face["name"]} face, {ch!r}: a pixel at ({x}, {y + dy}) is outside the cell')
            px[ox + x, oy + y + dy] = t
        widths[i] = width + gap
    return face_files(face['name'], sheet_rel, lang, sheet, widths, rest_w, labels)


def face_files(name, sheet_rel, lang, sheet, widths, rest_w, labels):
    import io
    buf = io.BytesIO()
    sheet.save(buf, format='PNG')
    src_note = f'{sheet_rel} over the {lang} dialogue font'
    lines = [header(src_note),
             f'; The {name} dialogue face (font.json "faces"): its graphics, glyphs 0-511 at\n',
             '; the start of a bank (the engine adds a bank per 512 glyphs), then its\n',
             '; advance widths, page 0 from the sheet (ink + gap + shadow), the rest the font\'s.\n\n',
             f'g2bpp{name}Font .binary "../../gfx/fonts/{name}Font.2bpp"\n\n',
             f'a{name}FontWidth\n']
    for i, w in enumerate(widths):
        lines.append(f'  .byte ${w:02X} ; {json.dumps(labels[i], ensure_ascii=False)}\n')
    lines.extend(f'  .byte ${w:02X}\n' for w in rest_w)
    return {f'gfx/fonts/{name}Font.2bpp.png': buf.getvalue(),
            f'data/dialogue/{name}Font.asm': ''.join(lines).encode('utf-8')}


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
