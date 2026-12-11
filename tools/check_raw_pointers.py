#!/usr/bin/env python3
"""Find 16-bit pointers written as numbers in engine/: they break when code moves.

usage: tools/check_raw_pointers.py [--labels FILE]

Two checks over engine/**/*.asm, against labels.txt (a jpn build's; build.py
writes it) and the `; BB/AAAA` address comments:

- words: a `.word $XXXX` (or `.addr`) in a bank whose value is a label's
  address in that bank is a pointer: write it `<>Label`. Allowed values are
  listed in WORD_ALLOWED with why, and whole tables in TABLE_ALLOWED (tilemap entries and colours that happen to
  equal an address).
- near: an `lda/ldx/ldy #$XXXX` within $200 bytes of the code it is in, followed
  within 16 lines by a store into aHDMASystem.aOffset or a call to
  rlPushToOAMBuffer, is a pointer to a nearby HDMA table or sprite: write it
  `<>Label`. Loads that set up a WRAM pointer ($7E/$7F bank) are left alone.

From Bloodlines' tests/static/test_static_guards.py. Exits 1 on a finding.
"""
import argparse
import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# Same-bank .word literals that equal a label but are not pointers: (file, value) -> why.
WORD_ALLOWED = {
    ('engine/events/event_commands.asm', 0xA107): 'aEventSimpleMapMenuFrameTiles: tilemap entry',
    ('engine/menus/status_screen/open.asm', 0xE512): 'status screen COLDATA gradient',
    ('engine/demo/opening.asm', 0x8008): 'aDemoScene08Sprites: map sprite + flags',
    ('engine/map/windows.asm', 0xE362): 'aUnitWindowPointerTiles: tilemap entry',
    ('engine/debug/debug_menu.asm', 0xAD82): 'aDebugSpecialSkillsTextUnused: Shift-JIS text bytes',
}

# Tables of .word values that are never pointers: (file, label) -> what they are.
# Their values meet code labels by chance, and other ones whenever the code moves.
TABLE_ALLOWED = {
    ('engine/save/jugdral_history.asm', 'aJugdralHistoryBG2Rows'): 'BG2 tilemap entries',
}
TOP_LABEL = re.compile(r'^ {6}([A-Za-z]\w*)\b')

ADDR_COMMENT = re.compile(r';\s*([0-9A-Fa-f]{2})/([0-9A-Fa-f]{4})\b')
LABEL_COMMENT = re.compile(r'^\s*((?:rl|rs|a|proc)\w+)\s*;\s*([0-9A-Fa-f]{2})/([0-9A-Fa-f]{4})\b', re.M)
WORD_LINE = re.compile(r'^\s*\.(?:word|addr)\s+(.+)$')
LITERAL = re.compile(r'\$([89A-Fa-f][0-9A-Fa-f]{3})')
IMMEDIATE = re.compile(r'\b(ld[axy])\s+#\$([89A-Fa-f][0-9A-Fa-f]{3})\b')
WRAM_SETUP = re.compile(r'#\$7[EF]00|sta\s+\$CD|lda\s+#\$7[EF]\b')


def load_labels(path):
    """{address: [names]} for the ROM labels in a VICE labels file ($80-$BF)."""
    out = {}
    for line in open(path, encoding='utf-8'):
        m = re.match(r'al\s+([0-9A-Fa-f]+)\s+\.(\S+)', line)
        if m and ':' not in m.group(2):
            addr = int(m.group(1), 16)
            if 0x800000 <= addr <= 0xBFFFFF:
                out.setdefault(addr, []).append(m.group(2))
    return out


def engine_files():
    return sorted(glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True))


def check_words(by_addr):
    # A label's address is also what its `name ; BB/AAAA` comment says (the
    # original address), so a number copied from the original is caught too.
    by_addr = {a: list(n) for a, n in by_addr.items()}
    for path in engine_files():
        for m in LABEL_COMMENT.finditer(open(path, encoding='utf-8', errors='replace').read()):
            addr = ((int(m.group(2), 16) | 0x80) << 16) | int(m.group(3), 16)
            by_addr.setdefault(addr, []).append(m.group(1))
    hits = []
    for path in engine_files():
        rel = os.path.relpath(path, ROOT).replace(os.sep, '/')
        bank = None
        table = None
        for n, line in enumerate(open(path, encoding='utf-8', errors='replace'), 1):
            cm = ADDR_COMMENT.search(line)
            if cm:
                bank = int(cm.group(1), 16) | 0x80
            tm = TOP_LABEL.match(line)
            if tm and not line.strip().startswith('.'):
                table = tm.group(1)
            m = WORD_LINE.match(line.split(';', 1)[0])
            if not m or bank is None or (rel, table) in TABLE_ALLOWED:
                continue
            for tok in m.group(1).split(','):
                lm = LITERAL.fullmatch(tok.strip())
                if not lm:
                    continue
                val = int(lm.group(1), 16)
                # $8000 is every bank's first byte (and a common bit or sentinel).
                if val == 0x8000 or (rel, val) in WORD_ALLOWED:
                    continue
                names = by_addr.get((bank << 16) | val)
                if names:
                    hits.append(f'{rel}:{n}: .word ${val:04X} is {bank:02X}/{val:04X} {names[0]}: write <>{names[0]}')
    return hits


def check_near():
    hits = []
    for path in engine_files():
        rel = os.path.relpath(path, ROOT).replace(os.sep, '/')
        lines = open(path, encoding='utf-8', errors='replace').read().splitlines()
        here = None
        for i, line in enumerate(lines):
            cm = ADDR_COMMENT.search(line)
            if cm and int(cm.group(2), 16) >= 0x8000:
                here = int(cm.group(2), 16)
            code = line.split(';', 1)[0]
            m = IMMEDIATE.search(code)
            if not m or here is None:
                continue
            val = int(m.group(2), 16)
            if val >= 0xFC00 or val in (0x8000, 0x8B88) or (val & 0xFF) == 0:
                continue
            if abs(val - here) > 0x200:
                continue
            window = '\n'.join(lines[i:i + 16])
            if WRAM_SETUP.search(window):
                continue
            if 'sta aHDMASystem.aOffset' in window or 'jsl rlPushToOAMBuffer' in window:
                hits.append(f'{rel}:{i + 1}: {code.strip()}: a nearby HDMA table or sprite? write <>Label')
    return hits


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--labels', default=os.path.join(ROOT, 'labels.txt'))
    args = ap.parse_args()
    if not os.path.exists(args.labels):
        sys.exit(f'Missing {args.labels}: run build.py first')
    hits = check_words(load_labels(args.labels)) + check_near()
    for h in hits:
        print(h)
    if hits:
        print(f'{len(hits)} raw pointer(s)', file=sys.stderr)
        return 1
    print('OK: no raw same-bank .word pointers or nearby HDMA/sprite pointers')
    return 0


if __name__ == '__main__':
    sys.exit(main())
