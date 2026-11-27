#!/usr/bin/env python3
"""List every menu text field: where the engine draws menu text, what, and how wide.

usage: tools/menu_fields.py [--out docs/MENU_FIELDS.md] [--unresolved]

Finds each call of a menu text drawer (DRAWERS) in engine/**/*.asm and reads
the code before it, back to the previous drawer call or the routine's start:

  - the string, from what was stored to lR18: an immediate label
    (`lda #<>aLabel` ... `sta lR18`) is fixed text, resolved through the
    label's `.text strName` to text/menutext/strings/*.asm; a call of a name
    getter (GETTERS) is a variable name from one of the name tables in
    text/menutext/; anything else (a table read, a pointer passed in) is
    "computed" and needs a look by hand (--unresolved lists those);
  - the position, from the last `ldx #$RRCC`: row RR, column CC of the
    tilemap the drawer writes (BG3, or the current map menu's own tilemap);
    a non-immediate X is a computed position (a list row, a loop);
  - the palette/tile base, from the last `lda #$xxxx` stored to
    aCurrentTilemapInfo.

Kinds (docs/MENU_TEXT_DESIGN.md): "fixed" text is drawn alone at its
position; "chosen" text is one of several fixed strings drawn at the same
position of the same file (option values, help lines); "variable" is a
name; "computed" is unresolved. Widths are in tiles of the Japanese (one
tile a character; a name field: the longest name in its table); the
English estimate is 2 rows x ceil(1.5 x width) tiles.

Writes a Markdown table (generated; do not edit) with a per-file summary.
"""
import argparse
import collections
import datetime
import glob
import math
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

DRAWERS = ('rlDrawMenuTextLine', 'rlDrawMapMenuTextLine', 'rlDrawTwoMapMenuTextLines')

# name getter -> the name table its pointer is in
GETTERS = {
    'rlGetSelectedUnitNamePointer': 'CharacterNames',
    'rlGetCharacterNamePointer': 'CharacterNames',
    'rlGetSelectedUnitClassNamePointer': 'ClassNames',
    'rlGetClassNamePointer': 'ClassNames',
    'rlGetItemNamePointer': 'ItemNames',
    'rlGetItemNamePointerByItemID': 'ItemNames',
    'rlGetFactionSlotNamePointer': 'FactionNames',
    'rlGetSelectedUnitFactionNamePointer': 'FactionNames',
    'rlGetTerrainNamePointer': 'TerrainNames',
    'rlGetEventLocationEntryCastleName': 'CastleNames',
    'rlGetItemDescriptionPointer': 'ItemDescriptions',
}

# Strings files that hold the texts a wrapper or handler table may draw (for the width).
WRAPPER_STRINGS = {
    'rlDrawMenuOptions': ['UnitMenu', 'MainMapMenu'],
    'rsDrawAuguryTopics': ['CastleAugury'],
    'rsDrawArenaChoice': ['Arena'],
    'rlProcMapTextBoxDraw': ['MapBattle'],
    'aCastleUnitCommandNameHandlers': ['CastleCourtyard'],
}
# Routines whose drawer call draws a string their caller chose, by what it is.
WRAPPERS = {
    'rlDrawMenuOptions': ('chosen', 'the option names of the current list (unit menu, main map menu, ...)'),
    'rlDrawItemDescription': ('variable', 'ItemDescriptions (8 characters a line, through $7E8BF6)'),
    'rlSkillWindowDrawHolderNames': ('variable', 'CharacterNames (the skill\'s holders, or a fixed "none" text)'),
    'rsDrawAuguryTopics': ('chosen', 'augury topic texts (`aAuguryTopicTextHandlers`)'),
    'rsDrawArenaChoice': ('chosen', 'arena choice texts'),
    'rlProcMapTextBoxDraw': ('chosen', 'map battle text box messages (`lMapBattleTextBoxText1`)'),
}
# Fields read by hand: (file, routine) -> (kind, what, name table or None).
OVERRIDES = {
    ('engine/map/popups.asm', 'rlProcItemPopUpInit'): ('variable', 'ItemNames (the item received, pointer at $000571)', 'ItemNames'),
}
# The drawers' own bodies: their callers are the fields.
INTERNAL = {'rlDrawMapMenuTextLine', 'rlDrawTwoMapMenuTextLines'}
ENGLISH_WIDTH = 1.5

