#!/usr/bin/env python3
"""Compile the Jugdral history (text/JugdralHistory.txt) into one dialogue file.

usage: tools/jugdral_history.py SRC FONT OUT [--width-root DIR [--limit PX]]

The chronology that scrolls after New Game (engine/save/jugdral_history.asm)
is 31 short dialogue scripts, one per line of the scroll, each reached through
a word pointer in aJugdralHistoryEntries. SRC holds them all, one line of the
file per line of the scroll:

    Text04     440 |大司教ガレに暗黒神が降臨　|

the line's label (aJugdralHistory<label>, Heading for the heading text), the
year the table shows beside it (blank for none), and the text between the
bars, so trailing blanks show. {DIALOGUE_EOF} is added. Lines starting with
';' and blank lines are ignored.

Each line is compiled on its own with tools/process_dialogue.py and FONT, so
each starts on font page 0, as the engine does, and OUT gets each line's label
followed by its code. The labels and years are checked against
aJugdralHistoryEntries: the years are the table's, and this file only shows
them.

--width-root DIR measures each line with DIR's dialogue font widths
(tools/dialogue_width.py) and fails if one is wider than --limit (default 160):
a line gets about 160 px of tiles, and text past that is overwritten by the
next line or spills into the background (see jugdral_history.asm). The
Japanese lines followed by an empty row run past it harmlessly, so the build
checks translations only.
"""
import argparse
import datetime
import os
import re
import runpy
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASM = os.path.join(ROOT, 'engine', 'save', 'jugdral_history.asm')
PREFIX = 'aJugdralHistory'
LINE = re.compile(r'^(\w+)[ \t]+(\d*)[ \t]*\|(.*)\|[ \t]*$')


def label_of(name):
    return PREFIX + ('HeadingText' if name == 'Heading' else name)


def table_years():
    """{label: year} for each text aJugdralHistoryEntries points to, in table order."""
    src = open(ASM, encoding='utf-8').read()
    body = src[src.index('aJugdralHistoryEntries ;'):]
    years = {}
    for row, year, ptr in re.findall(r'\.word\s+(\$[0-9A-F]+),\s*(\$[0-9A-F]+),\s*(\S+)', body):
        if ptr.startswith('<>' + PREFIX):
            years[ptr[2:]] = int(year[1:], 16)
        if row == '$FFFF':
            break
    return years


def read_source(path):
    """[(file line number, label, year or 0, text)]."""
    out = []
    for n, line in enumerate(open(path, encoding='utf-8'), 1):
        line = line.rstrip('\n')
        if not line.strip() or line.startswith(';'):
            continue
        m = LINE.match(line)
        if not m:
            sys.exit(f'{path}:{n}: expected "Label YEAR |text|"')
        name, year, text = m.groups()
        out.append((n, label_of(name), int(year or 0), text))
    return out


def check(path, entries):
    years = table_years()
    labels = [e[1] for e in entries]
    for n, label, year, _ in entries:
        if label not in years:
            sys.exit(f'{path}:{n}: aJugdralHistoryEntries has no {label}')
        if year != years[label]:
            sys.exit(f'{path}:{n}: {label} shows year {year or "(none)"}; '
                     f'aJugdralHistoryEntries has {years[label] or "(none)"}')
    missing = [l for l in years if l not in labels]
    if missing or len(set(labels)) != len(labels):
        sys.exit(f'{path}: each of the table\'s {len(years)} texts once '
                 f'(missing {missing}, repeated {sorted({l for l in labels if labels.count(l) > 1})})')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('src')
    ap.add_argument('font')
    ap.add_argument('out')
    ap.add_argument('--width-root')
    ap.add_argument('--limit', type=int, default=160)
    a = ap.parse_args()
    entries = read_source(a.src)
    check(a.src, entries)

    if a.width_root:
        sys.path.insert(0, os.path.join(ROOT, 'tools'))
        import dialogue_width
        font = dialogue_width.load_font(a.width_root)
        widths = dialogue_width.load_widths(a.width_root)

    rel = os.path.relpath(os.path.abspath(a.src), ROOT).replace(os.sep, '/')
    parts = [f'; Made by tools/jugdral_history.py from {rel} on {datetime.date.today().isoformat()}; do not edit.\n']
    too_wide = []
    with tempfile.TemporaryDirectory() as tmp:
        txt, asm = os.path.join(tmp, 'line.txt'), os.path.join(tmp, 'line.asm')
        for n, label, _, text in entries:
            with open(txt, 'w', encoding='utf-8') as f:
                f.write(text + '{DIALOGUE_EOF}')
            if a.width_root:
                for _, w, _, shown in dialogue_width.measure(txt, font, widths):
                    if w > a.limit:
                        too_wide.append(f'{a.src}:{n}: {w} px  {shown}')
            argv = sys.argv
            sys.argv = ['process_dialogue.py', txt, a.font, asm]
            try:
                runpy.run_path(os.path.join(ROOT, 'tools', 'process_dialogue.py'), run_name='__main__')
            finally:
                sys.argv = argv
            parts.append(f'\n{label}\n' + open(asm, encoding='utf-8').read())
    if too_wide:
        sys.exit('\n'.join(too_wide) + f'\n{len(too_wide)} line(s) wider than {a.limit} px '
                 '(a line of the Jugdral history gets about 160 px; see engine/save/jugdral_history.asm)')
    with open(a.out, 'w', encoding='utf-8') as f:
        f.write(''.join(parts))


if __name__ == '__main__':
    main()
