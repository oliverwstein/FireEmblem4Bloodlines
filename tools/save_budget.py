#!/usr/bin/env python3
"""How full a save slot can get: tools/save_budget.py

usage: tools/save_budget.py [--enemies N]   the report
       tools/save_budget.py --check         fail if the worst case grew past the baseline
       tools/save_budget.py --write-baseline
       tools/save_budget.py --self-test

A save slot (include/Save.h) is one bitstream from offset 0 that must end before
MagicNumber ($07BC: 15,840 bits). rsSaveSaveFileBody (engine/save/save.asm) writes it
in this order: the general data, the 7 faction headers, the player items, the chapter
locations, the chapter event data, then the units; it stops the game (brk) if the
stream reaches the checksum.

Every record's fields and their widths are read from save.asm's tables (an offset
and a width a field, or a width and a long address, to `.byte $FF`); the loop counts
from the save routines; the array lengths and RAM capacities from the headers
(64tass evaluates them). A change to any of them is counted.

The units are what varies. Each unit costs its deployment fields; a player unit
(static or dynamic) its personal, extended and inventory fields, a dynamic one (a
child) its ROM fields too, and a woman whose generation ID is 16 or more her lover
data (rlCheckIfCharacterHasFemaleGenerationID); an enemy or holy unit its own
personal fields. The worst case is the engine's limit: the 72 unit slots, of which
at most 24 player units (aUnitJoinOrder), the costliest ones a generation can field
(a child and the substitute who replaces it share a generation ID, so only one of
them counts), and enemies in the other slots (--enemies N for fewer). Real chapters
stay under it (the game would crash otherwise); the original game's worst case is
already at the budget, so new state per unit belongs elsewhere (Spare07F4, the
81 SAVE_SPARE_BITS for a little; an extension block in a larger SRAM for more).

Where this tree has a save extension (Bloodlines: mod/save_extension.h, a block per
slot in a 16 KB SRAM's second page), the report ends with how much of it is used.

--check compares the worst case with tools/save_budget.baseline: a change that makes
the worst case longer fails until --write-baseline records it, on purpose.
"""
import argparse
import csv
import os
import re
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import asmlib  # noqa: E402

SAVE_ASM = os.path.join(ROOT, 'engine', 'save', 'save.asm')
# Bloodlines: the save extension block in SRAM's second page, if this tree has one.
EXTENSION_H = 'mod/save_extension.h'
BASELINE = os.path.join(ROOT, 'tools', 'save_budget.baseline')

# Written by routines rather than tables (rsSaveGeneralSaveData; include/Save.h's
# table): (what, count, bits each).
GENERAL_EXTRAS = [
    ('aChapterTurncounts, bits 8-9 (rsSaveChapterTurncountsHigh)', 12, 2),
    ('the home castle flag ($0020 of wChapterFlags)', 1, 1),
    ('aUnitWinCounts (rsSaveUnitWinCounts)', 48, 12),
    ('aChapterTurncounts, low bytes (rsSaveChapterTurncountsLow)', 12, 8),
    ('aRNArray (rsSaveRNArray)', 56, 7),
    ('aUnitJoinOrder (rsSaveUnitJoinOrderData)', 24, 5),
]
UNIT_COUNT_BITS = 7              # rsSaveUnitData: the number of units
CHAPTER_EVENT_COUNT_BITS = 2     # rsSaveChapterEventData: the number of chapter structs
LOVER_DATA_FROM = 16             # rlCheckIfCharacterHasFemaleGenerationID: cmp #16


def routine(text, name):
    """The text of a routine or table in save.asm, from its label to the next one."""
    m = re.search(r'^ {6}' + name + r'\b.*$', text, re.M)
    if not m:
        sys.exit(f'save_budget: {name} not found in engine/save/save.asm')
    rest = text[m.end():]
    n = re.search(r'^ {6}[A-Za-z]\w*\s*;', rest, re.M)
    return rest[:n.start()] if n else rest


WIDTH = re.compile(r'^(\d+)(?:\s*\+\s*LoadAsByteFlag)?$')


