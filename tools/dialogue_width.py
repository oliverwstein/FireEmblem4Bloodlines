#!/usr/bin/env python3
"""Measure the pixel width of each line of dialogue text.

usage: tools/dialogue_width.py [--root DIR] [--check | --limit PX] [--report] [FILE ...]

Reads the dialogue scripts (the .txt tools/dialogue_md.py expands the Markdown to:
.build/dialogue/jpn/, or .build/dialogue/LANG/ when ROOT is a language's shadow tree
.build/LANG; or the FILEs given), with ROOT's (default: the repository)
text/dialogue/DialogueFont.txt (glyph order) and
data/dialogue/DialogueFontWidth.asm (one advance width per glyph). A line ends
at DIALOGUE_NL, a scroll, a clear, a box opening or closing, a switch to the
other speaker's box (DIALOGUE_LEFT, _RIGHT, _SIDE), or the end of the
text. The width of a line is the sum of its glyphs' advance widths, the way
rsDialogueAdvancePixelOffset adds them, less the engine's kerning: on font page
0, rsDialogueAdjustCharacterWidthByNextCharacter takes a pixel off a glyph
when the next one (looking through a DIALOGUE_FONT_0) is flagged in
DialogueAdjustPriorCharacterWidth.asm or lists it in
DialogueCustomWidthAdjust.asm. Names and numbers the engine inserts
(DIALOGUE_UNIT1_NAME and the like) are not counted; lines with them are
marked "+".

--report prints the widest lines of each folder. --limit PX lists every line
that does not fit a box PX wide, that is every line PX or more wide, and exits 1
if there are any; --check is --limit 224. With neither, prints the widest line
of each folder.

A line must be narrower than its box, not just no wider. The default limit,
224 px, is the map dialogue box's width: its slots are set up with a display
area of 28 x 6 tiles (rlResetDialogueEngine), one 28-column block of tiles
per line. The engine moves to the next column each time 8 pixels fill, so a
line of exactly 224 px leaves the column offset at the start of the next
block, and rsDialogueAdvanceLine then starts the next line a block too far:
past the last line it wraps (rsDialogueIncrementVRAMTileOffset) into the
first line's tiles, which then show the later line (seen in Mesen with a
224 px middle line in ChapterPrologue/MunnirGerrardConversation).
Conversation and world map boxes are 30 tiles wide (240 px), so pass
--limit 240 for those.
"""
import argparse
import collections
import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GLYPHS_PER_PAGE = 240
DEFAULT_LIMIT = 224   # 28 tiles: the map box's display width

LINE_ENDS = {
    'DIALOGUE_NL', 'DIALOGUE_SCROLL', 'DIALOGUE_SCROLL_ALL', 'DIALOGUE_CLEAR',
    'DIALOGUE_OPEN_BOX', 'DIALOGUE_CLOSE_BOX', 'DIALOGUE_EOF',
    'DIALOGUE_STACK_EOF', 'DIALOGUE_STACK_NL', 'DIALOGUE_SET_TEXT',
    'DIALOGUE_SET_TEXT_POSITION', 'DIALOGUE_CLEAR_WMM',
    'DIALOGUE_LEFT', 'DIALOGUE_RIGHT', 'DIALOGUE_SIDE',   # the other speaker's box
}
INSERTS = {
    'DIALOGUE_UNIT1_NAME', 'DIALOGUE_UNIT2_NAME', 'DIALOGUE_CHILD_NAME',
    'DIALOGUE_CHILD_SIBLING_NAME', 'DIALOGUE_ITEM_NAME', 'DIALOGUE_CLASS_NAME',
    'DIALOGUE_NUMBER1', 'DIALOGUE_NUMBER2',
}
TOKEN = re.compile(r'\{(?P<code>[^}]*)\}|(?P<br>\[[^\]]*\])|(?P<nl>\\n)|(?P<ch>.)', re.S)


def load_font(root):
    """Return {glyph text: glyph index} from DialogueFont.txt."""
    index = {}
    path = os.path.join(root, 'text', 'dialogue', 'DialogueFont.txt')
    with open(path, encoding='utf-8') as f:
        for line_no, line in enumerate(f):
            for col, text in enumerate(line.rstrip('\n').split('\t')):
                index.setdefault(text, line_no * 8 + col)
    return index


def load_widths(root):
    """Return the advance widths from DialogueFontWidth.asm, in glyph order."""
    path = os.path.join(root, 'data', 'dialogue', 'DialogueFontWidth.asm')
    widths = []
    with open(path, encoding='utf-8') as f:
        for line in f:
            m = re.match(r'\s*\.byte\s+\$([0-9A-Fa-f]+)', line)
            if m:
                widths.append(int(m.group(1), 16))
    return widths


def _data_file(root, name):
    path = os.path.join(root, 'data', 'dialogue', name)
    return path if os.path.exists(path) else os.path.join(ROOT, 'data', 'dialogue', name)