ROUTINE = re.compile(r'^      ((?:rl|rs|proc|a)\w+)\s*(?:;.*)?$')
LDA_IMM_LABEL = re.compile(r'^\s*lda #<>(\w+)')
LDA_IMM_BANK = re.compile(r'^\s*lda #\(`(\w+)\)')
LDA_IMM = re.compile(r'^\s*lda #\$([0-9A-Fa-f]{4})\b')
LDX = re.compile(r'^\s*ldx (#?)(\S+)')
STA = re.compile(r'^\s*sta (\w+)')
JSL = re.compile(r'^\s*js[lr] (\w+)')
LDA_ANY = re.compile(r'^\s*lda (?:@l )?(\S+)')
JSR_TABLE = re.compile(r'^\s*jsr \((\w+),x\)')


def name_table_widths():
    widths = {}
    for f in glob.glob(os.path.join(ROOT, 'text', 'menutext', '*.asm')):
        n = os.path.basename(f)[:-4]
        lens = [len(m.replace('\\n', '').replace('　', ' ').rstrip())
                for m in re.findall(r'\.text "((?:[^"]|"")*)"', open(f, encoding='utf-8').read())]
        if lens:
            widths[n] = max(lens)
    return widths


def string_constants():
    consts = {}
    for f in glob.glob(os.path.join(ROOT, 'text', 'menutext', 'strings', '*.asm')):
        for n, t in re.findall(r'^(str\w+) = "((?:[^"]|"")*)"', open(f, encoding='utf-8').read(), re.M):
            consts[n] = (t, os.path.basename(f)[:-4])
    return consts


def label_texts(consts):
    """label -> (Japanese text, strings file), for labels followed by .text strX."""
    out = {}
    for f in glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True):
        label = None
        for line in open(f, encoding='utf-8'):
            m = ROUTINE.match(line)
            if m:
                label = m.group(1)
                continue
            m = re.match(r'^\s*\.text (str\w+)', line)
            if m and label and m.group(1) in consts and label not in out:
                out[label] = consts[m.group(1)]
    return out


def string_tables(texts):
    """table label -> [texts] for tables of .word <>aX / .long aX entries."""
    out = {}
    for f in glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True):
        cur, entries = None, []
        for line in open(f, encoding='utf-8'):
            m = ROUTINE.match(line)
            if m:
                if cur and entries:
                    out[cur] = entries
                cur, entries = m.group(1), []
                continue
            m = re.match(r'^\s*\.(?:word|long)\s+(?:<>)?(\w+)\s*(?:;.*)?$', line)
            if m and cur:
                if m.group(1) in texts:
                    entries.append(texts[m.group(1)][0])
                continue
            if line.strip() and not line.strip().startswith(';') and cur and entries:
                out[cur] = entries
                cur, entries = None, []
        if cur and entries:
            out[cur] = entries
    return out


def strings_width(consts, files):
    """The widest string in some strings files (None without files)."""
    if not files:
        return None
    ws = [jp_width(t) for t, f in consts.values() if f in files]
    return max(ws) if ws else None


def jp_width(text):
    return len(text.replace('\\n', '').rstrip('　 '))


