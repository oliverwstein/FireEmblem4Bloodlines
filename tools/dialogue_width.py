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
rsDialogueAdvancePixelOffset adds them; the one-pixel kerning the engine takes
off some page 0 pairs is ignored, so a width is never under-counted. Names
and numbers the engine inserts (DIALOGUE_UNIT1_NAME and the like) are not
counted; lines with them are marked "+".

--report prints the widest lines of each folder. --limit PX lists every line
wider than PX and exits 1 if there are any; --check is --limit 224. With neither, prints the widest
line of each folder.

The default limit, 224 px, is the map dialogue box's width: its slots are set
up with a display area of 28 x 6 tiles (rlResetDialogueEngine,
dialogue_box.asm), and a line drawn past 28 tiles runs into the next line's
tiles. The Japanese story text reaches exactly 224 px (--report on the
vanilla tree). Conversation and world map boxes are 30 tiles wide (240 px;
the vanilla world map text reaches 234), so pass --limit 240 for those.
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


def measure(path, font, widths):
    """Yield (line number, width, has insert, text) for each text line in a file."""
    text = open(path, encoding='utf-8').read()
    width, insert, shown, start_line = 0, False, [], 1
    line_no = 1
    for m in TOKEN.finditer(text):
        s = m.group()
        code = m.group('code')
        if code is not None:
            name = code.split()[0] if code.split() else ''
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
            width, insert, shown = 0, False, []
        elif s == '\n':
            line_no += 1
            continue
        else:
            if not shown:
                start_line = line_no
            glyph = font.get(s)
            if glyph is None:
                raise SystemExit(f'{path}:{line_no}: {s!r} is not in DialogueFont.txt')
            width += widths[glyph] if glyph < len(widths) else 0
            shown.append(s)
        line_no += s.count('\n')
    if shown:
        yield start_line, width, insert, ''.join(shown)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('files', nargs='*')
    ap.add_argument('--root', default=ROOT)
    ap.add_argument('--limit', type=int, metavar='PX', help='list lines wider than PX; exit 1 if any')
    ap.add_argument('--check', action='store_true', help=f'--limit {DEFAULT_LIMIT}')
    ap.add_argument('--report', action='store_true')
    args = ap.parse_args()
    if args.check and args.limit is None:
        args.limit = DEFAULT_LIMIT
    root = os.path.abspath(args.root)
    font, widths = load_font(root), load_widths(root)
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
        for line_no, width, insert, shown in measure(path, font, widths):
            by_folder[folder].append((width, f'{rel}:{line_no}', insert, shown))
            if args.limit is not None and width > args.limit:
                over.append((width, f'{rel}:{line_no}', insert, shown))

    if args.limit is not None:
        for width, where, insert, shown in sorted(over, reverse=True):
            print(f'{width:4d} px{"+" if insert else " "} {where}  {shown}')
        print(f'{len(over)} line(s) wider than {args.limit} px')
        return 1 if over else 0

    for folder in sorted(by_folder):
        lines = sorted(by_folder[folder], reverse=True)
        top = lines[:5] if args.report else lines[:1]
        for width, where, insert, shown in top:
            print(f'{folder:22s} {width:4d} px{"+" if insert else " "} {where}  {shown}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