def load_kerning(root):
    """Return kern(glyph, next glyph): whether the engine draws glyph a pixel
    narrower before next glyph (rsDialogueAdjustCharacterWidthByNextCharacter)."""
    flags = [int(v, 16) for v in re.findall(r'^\s*\.byte\s+\$([0-9A-Fa-f]+)',
                                            open(_data_file(root, 'DialogueAdjustPriorCharacterWidth.asm')).read(), re.M)]
    data, labels, pointers = [], {}, []
    for line in open(_data_file(root, 'DialogueCustomWidthAdjust.asm'), encoding='utf-8'):
        body = line.split(';')[0].rstrip()
        m = re.match(r'([A-Za-z_]\w*)\s*$', body)
        if m:
            labels[m.group(1)] = len(data)
        elif (m := re.match(r'\s*\.byte\s+\$([0-9A-Fa-f]+)', body)):
            data.append(int(m.group(1), 16))
        elif (m := re.match(r'\s*\.word\s+<>(\w+)', body)):
            pointers.append(m.group(1))
        elif (m := re.match(r'\s*\.word\s+\$([0-9A-Fa-f]+)', body)):
            v = int(m.group(1), 16)
            data += [v & 0xFF, v >> 8]
    starts = [labels.get(p) for p in pointers]

    def kern(cur, nxt):
        if cur >= GLYPHS_PER_PAGE or nxt >= GLYPHS_PER_PAGE:
            return False                        # only on page 0, and a page switch is a command
        if nxt < len(flags) and flags[nxt]:
            return True
        y = starts[nxt] if nxt < len(starts) else None
        while y is not None and y + 1 < len(data) and data[y] | data[y + 1] << 8 != 0x0200:
            if data[y] == cur + 0x10:
                return True
            y += 1
        return False
    return kern


def measure(path, font, widths, kern=None):
    """Yield (line number, width, has insert, text) for each text line in a file."""
    text = open(path, encoding='utf-8').read()
    width, insert, shown, start_line = 0, False, [], 1
    line_no = 1
    prev = None    # the glyph before, while only DIALOGUE_FONT_0 has come since
    for m in TOKEN.finditer(text):
        s = m.group()
        code = m.group('code')
        if code is not None:
            name = code.split()[0] if code.split() else ''
            if name != 'DIALOGUE_FONT_0':
                prev = None
            if name in LINE_ENDS:
                if shown:
                    yield start_line, width, insert, ''.join(shown)
                width, insert, shown = 0, False, []
            elif name in INSERTS:
                insert = True
                shown.append('{' + name.replace('DIALOGUE_', '') + '}')
        elif m.group('nl'):
            if shown:
                yield start_line, width, insert, ''.join(shown)
            width, insert, shown, prev = 0, False, [], None
        elif s == '\n':
            line_no += 1
            continue
        elif m.group('br'):
            prev = None
        else:
            if not shown:
                start_line = line_no
            glyph = font.get(s)
            if glyph is None:
                raise SystemExit(f'{path}:{line_no}: {s!r} is not in DialogueFont.txt')
            if kern and prev is not None and kern(prev, glyph):
                width -= 1
            width += widths[glyph] if glyph < len(widths) else 0
            prev = glyph
            shown.append(s)
        line_no += s.count('\n')
    if shown:
        yield start_line, width, insert, ''.join(shown)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('files', nargs='*')
    ap.add_argument('--root', default=ROOT)
    ap.add_argument('--limit', type=int, metavar='PX', help='list lines that do not fit a box PX wide (PX or more); exit 1 if any')
    ap.add_argument('--check', action='store_true', help=f'--limit {DEFAULT_LIMIT}')
    ap.add_argument('--report', action='store_true')
    args = ap.parse_args()
    if args.check and args.limit is None:
        args.limit = DEFAULT_LIMIT
    root = os.path.abspath(args.root)
    font, widths, kern = load_font(root), load_widths(root), load_kerning(root)
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import dialogue_md
    lang = os.path.basename(root) if os.path.dirname(root) == os.path.join(ROOT, '.build') else 'jpn'
    files = args.files or sorted(dialogue_md.expand(quiet=True).get(lang, {}).values())

    by_folder = collections.defaultdict(list)
    over = []
    for path in files:
        rel = os.path.relpath(path, root)
        if rel.startswith('..'):
            rel = os.path.relpath(path)
        under = os.path.relpath(os.path.abspath(path), dialogue_md.OUT)
        if not under.startswith('..'):
            folder = under.split(os.sep)[1]        # LANG/FOLDER/...
        else:
            parts = rel.split(os.sep)
            folder = parts[parts.index('dialogue') + 1] if 'dialogue' in parts[:-1] else os.path.dirname(rel)
        for line_no, width, insert, shown in measure(path, font, widths, kern):
            by_folder[folder].append((width, f'{rel}:{line_no}', insert, shown))
            if args.limit is not None and width >= args.limit:
                over.append((width, f'{rel}:{line_no}', insert, shown))

    if args.limit is not None:
        for width, where, insert, shown in sorted(over, reverse=True):
            print(f'{width:4d} px{"+" if insert else " "} {where}  {shown}')
        print(f'{len(over)} line(s) {args.limit} px or wider (a box {args.limit} px wide fits {args.limit - 1})')
        return 1 if over else 0

    for folder in sorted(by_folder):
        lines = sorted(by_folder[folder], reverse=True)
        top = lines[:5] if args.report else lines[:1]
        for width, where, insert, shown in top:
            print(f'{folder:22s} {width:4d} px{"+" if insert else " "} {where}  {shown}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
