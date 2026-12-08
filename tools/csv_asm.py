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

This follows Zane Avernathy's c2a.py (FE5Tools), which the build used before, and gives
the same output.
"""
import csv, io, os, sys

INDENT = 2


def convert(text, table):
    """A table CSV's text and the table's name -> the .csv.asm text."""
    header, *rows = list(csv.reader(io.StringIO(text)))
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
