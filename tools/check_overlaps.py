#!/usr/bin/env python3
"""Check that no two assembled blocks write to the same ROM byte.

usage: tools/check_overlaps.py [--lang LANG] [--self-test]

Assembles build.asm (for LANG; default jpn, in-place; non-jpn in .build/LANG/)
with 64tass -L <listing> -s -m and checks every emitted byte range in the
listing. 64tass silently overwrites earlier bytes when a block grows into the
next pinned address; this catches it.

Exits 1 if any byte is written more than once.
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import asmlib  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASFLAGS = ['-x', '-f', '-C', '-a', '-Wall', '-Wno-portable', '-Wno-shadow', '-Wno-deprecated']

PROC_MARKER = b';******  Processing input file: '
RET_MARKER = b';******  Return to file: '


def find_64tass():
    found = shutil.which('64tass')
    if found:
        return found
    for candidate in (os.path.join(ROOT, 'tools', '64tass.exe'),
                      os.path.join(ROOT, 'tools', '64tass')):
        if os.path.isfile(candidate):
            return candidate
    sys.exit('Missing 64tass')


def find_overlaps(lst_path, initial_size=0x400000):
    """Return (coalesced [(start, end_inclusive)], total_bytes_written)."""
    seen = bytearray(initial_size)
    overlaps = []
    cur_file = ''
    prev = None
    with open(lst_path, 'rb') as f:
        for line in f:
            if line.startswith(PROC_MARKER):
                cur_file = line[len(PROC_MARKER):].decode('utf-8', 'replace').strip().replace('\\', '/')
                continue
            if line.startswith(RET_MARKER):
                cur_file = line[len(RET_MARKER):].decode('utf-8', 'replace').strip().replace('\\', '/')
                continue
            if not line.startswith(b'>'):
                continue
            # .struct default values inside include/*.h emit at $0000-$0007, not ROM bytes.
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
            # structProcInfo uses .union { .word $0000; .text \Name }, which emits 00 00 then the name at the same offset.
            if prev == (off, [b'00', b'00']) and n <= 2:
                prev = (off, hex_bytes)
                continue
            end = off + n
            if end > len(seen):
                seen.extend(b'\x00' * (end - len(seen)))
            if any(seen[off:end]):
                i = off
                while i < end:
                    if seen[i]:
                        j = i + 1
                        while j < end and seen[j]:
                            j += 1
                        if overlaps and overlaps[-1][1] + 1 == i:
                            overlaps[-1] = (overlaps[-1][0], j - 1)
                        else:
                            overlaps.append((i, j - 1))
                        i = j
                    else:
                        i += 1
            seen[off:end] = b'\x01' * n
            prev = (off, hex_bytes)
    return overlaps, sum(seen)


def check_build(lang='jpn'):
    tass = find_64tass()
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

    with tempfile.TemporaryDirectory() as tmp:
        lst = os.path.join(tmp, 'out.lst')
        out = os.path.join(tmp, 'out.sfc')
        cmd = [tass, *ASFLAGS, *asmlib.include_flags(lang), *defines, '-L', lst, '-s', '-m', '-o', out, 'build.asm']
        res = subprocess.run(cmd, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        if res.returncode != 0:
            print(res.stdout, file=sys.stderr)
            return 1
        overlaps, written = find_overlaps(lst, rom_size)

    if overlaps:
        total = sum(e - s + 1 for s, e in overlaps)
        print(f'ERROR: {total} overlapping byte(s) across {len(overlaps)} range(s) in {lang}:', file=sys.stderr)
        for s, e in overlaps[:20]:
            print(f'  file ${s:06X}-${e:06X} ({e - s + 1} bytes)', file=sys.stderr)
        return 1

    print(f'OK: 0 overlapping bytes ({lang}, {written:,} bytes checked)')
    return 0


def self_test():
    tass = find_64tass()
    with tempfile.TemporaryDirectory() as tmp:
        # 1. Overlapping blocks
        src1 = os.path.join(tmp, 'overlap.asm')
        lst1 = os.path.join(tmp, 'overlap.lst')
        out1 = os.path.join(tmp, 'overlap.bin')
        with open(src1, 'w', encoding='utf-8') as f:
            f.write('* = $10\n  .byte 1, 2, 3, 4, 5, 6\n* = $12\n  .byte 7, 8\n')
        subprocess.run([tass, '-x', '-f', '-L', lst1, '-s', '-m', '-o', out1, src1],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        ov1, _ = find_overlaps(lst1, 0x100)
        assert ov1 == [(0x12, 0x13)], f'expected [(0x12, 0x13)], got {ov1}'

        # 2. Clean non-overlapping blocks + proc-style .union { .word $0000; .text "AB" }
        src2 = os.path.join(tmp, 'clean.asm')
        lst2 = os.path.join(tmp, 'clean.lst')
        out2 = os.path.join(tmp, 'clean.bin')
        with open(src2, 'w', encoding='utf-8') as f:
            f.write('* = $10\n  .union\n    .word $0000\n    .text "AB"\n  .endunion\n  .byte 5, 6\n')
        subprocess.run([tass, '-x', '-f', '-L', lst2, '-s', '-m', '-o', out2, src2],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        ov2, written2 = find_overlaps(lst2, 0x100)
        assert ov2 == [], f'expected [], got {ov2}'
        assert written2 == 4, f'expected 4 bytes written, got {written2}'

    print('PASS: check_overlaps.py --self-test')
    return 0


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--lang', default='jpn')
    ap.add_argument('--self-test', action='store_true')
    args = ap.parse_args()
    if args.self_test:
        return self_test()
    return check_build(args.lang)


if __name__ == '__main__':
    sys.exit(main())
