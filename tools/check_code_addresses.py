#!/usr/bin/env python3
"""Check that a localized build keeps the jpn build's routines where they were.

usage: tools/check_code_addresses.py LANG

A hook in vanilla code must replace code of the same size (STATUS.md, "Rules
learned the hard way"): if it grows or shrinks, everything after it moves, and
raw pointers into the moved code (in tables, in other banks) break silently.
This compares the routine labels (rl*, rs* and their local labels) of the jpn
build (labels.txt) and the LANG build (.build/LANG/labels.txt) and fails if any
moved, except in the banks listed in MOVING_BANKS, where the localized build
moves code on purpose (text before it got shorter or moved out) and whose raw
pointers have been swept. A label only one build has (code in an `.if LANG`
branch) is not compared.

Build both first: python3 build.py, then python3 build.py --lang LANG (build.py
--lang LANG test does the second; it fails here if labels.txt is older than the
sources).
"""
import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# Banks whose code a localized build moves, and why. Any other bank's routines
# must stay at their jpn addresses.
MOVING_BANKS = {
    0x83: 'the name tables (aClassNames .. aCastleNames) hold 6-byte descriptors in place of Shift-JIS',
    0x8D: 'epilogue dialogue moved out to banks $50-$6F (stubs are shorter)',
    0x8E: 'event dialogue moved out to banks $50-$6F',
    0x8F: 'event dialogue moved out to banks $50-$6F',
    0x90: 'event and demo dialogue moved out to banks $50-$6F',
    0x91: "the dialogue engine's width and kerning tables are the language font's (shorter)",
    0x9D: 'event dialogue moved out to banks $50-$6F',
    0xB1: 'event dialogue moved out to banks $50-$6F',
    0xB2: 'event dialogue moved out to banks $50-$6F',
}

ROUTINE = re.compile(r'(rl|rs)[A-Z0-9]')


def load(path):
    out = {}
    for line in open(path, encoding='utf-8'):
        m = re.match(r'al ([0-9a-fA-F]+) \.(\S+)', line)
        if m:
            out[m.group(2)] = int(m.group(1), 16)
    return out


def newest_source():
    paths = [os.path.join(ROOT, 'build.asm')]
    for pattern in ('engine/**/*.asm', 'text/**/*.asm', 'data/**/*.asm', 'include/*.h', 'events/**/*.asm'):
        paths += glob.glob(os.path.join(ROOT, pattern), recursive=True)
    return max(os.path.getmtime(p) for p in paths)


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__.strip().split('\n\n')[1])
    lang = sys.argv[1]
    jpn_path = os.path.join(ROOT, 'labels.txt')
    loc_path = os.path.join(ROOT, '.build', lang, 'labels.txt')
    for p in (jpn_path, loc_path):
        if not os.path.exists(p):
            sys.exit(f'{os.path.relpath(p, ROOT)} is missing: build both (python3 build.py; python3 build.py --lang {lang})')
    if os.path.getmtime(jpn_path) < newest_source():
        sys.exit('labels.txt is older than the sources: run python3 build.py first')
    jpn, loc = load(jpn_path), load(loc_path)
    moved = sorted((jpn[k], k, loc[k]) for k in jpn
                   if ROUTINE.match(k) and k in loc and jpn[k] != loc[k]
                   and (jpn[k] >> 16) not in MOVING_BANKS)
    allowed = sum(1 for k in jpn if ROUTINE.match(k) and k in loc and jpn[k] != loc[k]
                  and (jpn[k] >> 16) in MOVING_BANKS)
    if moved:
        banks = sorted({a >> 16 for a, _, _ in moved})
        print(f'{len(moved)} routine label(s) moved in bank(s) {", ".join(f"${b:02X}" for b in banks)}, '
              f'which must keep the jpn layout (a hook changed the size of vanilla code?). First in each bank:')
        for b in banks:
            a, k, n = next(m for m in moved if m[0] >> 16 == b)
            print(f'  {k}: ${a:06X} in jpn, ${n:06X} in {lang} ({n - a:+d} bytes)')
        return 1
    print(f'OK: routines keep their jpn addresses outside banks '
          f'{", ".join(f"${b:02X}" for b in sorted(MOVING_BANKS))} ({allowed} moved there, as expected)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
