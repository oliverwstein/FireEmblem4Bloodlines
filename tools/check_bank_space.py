#!/usr/bin/env python3
"""Report ROM bank usage and trailing free space per bank.

usage: tools/check_bank_space.py [--lang LANG] [--min-free N] [--warn-below N] [--top N]

Assembles build.asm (for LANG; default jpn, or .build/LANG/ for localized)
with 64tass -L <listing> -s -m and measures emitted bytes in each 32 KB code/data
bank ($80-$BF, $8000-$FFFF) and 64 KB ExHiROM banks ($40-$7D for 8 MB builds).

Exits 1 if any bank has fewer than --min-free trailing bytes (default 0).
"""
import argparse
import os
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import check_overlaps  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def measure_banks(lang='jpn'):
    tass = check_overlaps.find_64tass()
    if lang == 'jpn':
        cwd = ROOT
        rom_size = 0x400000
        defines = []
    else:
        cwd = os.path.join(ROOT, '.build', lang)
        if not os.path.isdir(cwd):
            sys.exit(f'Missing {os.path.relpath(cwd, ROOT)}; run build.py --lang {lang} first')
        rom_size = 0x800000
        defines = ['-D', f'LANG="{lang}"']

    seen = bytearray(rom_size)
    cur_file = ''
    prev = None
    with tempfile.TemporaryDirectory() as tmp:
        lst = os.path.join(tmp, 'out.lst')
        out = os.path.join(tmp, 'out.sfc')
        cmd = [tass, *check_overlaps.ASFLAGS, *defines, '-L', lst, '-s', '-m', '-o', out, 'build.asm']
        res = subprocess.run(cmd, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        if res.returncode != 0:
            sys.exit(res.stdout)
        with open(lst, 'rb') as f:
            for line in f:
                if line.startswith(check_overlaps.PROC_MARKER):
                    cur_file = line[len(check_overlaps.PROC_MARKER):].decode('utf-8', 'replace').strip().replace('\\', '/')
                    continue
                if line.startswith(check_overlaps.RET_MARKER):
                    cur_file = line[len(check_overlaps.RET_MARKER):].decode('utf-8', 'replace').strip().replace('\\', '/')
                    continue
                if not line.startswith(b'>'):
                    continue
                if cur_file.startswith('include/') or '/include/' in cur_file:
                    continue
                parts = line[1:].split(b'\t')
                if len(parts) < 2:
                    continue
                hex_bytes = parts[-1].split()
                n = len(hex_bytes)
                if n == 0:
                    continue
                off = int(parts[0], 16)
                if prev == (off, [b'00', b'00']) and n <= 2:
                    prev = (off, hex_bytes)
                    continue
                end = off + n
                if end <= rom_size:
                    seen[off:end] = b'\x01' * n
                prev = (off, hex_bytes)

    banks = []
    # Code/data banks $80-$BF ($8000-$FFFF of each 64 KB slot in $000000-$3FFFFF).
    for b in range(0x80, 0xC0):
        start = (b - 0x80) * 0x10000 + 0x8000
        end = start + 0x8000
        chunk = seen[start:end]
        used = sum(chunk)
        if used == 0:
            continue
        last_used = chunk.rfind(1)
        trailing_free = (0x8000 - 1 - last_used) if last_used >= 0 else 0x8000
        banks.append((f'${b:02X}', used, 0x8000, trailing_free))

    # ExHiROM banks $40-$7D ($400000-$7DFFFF) for localized builds.
    if rom_size > 0x400000:
        for b in range(0x40, 0x7E):
            start = (b - 0x40) * 0x10000
            end = start + 0x10000
            chunk = seen[0x400000 + start:0x400000 + end]
            used = sum(chunk)
            if used == 0:
                continue
            last_used = chunk.rfind(1)
            trailing_free = (0x10000 - 1 - last_used) if last_used >= 0 else 0x10000
            banks.append((f'${b:02X}', used, 0x10000, trailing_free))

    return banks


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--lang', default='jpn')
    ap.add_argument('--min-free', type=int, default=0)
    ap.add_argument('--warn-below', type=int, default=128)
    ap.add_argument('--top', type=int, default=12)
    args = ap.parse_args()

    banks = measure_banks(args.lang)
    banks_sorted = sorted(banks, key=lambda x: (x[3], x[2] - x[1]))
    print(f'Tightest banks ({args.lang}, top {args.top} by trailing free space):')
    for name, used, cap, free in banks_sorted[:args.top]:
        warn = '  [LOW]' if free < args.warn_below else ''
        print(f'  {name}: {used:5d} / {cap:5d} bytes used, {free:5d} trailing free{warn}')

    failed = [b for b in banks if b[3] < args.min_free]
    if failed:
        print(f'ERROR: {len(failed)} bank(s) below --min-free {args.min_free}: '
              + ', '.join(f'{b[0]} ({b[3]}B)' for b in failed), file=sys.stderr)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
