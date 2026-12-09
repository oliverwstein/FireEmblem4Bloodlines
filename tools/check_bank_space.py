#!/usr/bin/env python3
"""Report how much of each ROM bank is used and how much is free.

usage: tools/check_bank_space.py [--lang LANG] [--bank XX ...] [--all]
                                 [--min-free N] [--warn-below N] [--top N]

Assembles build.asm (jpn, or .build/LANG/ for another language, which
`build.py --lang LANG` must have made) with a source listing and sorts every
byte of the ROM into used or free. Free is what build.asm pads up to an
address: #FILL_TO and #END_BANK (include/Layout.h), any other `.fill X - *`,
and the whole empty ExHiROM banks (`.fill $10000`). Unreferenced bytes with a
fixed size (`.fill 448, 0`) count as used: something is placed after them by
address.

A bank is a 32 KB half: $80-$BF are the upper halves ($xx8000-$xxFFFF) of
the 64 KB banks, named as the code addresses them; $C0-$FF (lower) their
lower halves, which hold graphics and data placed by address. In an 8 MB
build, banks $40-$7D are 64 KB each.

For each bank: bytes used, free bytes in all, the free run at the end
(trailing: what a new .dsection at the end of the bank can use) and the
largest free run. By default lists the --top tightest banks that have any
free space; --all lists every bank. Exits 1 if any bank with a trailing
fill has less than --min-free trailing bytes.
"""
import argparse
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import asmlib  # noqa: E402
import check_overlaps  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

UNKNOWN, USED, FREE = 0, 1, 2
FREE_FILL_RE = re.compile(r'\.fill\b.*-\s*\*|\.fill \$10000\b')
REPEAT_RE = re.compile(rb'^;\s*\.\.\.repeated \d+ times \((\d+) bytes\)')


def listing(lang):
    """Assemble build.asm for lang; return (listing bytes, ROM size)."""
    tass = check_overlaps.find_64tass()
    if lang == 'jpn':
        cwd, rom_size, defines = ROOT, 0x400000, []
    else:
        cwd = os.path.join(ROOT, '.build', lang)
        if not os.path.isdir(cwd):
            sys.exit(f'Missing {os.path.relpath(cwd, ROOT)}; run build.py --lang {lang} first')
        rom_size, defines = 0x800000, ['-D', f'LANG="{lang}"']
    with tempfile.TemporaryDirectory() as tmp:
        lst = os.path.join(tmp, 'out.lst')
        cmd = [tass, *check_overlaps.ASFLAGS, *asmlib.include_flags(lang), *defines, '-q', '-m', '-L', lst,
               '-o', os.path.join(tmp, 'out.sfc'), 'build.asm']
        res = subprocess.run(cmd, cwd=cwd, stdout=subprocess.PIPE,
                             stderr=subprocess.STDOUT, text=True)
        if res.returncode != 0:
            sys.exit(res.stdout)
        return open(lst, 'rb').read(), rom_size


def classify(lst, rom_size):
    """Return (kind, end_fills): bytearray of USED/FREE/UNKNOWN and offsets where a free fill occurs."""
    kind = bytearray(rom_size)
    end_fills = set()
    state = USED
    end = None   # end offset of the last line with bytes
    for line in lst.splitlines():
        m = REPEAT_RE.match(line)
        if m and end is not None:
            n = int(m.group(1))
            kind[end:min(end + n, rom_size)] = bytes([state]) * max(0, min(n, rom_size - end))
            end += n
            continue
        # '>' starts a line of data, '.' a line of code (or a label).
        if not line.startswith((b'>', b'.')):
            continue
        parts = line[1:].split(b'\t')
        if len(parts) < 3:
            continue
        try:
            off = int(parts[0], 16)
        except ValueError:
            continue
        source = b'\t'.join(parts[3:]).decode('utf-8', 'replace').split(';', 1)[0].strip()
        is_free_fill = bool(source and FREE_FILL_RE.search(source))
        if is_free_fill:
            end_fills.add(off)
        if not parts[2].strip():
            continue
        if source:
            state = FREE if is_free_fill else USED
        n = len(parts[2].split())
        if off < rom_size:
            kind[off:min(off + n, rom_size)] = bytes([state]) * min(n, rom_size - off)
        end = off + n
    return kind, end_fills


def banks(kind):
    """Yield (name, start, size) for each bank of a ROM of len(kind) bytes."""
    for b in range(0x40):
        yield f'${0x80 + b:02X}', b * 0x10000 + 0x8000, 0x8000
        yield f'${0xC0 + b:02X} (lower)', b * 0x10000, 0x8000
    if len(kind) > 0x400000:
        for b in range(0x40, 0x7E):
            yield f'${b:02X}', b * 0x10000, 0x10000


