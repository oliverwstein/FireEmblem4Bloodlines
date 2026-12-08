#!/usr/bin/env python3
"""Check that the tables indexed by a character, class or item ID are in ID order.

usage: tools/check_tables.py [--self-test]

The game reads these tables by ID (row = ID + a constant), but each CSV names its rows
itself: a row put in the wrong place, or rows rotated (as the dialogue names of
Iucharba, Scathach and Febail once were), still assembles and reads the wrong entry.
Each row that names an ID (its first column, less the table's prefix and suffix)
must sit at that ID plus the table's constant. Rows that name no ID (Unused…, the
dialogue-only portraits) are not checked.

The IDs are read as tools/gen_offsets.py numbers them: characters are the rows of
data/character/CharacterData.csv from 1, classes those of data/class/ClassData.csv
from 0, items those of data/item/ItemData.csv from 0. Weapon and movement types are
the WeaponType… and MovementType… constants (include/Items.h, include/Classes.h).
"""
import csv, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from gen_offsets import read_csv_names

# table: (kind, prefix, suffix, row value - ID)
INDEXED = {
    'data/dialogue/DialogueCharacterNames.csv':     ('character', '', '', -1),
    'data/offset/CharacterNameOffsets.csv':         ('character', '', 'Name', -1),
    'data/character/Gen1PlayerDeathQuoteTable.csv': ('character', '', 'DeathQuote', -1),
    'data/character/PortraitDataIDs.csv':           ('character', 'Portrait', '', 0),
    'data/character/ChildrenData.csv':              ('character', '', '', -16),   # the mothers
    'data/character/Gen1LoveBases.csv':             ('character', '', '', -16),
    'data/character/Gen1LoveGrowths.csv':           ('character', '', '', -16),
    'data/character/LoverHomeCastleFlags.csv':      ('character', '', '', -1),
    'data/dialogue/LoverHomeCastleArrivalLines.csv': ('character', '', '', -1),
    'data/dialogue/LoverHomeCastleReplyLines.csv':  ('character', '', '', -1),
    'data/dialogue/DialogueClassNames.csv':         ('class', '', '', 0),
    'data/class/ClassPortraitDataIDs.csv':          ('class', 'ClassPortrait', '', 0),
    'data/offset/ClassNameOffsets.csv':             ('class', '', 'ClassName', 0),
    'data/dialogue/DialogueItemNames.csv':          ('item', '', '', 0),
    'data/offset/ItemNameOffsets.csv':              ('item', '', 'Name', 0),
    'data/offset/ItemDescriptionOffsets.csv':       ('item', '', 'Description', 0),
    'data/item/BrokenWeaponData.csv':               ('weapon type', '', '', 0),
    'data/terrain/MovementCost.csv':                ('movement type', '', '', 0),
}


def ids():
    def number(rel, cols, start):
        return {n: start + i for i, n in enumerate(read_csv_names(rel, multi_name_cols=cols))}
    def constants(rel, prefix):
        text = open(os.path.join(ROOT, rel), encoding='utf-8').read()
        return {m.group(1): int(m.group(2)) for m in
                re.finditer(r'^\s*(' + prefix + r'\w+)\s*=\s*(\d+)\s*(?:;.*)?$', text, re.M)}
    return {'character': number('data/character/CharacterData.csv', 3, 1),
            'class': number('data/class/ClassData.csv', 1, 0),
            'item': number('data/item/ItemData.csv', 2, 0),
            'weapon type': constants('include/Items.h', 'WeaponType'),
            'movement type': constants('include/Classes.h', 'MovementType')}


def rows(text):
    """A table CSV -> [(row name, row value)], numbered as tools/csv_asm.py numbers them."""
    table = list(csv.reader(text.splitlines()))
    parts = table[0][0].split()
    start = int(parts[1]) if len(parts) > 1 else 0
    step = int(parts[2]) if len(parts) > 2 else 1
    return [(r[0].strip(), start + i * step) for i, r in enumerate(table[1:]) if r]


def problems(rel, text, kind, prefix, suffix, offset, known):
    out = []
    for name, value in rows(text):
        if not (name.startswith(prefix) and name.endswith(suffix)):
            continue
        key = name[len(prefix):len(name) - len(suffix)]
        if key in known[kind] and value != known[kind][key] + offset:
            want = known[kind][key] + offset
            out.append(f'{rel}: {name} is row {value}, but {kind} {key} is ID {known[kind][key]}, '
                       f'so its row is {want}')
    return out


def self_test():
    known = {'character': {'Iucharba': 50, 'Scathach': 51, 'Febail': 52}}
    good = '.addr 0,Pointer\nIucharba,a\nScathach,b\nFebail,c\n'
    rotated = '.addr 0,Pointer\nScathach,a\nFebail,b\nIucharba,c\n'
    assert not problems('t', good, 'character', '', '', -50, known)
    assert len(problems('t', rotated, 'character', '', '', -50, known)) == 3
    assert not problems('t', '.addr 0,Pointer\nUnused,x\nScathach,b\n', 'character', '', '', -50, known)
    print('check_tables self-test passed')


def main():
    if sys.argv[1:] == ['--self-test']:
        return self_test()
    known = ids()
    out = []
    for rel, spec in INDEXED.items():
        out += problems(rel, open(os.path.join(ROOT, rel), encoding='utf-8').read(), *spec, known)
    for line in out:
        print(line)
    if out:
        sys.exit(1)
    print(f'{len(INDEXED)} ID-indexed tables in ID order')


if __name__ == '__main__':
    main()
