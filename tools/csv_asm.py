#!/usr/bin/env python3
"""Convert a table CSV to the 64tass source build.asm includes.

usage: tools/csv_asm.py TABLE.csv OUT.csv.asm

The first row is the header: its first cell is the directive each entry is made with
and, optionally, the number of the first row and the step (".word 0,Offset",
".structGen1LoveEntry 0,Sigurd,...", ".long 1"); its other cells name the fields. Every
other row is NAME,VALUE,...: NAME = the row's number, two spaces then NAME+FIELD = the
value for each value given, a blank line; and after all the rows, one entry per row,
NAMETABLEEntry DIRECTIVE NAME+FIELD, ... (TABLE is the file's name), naming every field.
Values are written as they stand in the CSV.

A table of several structs (CharacterData.csv: static, dynamic and enemy characters)
starts its header with one cell per struct, each a .structNAME directive (the first
may carry the start and step): ".structStaticCharacterROMEntry 1", ".structEnemy...".
Each row names itself in the one of those columns that is its struct; its fields are
that struct's parameters, in the order of its `NAME .struct A, B, ...` line in
include/ (so a column is named for the parameter it fills), and the row's other
columns must be empty.

A table of tables ('.tables DIRECTIVE' in the first cell: a row per ID, a column per
table) makes one 64tass .segment per table, which the source expands where the table
goes (#NAME). A column is TABLE (a table of one field), TABLE.FIELD (one field of a
table of several, written in column order: '.byte A, B') or TABLE.FIELD<<N (fields
packed into one value: '.byte (A << 4) | B'). A table ends at its first row with no
value; a row after that with one is an error. Each line ends with its row's name.

This follows Zane Avernathy's c2a.py (FE5Tools), which the build used before, and gives
the same output.
"""
import csv, glob, io, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

INDENT = 2


def struct_params(name):
    """The parameters of `name .struct ...` in include/, in order."""
    for path in sorted(glob.glob(os.path.join(ROOT, 'include', '**', '*.h'), recursive=True)):
        m = re.search(r'^\s*' + re.escape(name) + r'\s+\.struct\b([^;\n]*)', open(path, encoding='utf-8').read(), re.M)
        if m:
            return [p.strip() for p in m.group(1).split(',') if p.strip()]
    raise ValueError(f'no {name} .struct in include/')


def convert_structs(header, rows, table, structs):
    """A table whose rows are of several structs (see the module's docstring)."""
    parts = header[0].split()
    start = int(parts[1]) if len(parts) > 1 else 0
    step = int(parts[2]) if len(parts) > 2 else 1
    k = len(structs)
    fields = header[k:]
    params = {d: struct_params(d[1:]) for d in structs}
    for d, ps in params.items():
        missing = [p for p in ps if p not in fields]
        if missing:
            raise ValueError(f'{d}: no column for {", ".join(missing)}')
    names = [next(c for c in r[:k] if c) for r in rows]
    width = INDENT + max(map(len, names)) + max(map(len, fields))
    defs, entries = [], []
    for n, row in enumerate(rows):
        given = [i for i, c in enumerate(row[:k]) if c]
        if len(given) != 1:
            raise ValueError(f'row {n + 2}: name it in exactly one of the struct columns')
        name, d = row[given[0]], structs[given[0]]
        values = dict(zip(fields, row[k:]))
        extra = [f for f, v in values.items() if v.strip() and f not in params[d]]
        if extra:
            raise ValueError(f'{name}: {", ".join(extra)} is not a field of {d}')
        defs.append(f'{name.ljust(width)} = {start + n * step}\n')
        for p in params[d]:
            defs.append(f'{(" " * INDENT + name + p).ljust(width)} = {values.get(p, "")}\n')
        defs.append('\n')
        entries.append(f'{name}{table}Entry {d} {", ".join(name + p for p in params[d])}\n')
    return ''.join(defs + entries)


