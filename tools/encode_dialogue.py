#!/usr/bin/env python3
"""Encode a dialogue script (.txt) to the 64tass source the dialogue banks include.

usage: tools/encode_dialogue.py SCRIPT.txt FONT.txt OUT.dialogue.txt

The script is the text tools/dialogue_md.py writes from the Markdown. In it:
  {CODE}    a control code, written out on a line of its own as it stands
            (DIALOGUE_NL, DIALOGUE_LOAD_PORTRAIT PortraitSigurd, ...)
  \\n       ends the line of text: \\n" and a line break
  [NAME]    one glyph named NAME in the font
  any other character is one glyph.
Runs of glyphs become .text "..." lines. The font (text/dialogue/DialogueFont.txt, or a
language's) lists the glyphs, tab-separated, a row of the font sheet a line; each 240
glyphs (30 lines) are a page, and a glyph on another page than the one in use is
preceded by DIALOGUE_FONT_n. The page in use carries over from one line of the script
to the next; it starts at 0. Nothing is escaped: a glyph can't be " or \\.

This follows Zane Avernathy's process_dialogue.py (FireEmblem5), which the build used
before, and gives the same output.
"""
import re, sys

GLYPHS_PER_PAGE = 256 - 16
GLYPHS_PER_LINE = 8
NEWLINE = re.compile(r'\\n')
CONTROL = re.compile(r'\{(.*?)\}')
NAMED = re.compile(r'\[.*?\]')


def read_font(path):
    """A font file -> {glyph: its page}."""
    pages = {}
    with open(path, encoding='utf-8') as f:
        for row, line in enumerate(f):
            for glyph in line.strip('\n').split('\t'):
                pages[glyph] = row * GLYPHS_PER_LINE // GLYPHS_PER_PAGE
    return pages


def encode(script, pages, where='script'):
    """A script's text -> its 64tass source. where names the script in errors."""
    out, page = [], 0
    lines = script.split('\n')
    if script.endswith('\n'):
        lines.pop()
    for n, line in enumerate(lines, 1):
        pos, quoted = 0, False
        while pos < len(line):
            if m := NEWLINE.match(line, pos):
                out.append('\\n"\n')
                quoted = False
            elif m := CONTROL.match(line, pos):
                out.append(('"\n' if quoted else '') + m.group(1) + '\n')
                quoted = False
            else:
                m = NAMED.match(line, pos)
                glyph = m.group() if m else line[pos]
                if glyph not in pages:
                    raise SystemExit(f'{where}:{n}:{pos + 1}: {glyph!r} is not in the font')
                if pages[glyph] != page:
                    page = pages[glyph]
                    out.append(('"\n' if quoted else '') + f'DIALOGUE_FONT_{page}\n')
                    quoted = False
                if not quoted:
                    out.append('.text "')
                    quoted = True
                out.append(glyph)
                pos += len(glyph)
                continue
            pos = m.end()
    return ''.join(out)


def encode_file(script_path, font, out_path):
    """Encode one script file; font is a path or read_font()'s dict."""
    pages = read_font(font) if isinstance(font, str) else font
    text = open(script_path, encoding='utf-8').read()
    open(out_path, 'w', encoding='utf-8').write(encode(text, pages, script_path))


def main():
    if len(sys.argv) != 4:
        raise SystemExit(__doc__)
    encode_file(*sys.argv[1:])


if __name__ == '__main__':
    main()