def table_fields(text, name):
    """[(field, bits)] of a save table: `.byte OFFSET, WIDTH` pairs, or `.byte WIDTH`
    then `.long ADDRESS`, to `.byte $FF`."""
    fields, pending = [], None
    for line in routine(text, name).split('\n'):
        code = line.split(';', 1)[0].strip()
        if code == '.byte $FF':
            return fields
        if code.startswith('.byte'):
            parts = [p.strip() for p in code[5:].split(',')]
            if len(parts) == 2:
                m = WIDTH.match(parts[1])
                if not m:
                    sys.exit(f'save_budget: {name}: width {parts[1]!r} is not N or N + LoadAsByteFlag')
                fields.append((parts[0], int(m.group(1))))
            else:
                m = WIDTH.match(parts[0])
                if not m:
                    sys.exit(f'save_budget: {name}: width {parts[0]!r} is not N or N + LoadAsByteFlag')
                pending = int(m.group(1))
        elif code.startswith('.long') and pending is not None:
            fields.append((code[5:].strip(), pending))
            pending = None
    sys.exit(f'save_budget: {name} has no .byte $FF')


def evaluate(names, includes=()):
    """{expression: value} for 64tass expressions over the headers (include/fe4.h, then includes)."""
    with tempfile.TemporaryDirectory() as tmp:
        src = os.path.join(tmp, 'budget.asm')
        lines = ['.cpu "65816"', '.include "include/fe4.h"', *(f'.include "{i}"' for i in includes),
                 '* := 0', '.fill $10, 0']
        lines += [f'.warn format("BUDGET {i} %d", {e})' for i, e in enumerate(names)]
        open(src, 'w').write('\n'.join(lines) + '\n')
        r = subprocess.run(['64tass', *asmlib.ASFLAGS, '-I', ROOT, *asmlib.include_flags(), '-o',
                            os.path.join(tmp, 'out.bin'), src], cwd=ROOT, capture_output=True, text=True)
    out = {}
    for m in re.finditer(r'BUDGET (\d+) (-?\d+)', r.stdout + r.stderr):
        out[names[int(m.group(1))]] = int(m.group(2))
    missing = [e for e in names if e not in out]
    if missing:
        sys.exit(f'save_budget: 64tass did not evaluate {missing}:\n{r.stdout}{r.stderr}'[:2000])
    return out


def player_item_number(name):
    """A player item's number, as tools/csv_asm.py numbers PlayerItemTable.csv's rows."""
    rows = list(csv.reader(open(os.path.join(ROOT, 'data', 'item', 'PlayerItemTable.csv'), encoding='utf-8')))
    parts = rows[0][0].split()
    start = int(parts[1]) if len(parts) > 1 else 0
    return start + [r[0].strip() for r in rows[1:] if r].index(name)


def brept(header, block):
    """The entry count of `.brept N` in a WRAM block (or on its own line)."""
    text = open(os.path.join(ROOT, 'include', 'wram', header), encoding='utf-8').read()
    m = re.search(r'^\s*' + block + r'\b(.*)$', text, re.M)
    if not m:
        sys.exit(f'save_budget: {block} not found in include/wram/{header}')
    n = re.search(r'\.brept\s+(\d+)', text[m.start():])
    return int(n.group(1))


def characters():
    """[(name, type, generation ID)] of the playable characters, in ID order, split
    into the two generations (the second starts where a generation ID repeats)."""
    rows = list(csv.reader(open(os.path.join(ROOT, 'data', 'character', 'CharacterData.csv'), encoding='utf-8')))
    head = rows[0]
    t, g = head.index('Type'), head.index('GenerationID')
    by_name = {(r[0] or r[1] or r[2]).strip(): r for r in rows[1:] if r}
    playable = [r[0].strip() for r in list(csv.reader(open(os.path.join(
        ROOT, 'data', 'character', 'PlayableCharacterTables.csv'), encoding='utf-8')))[1:] if r]
    gens, seen = [[]], set()
    for name in playable:
        r = by_name[name]
        gid = int(r[g].replace('$', '0x'), 0)
        if gid in seen and len(gens) == 1:
            gens.append([])
            seen = set()
        seen.add(gid)
        gens[-1].append((name, r[t], gid))
    return gens