TABLE_COLUMN = re.compile(r'([A-Za-z_]\w*)(?:\.([A-Za-z_]\w*))?(?:<<(\d+))?')


def convert_tables(header, rows):
    """A table of tables (see the module's docstring): one .segment per table."""
    parts = header[0].split()
    if len(parts) != 2:
        raise ValueError(f'first cell {header[0]!r}: want .tables DIRECTIVE')
    directive = parts[1]
    tables = {}
    for i, cell in enumerate(header[1:], 1):
        m = TABLE_COLUMN.fullmatch(cell.strip())
        if not m:
            raise ValueError(f'column {cell!r}: want TABLE, TABLE.FIELD or TABLE.FIELD<<N')
        tables.setdefault(m.group(1), []).append((i, m.group(2), int(m.group(3)) if m.group(3) else None))
    out = []
    for table, cols in tables.items():
        fields = [f for _, f, _ in cols]
        if len(cols) > 1 and (None in fields or len(set(fields)) != len(fields)):
            raise ValueError(f'{table}: a table of several columns names each field (TABLE.FIELD)')
        packed = any(shift is not None for _, _, shift in cols)
        lines, ended = [], None
        for row in rows:
            name = row[0].strip()
            values = [row[i].strip() if i < len(row) else '' for i, _, _ in cols]
            if not any(values):
                ended = ended or name
                continue
            if ended:
                raise ValueError(f'{table}: {name} has a value, but {ended} before it has none '
                                 f'(a table ends at its first empty row)')
            if not all(values):
                raise ValueError(f'{table}: {name} leaves a field empty')
            if packed:
                expr = ' | '.join(f'({v} << {shift})' if shift else v for v, (_, _, shift) in zip(values, cols))
            else:
                expr = ', '.join(values)
            lines.append(f'{" " * INDENT}{directive} {expr} ; {name}\n')
        out.append(f'{table} .segment\n' + ''.join(lines) + '.endsegment\n\n')
    return ''.join(out)


def convert(text, table):
    """A table CSV's text and the table's name -> the .csv.asm text."""
    header, *rows = list(csv.reader(io.StringIO(text)))
    rows = [r for r in rows if any(c.strip() for c in r)]
    if header[0].split()[0] == '.tables':
        return convert_tables(header, rows)
    structs = []
    for cell in header:
        if not cell.startswith('.struct'):
            break
        structs.append(cell.split()[0])
    if len(structs) > 1:
        return convert_structs(header, [r for r in rows if any(c.strip() for c in r)], table, structs)
    parts = header[0].split()
    if not 1 <= len(parts) <= 3:
        raise ValueError(f'first cell {header[0]!r}: want DIRECTIVE [START [STEP]]')
    directive = parts[0]
    start = int(parts[1]) if len(parts) > 1 else 0
    step = int(parts[2]) if len(parts) > 2 else 1
    fields = header[1:]
    width = INDENT + max(len(r[0]) for r in rows) + max(len(f) for f in fields)

    defs, entries = [], []
    for n, (name, *values) in enumerate(rows):
        if len(values) > len(fields):
            raise ValueError(f'{name}: {len(values)} values for {len(fields)} fields')
        defs.append(f'{name.ljust(width)} = {start + n * step}\n')
        for field, value in zip(fields, values):
            defs.append(f'{(" " * INDENT + name + field).ljust(width)} = {value}\n')
        defs.append('\n')
        entries.append(f'{name}{table}Entry {directive} {", ".join(name + f for f in fields)}\n')
    return ''.join(defs + entries)


def main():
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    src, out = sys.argv[1:]
    table = os.path.splitext(os.path.basename(src))[0].strip()
    try:
        asm = convert(open(src, encoding='utf-8').read(), table)
    except (ValueError, IndexError) as e:
        raise SystemExit(f'{src}: {e}')
    open(out, 'w', encoding='utf-8').write(asm)


if __name__ == '__main__':
    main()
