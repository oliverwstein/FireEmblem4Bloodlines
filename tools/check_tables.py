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
the WeaponType… and MovementType… constants (include/Items.h, include/Classes.h),
skills the SkillID… constants (include/Skills.h).

Tables of tables (TABLES: ClassTables.csv and the others, tools/csv_asm.py '.tables')
name their rows in the first column, as the other CSVs do; a column listed as a self
column must hold, where it names an ID of the table's kind, the row's own name
(ClassMapBattleFemaleSprites.Class: `MageKnight,...,MageKnight,$49`). Each of their
tables counts in the total.

Tables in .asm (ASM_INDEXED) are a data line per row ('.byte', '.word', '.long',
'.addr'); a row is named by its label (`Sigurd .byte Paladin`), else by the
first word of its comment (`.byte 1 ; Cavalier`, `.byte $33 ; IronSword: ...`,
`; SkillIDCanto`), else by its first operand less a skill-bit prefix
(`.long UnitSkill1Wrath`, `.long UnitSkill2Luna << 8`). FILE#aLabel is the table under aLabel in an engine
file, up to the end of its .block or the next label. A table marked 'self' also
has each row's first operand, when it names an ID of the table's kind, equal
to the row's own name (`.byte MageKnight, $49 ; MageKnight`).
A generated table (`gen`) is checked only once it has been built.
"""
import csv, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from gen_offsets import read_csv_names

# table: (kind, prefix, suffix, row value - ID)
INDEXED = {
    'data/dialogue/DialogueCharacterNames.csv':     ('character', '', '', -1),
    'data/character/CharacterNameOffsets.csv':         ('character', '', 'Name', -1),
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
    'data/class/ClassNameOffsets.csv':             ('class', '', 'ClassName', 0),
    'data/dialogue/DialogueItemNames.csv':          ('item', '', '', 0),
    'data/item/ItemNameOffsets.csv':              ('item', '', 'Name', 0),
    'data/item/ItemDescriptionOffsets.csv':       ('item', '', 'Description', 0),
    'data/item/BrokenWeaponData.csv':               ('weapon type', '', '', 0),
    'data/terrain/MovementCost.csv':                ('movement type', '', '', 0),
}

# Tables of tables (tools/csv_asm.py '.tables'): (kind, row value - ID, columns whose
# value, when it names an ID of the kind, must be the row's own). Each table in
# the CSV (a column, or the columns of TABLE.FIELD) counts as a table checked.
TABLES = {
    'data/character/PlayableCharacterTables.csv': ('character', -1, ()),
    'data/class/ClassTables.csv':                 ('class', 0, ('ClassMapBattleFemaleSprites.Class',)),
    'data/item/ItemTables.csv':                   ('item', 0, ()),
}

# table: (kind, row value - ID, flags)
ASM_INDEXED = {
    'data/item/ItemNameSortScores.asm':            ('item', 0, ''),
    'data/item/ItemIconOffsets.asm':               ('item', 0, 'gen'),
    'engine/units/skills.asm#aValidPersonalSkillTable': ('skill', 0, ''),
    'engine/units/skills.asm#aValidClassSkillTable':    ('skill', 0, ''),
    'engine/units/skills.asm#aValidItemSkillTable':     ('skill', 0, ''),
}


def ids():
    def number(rel, cols, start):
        return {n: start + i for i, n in enumerate(read_csv_names(rel, multi_name_cols=cols))}
    def constants(rel, prefix, strip=False):
        text = open(os.path.join(ROOT, rel), encoding='utf-8').read()
        return {m.group(1)[len(prefix):] if strip else m.group(1):
                int(m.group(2)[1:], 16) if m.group(2).startswith('$') else int(m.group(2))
                for m in re.finditer(r'^\s*(' + prefix + r'\w+)\s*=\s*(\$[0-9A-Fa-f]+|\d+)\s*(?:;.*)?$', text, re.M)}
    return {'character': number('data/character/CharacterData.csv', 3, 1),
            'class': number('data/class/ClassData.csv', 1, 0),
            'item': number('data/item/ItemData.csv', 2, 0),
            'weapon type': constants('include/Items.h', 'WeaponType'),
            'movement type': constants('include/Classes.h', 'MovementType'),
            'skill': constants('include/Skills.h', 'SkillID', strip=True)}


def rows(text):
    """A table CSV -> [(row name, row value)], numbered as tools/csv_asm.py numbers them."""
    table = list(csv.reader(text.splitlines()))
    parts = table[0][0].split()
    if parts[0] == '.tables':
        parts = parts[:1]
    start = int(parts[1]) if len(parts) > 1 else 0
    step = int(parts[2]) if len(parts) > 2 else 1
    return [(r[0].strip(), start + i * step) for i, r in enumerate(table[1:]) if r]


DATA_RE = re.compile(r'^\s*(?:([A-Za-z_]\w*)\s+)?\.(byte|word|long|addr)\s+([^;]*?)\s*(?:;\s*(.*))?$')
LABEL_RE = re.compile(r'^\s*([A-Za-z_]\w*)\b')
SKILL_BIT = re.compile(r'^(?:UnitSkill\d|ClassSkill|ItemSkill|SkillID)')


def asm_rows(text, label=None):
    """An .asm table -> [(row name or None, row number, first operand)]."""
    lines = text.split('\n')
    if label:
        start = next(i for i, l in enumerate(lines) if re.match(r'\s*' + label + r'\b', l))
        lines = lines[start + 1:]
    out = []
    for line in lines:
        m = DATA_RE.match(line)
        if not m:
            c = line.split(';', 1)[0]
            if label and (re.match(r'\s*\.(bend|endblock|endsection)\b', c) or
                          (out and LABEL_RE.match(c) and not c.strip().startswith('.'))):
                break
            continue
        first = m.group(3).split(',')[0].strip()
        name = m.group(1)
        if not name and m.group(4):
            name = re.split(r'[\s:(]', m.group(4).strip(), maxsplit=1)[0] or None
        ident = re.match(r'[A-Za-z_]\w*', first)
        if not name and ident:
            name = ident.group()
        if name:
            name = SKILL_BIT.sub('', name)
        out.append((name, len(out), first))
    return out


def asm_problems(rel, text, kind, offset, flags, known):
    path, _, label = rel.partition('#')
    out = []
    for name, value, first in asm_rows(text, label or None):
        if name in known[kind] and value != known[kind][name] + offset:
            out.append(f'{rel}: {name} is row {value}, but {kind} {name} is ID '
                       f'{known[kind][name]}, so its row is {known[kind][name] + offset}')
        if 'self' in flags and first in known[kind] and first != name:
            out.append(f'{rel}: row {value} ({name}) holds {first}')
    return out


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


def tables_problems(rel, text, kind, offset, self_columns, known):
    """A table of tables: its rows in ID order, and each self column holding its row's ID."""
    out = problems(rel, text, kind, '', '', offset, known)
    header, *table = list(csv.reader(text.splitlines()))
    for column in self_columns:
        i = header.index(column)
        for r in table:
            if len(r) > i and r[i].strip() in known[kind] and r[i].strip() != r[0].strip():
                out.append(f'{rel}: {r[0]} holds {r[i].strip()} in {column}')
    return out