def measure(enemies=None):
    text = open(SAVE_ASM, encoding='utf-8').read()
    f = lambda name: sum(b for _, b in table_fields(text, name))

    factions = int(re.search(r'cmp #(\d+)', routine(text, 'rsSaveFactionHeaderRAMData')).group(1))
    item_last = int(re.search(r'cmp #(\d+) \+ 1', routine(text, 'rsSaveItemRAMData')).group(1))
    ev = evaluate(['len(aChapterLocationRAMData)', 'len(aChapterLocationMoneyRewards)',
                   'len(aPermanentEventFlags)', 'SAVE_SPARE_BITS', 'structSaveDataEntry.MagicNumber'])
    items = item_last - player_item_number('PI_IronSword1') + 1
    budget = ev['structSaveDataEntry.MagicNumber'] * 8
    chapter_structs = min(brept('Bank7E.h', 'aChapterEventRAMData'), 2 ** CHAPTER_EVENT_COUNT_BITS - 1)

    general = f('aSaveGeneralData') + sum(n * b for _, n, b in GENERAL_EXTRAS[:-1]) \
        + GENERAL_EXTRAS[-1][1] * GENERAL_EXTRAS[-1][2] + f('aSaveUnitJoinOrderData')
    parts = [
        ('General data', f'{f("aSaveGeneralData")} (aSaveGeneralData, {ev["SAVE_SPARE_BITS"]} of them spare)'
         f' + {general - f("aSaveGeneralData")} (turn counts, win counts, RN array, join order, windows)', general),
        ('Faction headers', f'{factions} x {f("sSaveFactionHeaderData")}', factions * f('sSaveFactionHeaderData')),
        ('Player items', f'{items} x {f("aSaveItemRAMData")}', items * f('aSaveItemRAMData')),
        ('Chapter locations', f'{ev["len(aChapterLocationRAMData)"]} x 8 + '
         f'{ev["len(aChapterLocationMoneyRewards)"] // 2} x 14',
         ev['len(aChapterLocationRAMData)'] * 8 + ev['len(aChapterLocationMoneyRewards)'] // 2 * 14),
        ('Chapter event data', f'{ev["len(aPermanentEventFlags)"]} x 8 + {CHAPTER_EVENT_COUNT_BITS} + '
         f'{chapter_structs} x {f("aSaveChapterEventData")}',
         ev['len(aPermanentEventFlags)'] * 8 + CHAPTER_EVENT_COUNT_BITS + chapter_structs * f('aSaveChapterEventData')),
        ('Unit count', '', UNIT_COUNT_BITS),
    ]
    fixed = sum(b for *_, b in parts)

    deploy = f('aSaveCharacterDeploymentData')
    player = deploy + f('aSaveStaticDynamicPersonalCharacterData') + f('aSaveStaticDynamicExtendedCharacterData') \
        + f('aSaveCharacterInventoryData')
    rom, lover = f('aSaveDynamicCharacterROMData'), f('aSaveFemaleCharacterLoverData')
    enemy = deploy + f('aSaveHolyEnemyPersonalCharacterData')
    slots = brept('Bank7E.h', 'aUnitRAMPointers')
    players_max = brept('Bank7E.h', 'aUnitJoinOrder')
    costs = {'per unit': {'static': player, 'dynamic': player + rom, 'lover data': lover, 'enemy or holy': enemy}}

    def cost(kind, gid):
        return player + (rom if kind == 'UnitTypeDynamic' else 0) + (lover if gid >= LOVER_DATA_FROM else 0)

    worst = []
    for n, gen in enumerate(characters(), 1):
        by_gid = {}
        for name, kind, gid in gen:
            by_gid.setdefault(gid, []).append((cost(kind, gid), name, kind))
        chosen = []
        for gid, chars in by_gid.items():
            dyn = [c for c in chars if c[2] == 'UnitTypeDynamic']
            sta = [c for c in chars if c[2] != 'UnitTypeDynamic']
            # A child and the substitute who replaces it share a generation ID.
            chosen += max((dyn, sta), key=lambda cs: sum(c[0] for c in cs)) if dyn and sta else chars
        chosen = sorted(chosen, reverse=True)[:players_max]
        foes = slots - len(chosen) if enemies is None else enemies
        total = fixed + sum(c[0] for c in chosen) + foes * enemy
        worst.append((n, len(chosen), sum(1 for c in chosen if c[0] >= player + lover), foes, total))
    return budget, parts, fixed, costs, worst


def report(enemies=None):
    budget, parts, fixed, costs, worst = measure(enemies)
    print(f'Save slot: {budget:,} bits ({budget // 8:,} bytes before MagicNumber)\n')
    for name, how, bits in parts:
        print(f'  {name:20} {bits:6,}  {how}')
    print(f'  {"Fixed":20} {fixed:6,}  ({budget - fixed:,} left for the units)\n')
    c = costs['per unit']
    print(f'Per unit: a static player unit {c["static"]}, a dynamic one (a child) {c["dynamic"]}, '
          f'{c["lover data"]} more for a woman with lover data; an enemy or holy unit {c["enemy or holy"]}.\n')
    print('Worst case (the engine\'s limits):')
    for gen, players, lovers, foes, total in worst:
        print(f'  Generation {gen}: {players} player units ({lovers} with lover data) + {foes} enemies: '
              f'{total:,} bits, {budget - total:+,} to spare')
    ext = extension()
    if ext:
        used, size = ext
        print(f'\nSave extension ({EXTENSION_H}): structModSaveData uses {used:,} of the {size:,} bytes '
              f'of aModSaveData ({size - used:,} free), copied to and from a block per slot in SRAM\'s second page.')
    return budget, worst


def extension():
    """(bytes used, bytes kept) of the save extension's data, or None without one."""
    if not os.path.exists(os.path.join(ROOT, EXTENSION_H)):
        return None
    v = evaluate(['size(structModSaveData)', 'MOD_SAVE_DATA_SIZE'], includes=[EXTENSION_H])
    return v['size(structModSaveData)'], v['MOD_SAVE_DATA_SIZE']


def self_test():
    text = '''      aT ; 91/0000

        .byte 0, 7
        .byte 2, 8 + LoadAsByteFlag
        .byte $FF

      aL ; 91/0010

        .byte 9
        .long aSave.wX
        .byte 5 + LoadAsByteFlag
        .long aSave.wY
        .byte $FF

      rsNext ; 91/0020
'''
    assert table_fields(text, 'aT') == [('0', 7), ('2', 8)]
    assert table_fields(text, 'aL') == [('aSave.wX', 9), ('aSave.wY', 5)]
    budget, parts, fixed, costs, worst = measure()
    assert parts[0][2] == 1478, f'general data {parts[0][2]}, not the 1,478 bits include/Save.h lists'
    assert budget == 0x07BC * 8
    print('save_budget self-test passed')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--enemies', type=int, help='enemy units in the worst case (default: every other slot)')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--write-baseline', action='store_true')
    ap.add_argument('--self-test', action='store_true')
    args = ap.parse_args()
    if args.self_test:
        return self_test()
    budget, worst = report(args.enemies)
    longest = max(total for *_, total in worst)
    if args.write_baseline:
        with open(BASELINE, 'w', encoding='utf-8') as fh:
            fh.write('# The longest worst-case save stream, in bits (tools/save_budget.py --write-baseline).\n'
                     '# build.py test fails if it grows; rewrite this only for a change made on purpose.\n'
                     f'{longest}\n')
        print(f'\nWrote {os.path.relpath(BASELINE, ROOT)}: {longest:,}')
    elif args.check:
        lines = [l for l in open(BASELINE, encoding='utf-8') if l.strip() and not l.startswith('#')]
        base = int(lines[0])
        if longest > base:
            print(f'\nThe worst case grew from {base:,} to {longest:,} bits (budget {budget:,}): '
                  'make room elsewhere, or record it with --write-baseline', file=sys.stderr)
            return 1
        print(f'\nOK: worst case {longest:,} bits, not past the baseline ({base:,}).')
    return 0


if __name__ == '__main__':
    sys.exit(main())