def runs(chunk):
    """Return (free in all, trailing free run, largest free run)."""
    free = chunk.count(FREE)
    trailing = len(chunk) - len(chunk.rstrip(bytes([FREE])))
    largest = max((len(r) for r in re.findall(rb'\x02+', bytes(chunk))), default=0)
    return free, trailing, largest


def measure(lang='jpn'):
    """Return [(name, used, size, free, trailing, largest, has_end_fill)] for every bank with bytes."""
    lst, rom_size = listing(lang)
    kind, end_fills = classify(lst, rom_size)
    out = []
    for name, start, size in banks(kind):
        chunk = kind[start:start + size]
        used = chunk.count(USED)
        free, trailing, largest = runs(chunk)
        has_end_fill = (chunk[-1] == FREE) or ((start + size) in end_fills)
        if used or free:
            out.append((name, used, size, free, trailing, largest, has_end_fill))
    return out


def self_test():
    lst = (b'>0000\t808000\t01 02\t  .byte 1, 2\n'
           b'.2\t808002\t03\t\tnop\n'
           b'.0003\t808003\t\t\t  rlLabel\n'
           b'>0003\t808003\t00 00 00 00\t  .fill ((($80) + 1) << 16) - *, 0\n'
           b'>0007\t808007\t00 00 00 00 00 00 00 00\n'
           b';\t\t...repeated 2 times (16 bytes)...\n'
           b'>001f\t80801f\t00\n'
           b'>0020\t808020\t00 00\t  .fill 2, 0\n'
           b'>0022\t808022\t00 00 00 00 00 00 00 00 00 00 00 00 00 00\t  #FILL_TO $808030\n'
           b'>0022\t808022\t00 00 00 00 00 00 00 00 00 00 00 00 00 00\t  .fill $808030 - *, 0\n'
           b'>0030\t808030\t\t\t  .fill ((($80) + 1) << 16) - *, 0\n')
    kind, end_fills = classify(lst, 0x30)
    assert kind[:3] == bytes([USED]) * 3, kind
    assert kind[3:0x20] == bytes([FREE]) * 0x1D, kind
    assert kind[0x20:0x22] == bytes([USED]) * 2, kind
    assert kind[0x22:0x30] == bytes([FREE]) * 14, kind
    assert 0x30 in end_fills, end_fills
    assert runs(kind) == (0x1D + 14, 14, 0x1D)
    print('self-test OK')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--lang', default='jpn')
    ap.add_argument('--bank', action='append', default=[],
                    help='report only this bank (hex, e.g. 83 or C4); repeatable')
    ap.add_argument('--all', action='store_true', help='list every bank')
    ap.add_argument('--min-free', type=int, default=0)
    ap.add_argument('--warn-below', type=int, default=128)
    ap.add_argument('--top', type=int, default=16)
    ap.add_argument('--self-test', action='store_true')
    args = ap.parse_args()
    if args.self_test:
        return self_test()

    rows = measure(args.lang)
    if args.bank:
        want = {f'${b.upper().lstrip("$")}' for b in args.bank}
        shown = [r for r in rows if r[0].split()[0] in want]
        title = f'Banks ({args.lang}):'
    elif args.all:
        shown, title = rows, f'Every bank ({args.lang}):'
    else:
        shown = sorted((r for r in rows if r[3]), key=lambda r: (r[4], r[3]))[:args.top]
        title = f'Tightest {len(shown)} banks with free space ({args.lang}), by trailing free:'
    print(title)
    print(f'  {"bank":12} {"used":>6} {"free":>6} {"trailing":>8} {"largest":>8}')
    for name, used, size, free, trailing, largest, has_end_fill in shown:
        low = (has_end_fill and trailing < args.warn_below) or (free and largest < args.warn_below)
        warn = '  [LOW]' if low else ''
        print(f'  {name:12} {used:6d} {free:6d} {trailing:8d} {largest:8d}{warn}')
    total = sum(r[3] for r in rows)
    print(f'Free in all: {total} bytes ({total / 1024:.1f} KB) in {sum(1 for r in rows if r[3])} banks.')

    failed = [r for r in rows if r[6] and r[4] < args.min_free]
    if failed:
        print(f'ERROR: {len(failed)} bank(s) below --min-free {args.min_free}: '
              + ', '.join(f'{r[0]} ({r[4]} B)' for r in failed), file=sys.stderr)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