def table_count(text):
    """The number of tables in a table of tables (columns, TABLE.FIELD columns together)."""
    header = next(csv.reader(text.splitlines()))
    return len({re.split(r'[.<]', c.strip())[0] for c in header[1:]})


def self_test():
    known = {'character': {'Iucharba': 50, 'Scathach': 51, 'Febail': 52}}
    good = '.addr 0,Pointer\nIucharba,a\nScathach,b\nFebail,c\n'
    rotated = '.addr 0,Pointer\nScathach,a\nFebail,b\nIucharba,c\n'
    assert not problems('t', good, 'character', '', '', -50, known)
    assert len(problems('t', rotated, 'character', '', '', -50, known)) == 3
    assert not problems('t', '.addr 0,Pointer\nUnused,x\nScathach,b\n', 'character', '', '', -50, known)
    known['class'] = {'Cavalier': 0, 'MageKnight': 1, 'Archer': 2}
    asm = 'aT\n  .byte 1 ; Cavalier\n  MageKnight .byte 2\n  .byte 3 ; Archer: x\n'
    assert not asm_problems('t', asm, 'class', 0, '', known)
    assert len(asm_problems('t', asm.replace('Cavalier', 'Archer'), 'class', 0, '', known)) == 1
    assert len(asm_problems('t', '  .byte Archer, 1 ; Cavalier\n', 'class', 0, 'self', known)) == 1
    known['skill'] = {'Dummy': 0, 'Canto': 1, 'Wrath': 2}
    sk = 'x\naT .block\n  .long 0 ; SkillIDDummy\n  .long 0 ; SkillIDCanto\n  .long UnitSkill1Wrath\n.bend\n  .long 9\n'
    assert [r[0] for r in asm_rows(sk, 'aT')] == ['Dummy', 'Canto', 'Wrath']
    assert not asm_problems('t#aT', sk, 'skill', 0, '', known)
    tt = '.tables .byte,W,F.Class,F.Sprite\nCavalier,1,$FF,$FF\nMageKnight,2,MageKnight,$49\n'
    assert not tables_problems('t', tt, 'class', 0, ('F.Class',), known) and table_count(tt) == 2
    assert len(tables_problems('t', tt.replace('MageKnight,$49', 'Archer,$49'), 'class', 0, ('F.Class',), known)) == 1
    assert len(tables_problems('t', tt.replace('Cavalier,1', 'Archer,1'), 'class', 0, (), known)) == 1
    print('check_tables self-test passed')


def main():
    if sys.argv[1:] == ['--self-test']:
        return self_test()
    known = ids()
    out = []
    for rel, spec in INDEXED.items():
        out += problems(rel, open(os.path.join(ROOT, rel), encoding='utf-8').read(), *spec, known)
    checked = len(INDEXED)
    for rel, (kind, offset, self_columns) in TABLES.items():
        text = open(os.path.join(ROOT, rel), encoding='utf-8').read()
        out += tables_problems(rel, text, kind, offset, self_columns, known)
        checked += table_count(text)
    for rel, (kind, offset, flags) in ASM_INDEXED.items():
        path = os.path.join(ROOT, rel.partition('#')[0])
        if 'gen' in flags and not os.path.exists(path):
            continue
        out += asm_problems(rel, open(path, encoding='utf-8').read(), kind, offset, flags, known)
        checked += 1
    for line in out:
        print(line)
    if out:
        sys.exit(1)
    print(f'{checked} ID-indexed tables in ID order')


if __name__ == '__main__':
    main()