def scan():
    consts = string_constants()
    texts = label_texts(consts)
    tables = name_table_widths()
    str_tables = string_tables(texts)
    fields = []
    for f in sorted(glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True)):
        rel = os.path.relpath(f, ROOT)
        if '/debug/' in rel:
            continue
        lines = open(f, encoding='utf-8').read().split('\n')
        routine = '?'
        block_start = 0
        carry = None   # lR18 as the last drawer call left it (the drawers don't change it)
        for i, line in enumerate(lines):
            m = ROUTINE.match(line)
            if m and m.group(1).startswith(('rl', 'rs', 'proc')):
                routine = m.group(1)
                block_start = i
                carry = None
            m = JSL.match(line)
            if not m:
                continue
            if m.group(1) not in DRAWERS:
                if m.group(1) in DRAWERS:
                    block_start = i
                continue
            if routine in INTERNAL:
                block_start = i
                continue
            block = lines[block_start:i]
            # What lR18 and lRoutineVariable hold: ('label', name) / ('getter', name) / ('mem', operand)
            regs = {'lR18': carry} if carry else {}
            x = None
            tile_info = None
            acc = None
            for b in block:
                if (mm := LDA_IMM_LABEL.match(b)):
                    acc = ('label', mm.group(1))
                elif LDA_IMM_BANK.match(b):
                    pass
                elif (mm := LDA_IMM.match(b)):
                    acc = ('imm', int(mm.group(1), 16))
                elif (mm := LDA_ANY.match(b)):
                    op = mm.group(1)
                    acc = regs.get('lRoutineVariable', ('mem', op)) if op.startswith('lRoutineVariable') else ('mem', op)
                if (mm := STA.match(b)) and acc:
                    if mm.group(1) in ('lR18', 'lRoutineVariable') and acc[0] != 'imm':
                        regs[mm.group(1)] = acc
                    elif mm.group(1) == 'aCurrentTilemapInfo' and acc[0] == 'imm':
                        tile_info = acc[1]
                if (mm := LDX.match(b)):
                    x = (mm.group(2) if mm.group(1) else None)
                if (mm := JSR_TABLE.match(b)):
                    regs['lRoutineVariable'] = ('handlers', mm.group(1))
                if (mm := JSL.match(b)) and mm.group(1) in GETTERS:
                    regs['lRoutineVariable'] = ('getter', mm.group(1))
                    regs['lR18'] = ('getter', mm.group(1))
            src = regs.get('lR18')
            label = src[1] if src and src[0] == 'label' else None
            getter = src[1] if src and src[0] == 'getter' else None
            mem = src[1] if src and src[0] == 'mem' else None
            handlers = src[1] if src and src[0] == 'handlers' else None
            pos = None
            if x and re.fullmatch(r'\$[0-9A-Fa-f]{4}', x):
                v = int(x[1:], 16)
                pos = (v >> 8, v & 0xFF)
            tbl = re.match(r'(\w+),[xy]$', mem) if mem else None
            if label and label in texts:
                text, sfile = texts[label]
                kind, what, width = 'fixed', f'`{label}` "{text.replace(chr(92) + "n", "")}"', jp_width(text)
            elif label:
                kind, what, width = 'computed', f'`{label}`', None
            elif getter:
                kind, what, width = 'variable', f'{GETTERS[getter]} (`{getter}`)', tables.get(GETTERS[getter])
            elif tbl and tbl.group(1) in str_tables:
                ts = str_tables[tbl.group(1)]
                kind, what, width = 'chosen', f'one of {len(ts)} in `{tbl.group(1)}`', max(jp_width(t) for t in ts)
            elif (rel, routine) in OVERRIDES:
                kind, what, t = OVERRIDES[(rel, routine)]
                width = tables.get(t) if t else None
            elif handlers:
                kind, what = 'chosen', f'set by one of `{handlers}`'
                width = strings_width(consts, WRAPPER_STRINGS.get(handlers))
            elif routine in WRAPPERS:
                kind, what = WRAPPERS[routine]
                width = strings_width(consts, WRAPPER_STRINGS.get(routine))
            else:
                kind, what, width = 'computed', f'from `{mem}`' if mem else 'passed in', None
            carry = src
            fields.append({'file': rel, 'line': i + 1, 'routine': routine, 'drawer': m.group(1),
                           'pos': pos, 'kind': kind, 'what': what, 'width': width,
                           'label': label, 'tile_info': tile_info})
            block_start = i
    # fixed strings sharing a position in a file are chosen at run time
    by_pos = collections.defaultdict(set)
    for fd in fields:
        if fd['kind'] == 'fixed' and fd['pos']:
            by_pos[(fd['file'], fd['drawer'], fd['pos'])].add(fd['label'])
    for fd in fields:
        if fd['kind'] == 'fixed' and fd['pos'] and len(by_pos[(fd['file'], fd['drawer'], fd['pos'])]) > 1:
            fd['kind'] = 'chosen'
    return fields


