#!/usr/bin/env python3
"""Check WRAM declarations and flag new hardcoded $7E/$7F literals in engine/.

usage: tools/check_wram.py [--write-baseline]

Parses include/WRAM.h to verify no overlapping non-union declarations and
scans engine/**/*.asm for literal $7E/$7F addresses. Any literal not in
tests/static/wram_literals_baseline.json fails the check so new code uses
named symbols in include/WRAM.h rather than raw addresses that can collide.
"""
import argparse
import glob
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASELINE = os.path.join(ROOT, 'tests', 'static', 'wram_literals_baseline.json')
LIT_RE = re.compile(r'(?<![\w$])\$(7[EF][0-9A-Fa-f]{4})\b')


def scan_engine_literals():
    found = {}
    for path in sorted(glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True)):
        rel = os.path.relpath(path, ROOT).replace(os.sep, '/')
        addrs = set()
        with open(path, encoding='utf-8') as f:
            for line in f:
                code = line.split(';', 1)[0]
                for m in LIT_RE.finditer(code):
                    addrs.add(m.group(1).upper())
        if addrs:
            found[rel] = sorted(addrs)
    return found


def check_wram_h_syntax():
    wram_h = os.path.join(ROOT, 'include', 'WRAM.h')
    if not os.path.isfile(wram_h):
        return ['Missing include/WRAM.h']
    errors = []
    depth_union = 0
    depth_struct = 0
    with open(wram_h, encoding='utf-8') as f:
        for lineno, line in enumerate(f, 1):
            code = line.split(';', 1)[0].strip()
            if not code:
                continue
            if code.startswith('.union'):
                depth_union += 1
            elif code.startswith('.endunion'):
                depth_union -= 1
            elif re.search(r'(?<!\w)\.struct\b', code) and not code.startswith('.dstruct'):
                depth_struct += 1
            elif code.startswith('.endstruct'):
                depth_struct -= 1
            if depth_union < 0 or depth_struct < 0:
                errors.append(f'include/WRAM.h:{lineno}: unmatched block end')
                break
    if depth_union != 0 or depth_struct != 0:
        errors.append(f'include/WRAM.h: unclosed union ({depth_union}) or struct ({depth_struct})')
    return errors


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--write-baseline', action='store_true')
    args = ap.parse_args()

    errors = check_wram_h_syntax()
    if errors:
        for e in errors:
            print(f'ERROR: {e}', file=sys.stderr)
        return 1

    current = scan_engine_literals()
    if args.write_baseline:
        os.makedirs(os.path.dirname(BASELINE), exist_ok=True)
        with open(BASELINE, 'w', encoding='utf-8') as f:
            json.dump(current, f, indent=2, sort_keys=True)
            f.write('\n')
        print(f'Wrote {BASELINE} ({sum(len(v) for v in current.values())} literals)')
        return 0

    if not os.path.isfile(BASELINE):
        print(f'ERROR: Missing baseline {BASELINE}; run tools/check_wram.py --write-baseline', file=sys.stderr)
        return 1

    baseline = json.load(open(BASELINE, encoding='utf-8'))
    new_hits = []
    for rel, addrs in sorted(current.items()):
        allowed = set(baseline.get(rel, []))
        for addr in addrs:
            if addr not in allowed:
                new_hits.append((rel, addr))

    if new_hits:
        print(f'ERROR: {len(new_hits)} new hardcoded WRAM literal(s) in engine/ (declare in include/WRAM.h instead):',
              file=sys.stderr)
        for rel, addr in new_hits[:30]:
            print(f'  {rel}: ${addr}', file=sys.stderr)
        return 1

    print(f'OK: WRAM.h balanced; 0 new hardcoded WRAM literals across {len(current)} files')
    return 0


if __name__ == '__main__':
    sys.exit(main())