def english_tiles(width):
    return 2 * math.ceil(ENGLISH_WIDTH * width) if width else None


def write(fields, out):
    today = datetime.date.today().isoformat()
    lines = [f'<!-- Made by tools/menu_fields.py from engine/**/*.asm and text/menutext/ on {today}; do not edit. -->',
             '', '# Menu text fields', '',
             'Every call of a menu text drawer outside the debug menu, read by `tools/menu_fields.py` '
             '(how it reads the code, and the kinds, are in its docstring; the design they feed is '
             '[MENU_TEXT_DESIGN.md](MENU_TEXT_DESIGN.md)). Position is row, column (hex) in the tilemap the drawer writes; '
             '"JP" is the width in tiles of the Japanese; "EN est." is 2 rows x ceil(1.5 x JP) tiles.', '',
             '## By file', '',
             '| File | Fields | fixed | chosen | variable | computed | EN est. tiles (chosen + variable) |',
             '|---|---|---|---|---|---|---|']
    by_file = collections.OrderedDict()
    for fd in fields:
        by_file.setdefault(fd['file'], []).append(fd)
    tot = collections.Counter()
    for f, fs in by_file.items():
        c = collections.Counter(fd['kind'] for fd in fs)
        est = sum(english_tiles(fd['width']) or 0 for fd in fs if fd['kind'] in ('chosen', 'variable'))
        tot.update(c)
        lines.append(f'| `{f[len("engine/"):]}` | {len(fs)} | {c["fixed"]} | {c["chosen"]} | {c["variable"]} | {c["computed"]} | {est} |')
    lines.append(f'| **all** | {sum(tot.values())} | {tot["fixed"]} | {tot["chosen"]} | {tot["variable"]} | {tot["computed"]} | |')
    lines += ['', 'The tile estimate counts each call once; a list draws its row field once per row, so a list file\'s real need is its row fields times its visible rows ([MENU_TEXT_DESIGN.md](MENU_TEXT_DESIGN.md) has the measured totals per screen).', '',
              '## Fields', '',
              '| File | Line | Routine | Drawer | Position | Kind | Text | JP | EN est. |',
              '|---|---|---|---|---|---|---|---|---|']
    for fd in fields:
        pos = f'{fd["pos"][0]:02X}, {fd["pos"][1]:02X}' if fd['pos'] else 'computed'
        drawer = fd['drawer'].replace('rlDraw', '').replace('TextLine', '')
        lines.append(f'| `{fd["file"][len("engine/"):]}` | {fd["line"]} | `{fd["routine"]}` | {drawer} | {pos} | {fd["kind"]} | '
                     f'{fd["what"].replace("|", "/")} | {fd["width"] if fd["width"] is not None else ""} | '
                     f'{english_tiles(fd["width"]) or ""} |')
    with open(out, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--out', default=os.path.join(ROOT, 'docs', 'MENU_FIELDS.md'))
    ap.add_argument('--unresolved', action='store_true', help='list the computed fields')
    args = ap.parse_args()
    fields = scan()
    c = collections.Counter(fd['kind'] for fd in fields)
    print(f'{len(fields)} fields: ' + ', '.join(f'{k} {v}' for k, v in sorted(c.items())))
    if args.unresolved:
        for fd in fields:
            if fd['kind'] == 'computed':
                print(f'{fd["file"]}:{fd["line"]} {fd["routine"]} {fd["what"]} pos={fd["pos"]}')
        return 0
    write(fields, args.out)
    print(f'wrote {os.path.relpath(args.out, ROOT)}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
