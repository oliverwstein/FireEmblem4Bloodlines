#!/usr/bin/env python3
"""Check the work RAM map (include/wram/) and report the RAM nothing declares.

usage: tools/check_wram.py                 the checks (build.py test)
       tools/check_wram.py --free [MIN]    also list undeclared runs of MIN+ bytes (default 16)
       tools/check_wram.py --blocks        list every .virtual block with its extent
       tools/check_wram.py --watch ROM [--frames N] [--free MIN]
                                           run ROM in Mesen and list the free runs written
       tools/check_wram.py --symbolize FILE --prefix NAME [NAME ...] [--dry-run]
       tools/check_wram.py --write-baseline
       tools/check_wram.py --self-test

include/WRAM.h includes one file per region, each a list of `.virtual ADDR`
blocks in address order:

  include/wram/LowRAM.h   $000000-$001FFF  (= $7E0000-$7E1FFF; every bank's $0000-$1FFF)
  include/wram/Bank7E.h   $7E2000-$7EFFFF
  include/wram/Bank7F.h   $7F0000-$7FFFFF

Checks: every block starts in its file's region and the blocks are in address
order (a block at the same address as the one before it shares that RAM with
it); no block runs past its region's end; and engine/ uses no raw $7E/$7F
address beyond those in check_wram.baseline (beside this script), so new code
names the RAM it uses here rather than writing a number that can collide with
it. --write-baseline rewrites that list (after naming some of the old ones).

Block ends come from assembling a copy of the headers with a label before
each .endvirtual (a few seconds).

Free RAM: the runs no block covers, less any byte that engine/ reaches with a
raw $7E/$7F address (the literal and, if indexed, the 256 bytes after it) and
less the stack ($1F00-$1FFF, from $1FF7 down). The game may still reach an
undeclared byte through a pointer or an index past an array, so a run listed
here is a candidate: check it with --watch before using it.

--symbolize rewrites FILE's raw $7E/$7F addresses as names: each address
inside exactly one named item (the innermost) whose name starts with one of
the --prefix names becomes that name, plus an offset if it is not the
item's first byte (sta $7FB039 -> sta aUnitWindowBG3VOFSHDMATable + 1). The
prefixes say whose RAM the file means: blocks at the same address belong to
different screens, and a name from the wrong one would mislead. The value,
and so the ROM, is the same. Low RAM ($7E0000-$7E1FFF) is left alone.

--watch runs ROM headless in Mesen 2 for N frames (default 36000, ten minutes
of the title, the opening and the demo battles, about five minutes to run),
with SRAM zeroed and no input, and watches every free run (MIN+ bytes,
default 16) for writes by anything but rlColdResetClearMemory (looked up in
--labels, default labels.txt; .build/LANG/labels.txt for another language):
each written run with its first writer's address and the number of writes. Only
what that run reaches is covered: menus, castles and saving are not.
"""
import argparse
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import asmlib  # noqa: E402
import check_overlaps  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASELINE = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check_wram.baseline')

# (file, first address, end address): low RAM is named by its $00 mirror.
REGIONS = (
    ('include/wram/LowRAM.h', 0x000000, 0x002000),
    ('include/wram/Bank7E.h', 0x7E2000, 0x7F0000),
    ('include/wram/Bank7F.h', 0x7F0000, 0x800000),
)
STACK = (0x001F00, 0x002000)

VIRTUAL_RE = re.compile(r'^\s*\.virtual\s+(\$[0-9A-Fa-f]+)\s*$')
END_RE = re.compile(r'^\s*\.endvirtual\b')
LIT_RE = re.compile(r'(?<![\w$])\$(7[EF][0-9A-Fa-f]{4})\b')


def code(line):
    return line.split(';', 1)[0]


def blocks():
    """[(file, line number, start)] for every top-level .virtual block, file by file."""
    out = []
    for rel, _, _ in REGIONS:
        depth = 0
        for n, line in enumerate(open(os.path.join(ROOT, rel), encoding='utf-8'), 1):
            c = code(line)
            m = VIRTUAL_RE.match(c)
            if m:
                if depth == 0:
                    out.append((rel, n, int(m.group(1)[1:], 16)))
                depth += 1
            elif END_RE.match(c):
                depth -= 1
    return out


ITEM_RE = re.compile(r'^(\s+)([A-Za-z_]\w*)\s+\.(\w+)\b')
OPEN_RE = re.compile(r'^\s*(?:[A-Za-z_]\w*\s+)?\.(block|brept|union|struct)\b')
CLOSE_RE = re.compile(r'^\s*\.(bend|endblock|endrept|endr|endunion|endu|endstruct|ends)\b')


LANG = 'jpn'   # the build measured (--lang): another language's is its shadow tree .build/LANG


def measure():
    """Assemble a copy of the headers with markers around every block and named
    item. Return ({(file, line): block end}, [(name, start, end, file, line)]),
    the items' names written as the code writes them (aBlock.Name)."""
    tass = check_overlaps.find_64tass()
    tree = ROOT if LANG == 'jpn' else os.path.join(ROOT, '.build', LANG)
    if LANG == 'jpn':
        flags = ['-I', os.path.join(ROOT, asmlib.GEN_DIR)]
    else:
        flags = ['-D', f'LANG="{LANG}"', '-I', '.', '-I', os.path.join(ROOT, asmlib.GEN_DIR)]
    with tempfile.TemporaryDirectory() as tmp:
        for entry in os.listdir(tree):
            if entry == 'include' or entry.startswith('.'):
                continue
            os.symlink(os.path.join(tree, entry), os.path.join(tmp, entry))
        shutil.copytree(os.path.join(tree, 'include'), os.path.join(tmp, 'include'))
        blocks_by_marker, items_by_marker = {}, {}
        for rel, _, _ in REGIONS:
            path = os.path.join(tmp, rel)
            lines = open(path, encoding='utf-8').read().split('\n')
            out = []
            depth, start = 0, None
            stack = []   # [kind, name, marker number or None]
            for i, line in enumerate(lines):
                c = code(line)
                if VIRTUAL_RE.match(c):
                    if depth == 0:
                        start = i + 1
                    depth += 1
                    out.append(line)
                    continue
                if END_RE.match(c):
                    depth -= 1
                    if depth == 0:
                        name = f'CheckWRAMEnd{len(blocks_by_marker)}'
                        blocks_by_marker[name] = (rel, start)
                        out.append(f'    {name} = *')
                    out.append(line)
                    continue
                inside = any(k in ('brept', 'union', 'struct') for k, _, _ in stack)
                m = ITEM_RE.match(c)
                o = OPEN_RE.match(c)
                if m and not inside and depth:
                    n = len(items_by_marker)
                    path_name = '.'.join([nm for _, nm, _ in stack if nm] + [m.group(2)])
                    if m.group(3) == 'brept':
                        path_name += '[0]'   # a .brept name is a list: its first entry
                    items_by_marker[n] = (path_name, rel, i + 1)
                    out.append(f'{m.group(1)}.warn format("CheckWRAMItemStart{n} = $%06X", *)')
                    out.append(line)
                    if o:
                        stack.append([o.group(1), m.group(2), n])
                    else:
                        out.append(f'{m.group(1)}.warn format("CheckWRAMItemEnd{n} = $%06X", *)')
                    continue
                out.append(line)
                if o:
                    stack.append([o.group(1), None, None])
                elif CLOSE_RE.match(c) and stack:
                    kind, nm, n = stack.pop()
                    if n is not None:
                        out.append(f'    .warn format("CheckWRAMItemEnd{n} = $%06X", *)')
            open(path, 'w', encoding='utf-8').write('\n'.join(out))
        # Not labels.txt: the links above would write through to the real one.
        labels = os.path.join(tmp, 'check_wram_labels.txt')
        res = subprocess.run([tass, *check_overlaps.ASFLAGS, *flags,
                              '-q', '-o', os.path.join(tmp, 'out.sfc'),
                              '-l', labels, 'build.asm'], cwd=tmp, capture_output=True, text=True)
        if res.returncode != 0:
            sys.exit(res.stdout + res.stderr)
        block_end, starts, item_ends = {}, {}, {}
        # Block ends are labels; items' ends are warnings (a label in a .block is not listed).
        for line in open(labels, encoding='utf-8').read().split('\n') + res.stderr.split('\n') + res.stdout.split('\n'):
            m = re.search(r'(CheckWRAMEnd\d+|CheckWRAMItem(Start|End)(\d+))\s*=\s*\$([0-9a-fA-F]+)', line)
            if not m:
                continue
            value = int(m.group(4), 16)
            if m.group(2) == 'Start':
                starts[int(m.group(3))] = value
            elif m.group(2) == 'End':
                item_ends[int(m.group(3))] = value
            else:
                block_end[blocks_by_marker[m.group(1)]] = value
    items = [(nm, starts[n], item_ends[n], rel, line)
             for n, (nm, rel, line) in items_by_marker.items() if n in starts and n in item_ends]
    return block_end, items


def ends():
    """{(file, line): end address} for every top-level block."""
    return measure()[0]


def symbolize(rel, prefixes, items, dry_run=False):
    """Rewrite rel's raw addresses inside prefixed items as names; return (done, left)."""
    cands = [it for it in items if it[0].split('.')[0].startswith(tuple(prefixes))]
    path = os.path.join(ROOT, rel)
    lines = open(path, encoding='utf-8').read().split('\n')
    done, left = [], []

    def it_start(a):
        # The start of the innermost allowed item holding a (or -1).
        inside = [it for it in cands if it[1] <= a < it[2]]
        return max((it[1] for it in inside), default=-1)

    def name_for(a, indexed):
        # An indexed base a byte or a word before an item is that item: a loop
        # that counts X down to 1 or 2 (sta aBuffer - 2,x).
        if indexed:
            for k in (1, 2, 3):
                after = [it for it in cands if it[1] == a + k]
                if not after and any(it[1] == a + k and it[1] > it_start(a) for it in items):
                    return None   # the base of an item the prefixes leave out
                if after:
                    big = max(e - s for _, s, e, _, _ in after)
                    outer = {it[0] for it in after if it[2] - it[1] == big}
                    if len(outer) == 1:
                        return f'{outer.pop()} - {k}'
        inside = [it for it in cands if it[1] <= a < it[2]]
        if not inside:
            return None
        small = min(e - s for _, s, e, _, _ in inside)
        inner = {it[0]: it for it in inside if it[2] - it[1] == small}
        if len(inner) != 1:
            return None
        name, start, _, _, _ = next(iter(inner.values()))
        off = a - start
        return name if not off else f'{name} + {off}' if off < 16 else f'{name} + ${off:X}'

    def sub(m):
        a = int(m.group(1), 16)
        indexed = bool(re.match(r'\s*,\s*[xXyY]\b', m.string[m.end():]))
        new = name_for(a, indexed) if a >= 0x7E2000 else None
        (done if new else left).append((m.group(1), new))
        return new or m.group(0)

    banks = label_banks()
    bank = None

    def sub_b(m):
        # $XXXX,b with the data bank in $7E/$7F: <>name,b, the codebase's way of
        # reading a bank $7E/$7F name through the data bank.
        a = (bank << 16) | int(m.group(1), 16)
        indexed = bool(re.match(r'\s*,\s*[xXyY]\b', m.string[m.end():]))
        new = name_for(a, indexed) if a >= 0x7E2000 else None
        (done if new else left).append((f'{a:06X}', new))
        if not new:
            return m.group(0)
        return f'<>{new},b' if re.fullmatch(r'[\w.]+', new) else f'<>({new}),b'

    for i, line in enumerate(lines):
        c, sep, comment = line.partition(';')
        d = DATABANK_RE.match(c)
        if d:
            v = d.group(1)
            bank = (int(v[1:], 16) if v.startswith('$') else
                    banks.get(v[1:]) if v.startswith('`') else None)
        new = LIT_RE.sub(sub, c)
        if bank in (0x7E, 0x7F) and not d:
            new = BANK_REL_RE.sub(sub_b, new)
        if new != c:
            lines[i] = new + sep + comment
    if not dry_run:
        open(path, 'w', encoding='utf-8').write('\n'.join(lines))
    return done, left


DATABANK_RE = re.compile(r'^\s*\.databank\s+(\S+)')
BANK_REL_RE = re.compile(r'(?<![\w$])\$([0-9A-Fa-f]{4})\s*,\s*b\b')


def label_banks():
    """{label: bank} from the build's labels.txt (the language's, with --lang), for
    `.databank `label`; empty if it has not been built."""
    path = os.path.join(ROOT, 'labels.txt') if LANG == 'jpn' else os.path.join(ROOT, '.build', LANG, 'labels.txt')
    banks = {}
    if os.path.exists(path):
        for line in open(path, encoding='utf-8'):
            p = line.split()
            if len(p) == 3 and p[0] == 'al':
                banks.setdefault(p[2].lstrip('.'), int(p[1], 16) >> 16)
    return banks


def scan_literals():
    """{engine file: sorted addresses} for raw $7E/$7F addresses in engine/: long
    ones ($7ECCE2), and 16-bit ones read through the data bank ($CCE2,b) where the
    routine says the data bank is $7E or $7F (.databank $7E, or `label in that bank),
    from $7E2000 on."""
    found = {}
    banks = label_banks()
    for path in sorted(glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True)):
        rel = os.path.relpath(path, ROOT).replace(os.sep, '/')
        addrs = set()
        bank = None
        for line in open(path, encoding='utf-8'):
            c = code(line)
            for m in LIT_RE.finditer(c):
                addrs.add(m.group(1).upper())
            d = DATABANK_RE.match(c)
            if d:
                v = d.group(1)
                bank = (int(v[1:], 16) if v.startswith('$') else
                        banks.get(v[1:]) if v.startswith('`') else None)
                continue
            if bank in (0x7E, 0x7F):
                for m in BANK_REL_RE.finditer(c):
                    # Below $2000 in bank $7E is the low-RAM mirror, or an offset
                    # into a structure X points to ($0012,b,x): not counted.
                    if bank == 0x7F or int(m.group(1), 16) >= 0x2000:
                        addrs.add(f'{bank:02X}{m.group(1).upper()}')
        if addrs:
            found[rel] = sorted(addrs)
    return found


def literal_reach(literals):
    """Every RAM byte a raw literal may reach: itself, and 256 bytes on if indexed."""
    reach = set()
    for path in sorted(glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True)):
        for line in open(path, encoding='utf-8'):
            c = code(line)
            for m in LIT_RE.finditer(c):
                a = int(m.group(1), 16)
                indexed = re.match(r'\s*,\s*[xXyY]\b', c[m.end():])
                for b in range(a, a + (256 if indexed else 3)):
                    reach.add(b if b >= 0x7E2000 else b - 0x7E0000)
    return reach


def read_baseline():
    out = {}
    if os.path.isfile(BASELINE):
        for line in open(BASELINE, encoding='utf-8'):
            line = line.split('#', 1)[0].split()
            if len(line) >= 2:
                out[line[0]] = set(line[1:])
    return out


def write_baseline(found):
    with open(BASELINE, 'w', encoding='utf-8') as f:
        f.write('# Raw $7E/$7F addresses engine/ already used when tools/check_wram.py came in:\n'
                '# file, then its addresses. New code names its RAM in include/wram/ instead.\n'
                '# Rewrite with tools/check_wram.py --write-baseline after naming some.\n')
        for rel, addrs in sorted(found.items()):
            f.write(rel + ' ' + ' '.join(addrs) + '\n')


def free_runs(spans, reach, minimum):
    """Runs of at least minimum bytes in each region that no span or literal covers."""
    out = []
    for rel, lo, hi in REGIONS:
        used = bytearray(hi - lo)
        for s, e in spans:
            s, e = max(s, lo), min(e, hi)
            if s < e:
                used[s - lo:e - lo] = b'\x01' * (e - s)
        for a in reach:
            if lo <= a < hi:
                used[a - lo] = 1
        if lo <= STACK[0] < hi:
            used[STACK[0] - lo:STACK[1] - lo] = b'\x01' * (STACK[1] - STACK[0])
        for m in re.finditer(rb'\x00+', bytes(used)):
            if m.end() - m.start() >= minimum:
                out.append((rel, lo + m.start(), lo + m.end()))
    return out


WATCH_LUA = r'''
for i = 0, 0x1FFF do emu.write(i, 0, emu.memType.snesSaveRam) end
local runs = { %(runs)s }
local hits, first = {}, {}
local frame = 0
local clear_lo, clear_hi = %(clear_lo)d, %(clear_hi)d
for i, r in ipairs(runs) do
  hits[i] = 0
  emu.addMemoryCallback(function(addr, val)
    local s = emu.getState()
    local pc = (s["cpu.k"] or 0) * 65536 + (s["cpu.pc"] or 0)
    if pc >= clear_lo and pc < clear_hi then return end
    hits[i] = hits[i] + 1
    if first[i] == nil then
      first[i] = string.format("%%06X wrote $%%05X", pc, addr)
    end
  end, emu.callbackType.write, r[1], r[2], emu.cpuType.snes, emu.memType.snesWorkRam)
end
emu.addEventCallback(function()
  frame = frame + 1
  if frame == %(frames)d then
    for i, r in ipairs(runs) do
      print(string.format("WATCH %%d %%d %%s", i, hits[i], first[i] or "-"))
    end
    emu.stop(0)
  end
end, emu.eventType.endFrame)
'''


def clear_routine(labels):
    """(start, end) of rlColdResetClearMemory: up to the next label after it."""
    addrs = {}
    for line in open(labels, encoding='utf-8'):
        m = re.match(r'^al\s+([0-9a-fA-F]+)\s+\.(\S+)$', line)
        if m:
            if ':' not in m.group(2):
                addrs[m.group(2)] = int(m.group(1), 16)
            continue
        m = re.match(r'^([^\s:]+)\s*=\s*\$([0-9a-fA-F]+)\s*$', line)
        if m:
            addrs[m.group(1)] = int(m.group(2), 16)
    lo = addrs['rlColdResetClearMemory']
    return lo, min(a for a in addrs.values() if a > lo)


def watch(rom, frames, runs, labels):
    """{run index: (writes, first writer)} for the runs ROM writes in frames frames."""
    import mesen_boot
    clear_lo, clear_hi = clear_routine(labels)
    mesen = mesen_boot.find_mesen(None)
    if not mesen:
        sys.exit('Mesen not found')
    phys = lambda a: a if a < 0x2000 else a - 0x7E0000
    lua = WATCH_LUA % {'frames': frames, 'clear_lo': clear_lo, 'clear_hi': clear_hi,
                       'runs': ', '.join(f'{{{phys(s)}, {phys(e) - 1}}}' for _, s, e in runs)}
    with tempfile.TemporaryDirectory() as tmp:
        script = os.path.join(tmp, 'watch.lua')
        open(script, 'w').write(lua)
        # Mesen's test runner stops a script after 100 seconds unless told otherwise.
        limit = frames // 100 + 120
        res = subprocess.run([mesen, '--testrunner', f'--timeout={limit}', os.path.abspath(rom), script],
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
                             errors='replace', timeout=limit + 60)
    out = {}
    for line in res.stdout.splitlines():
        if line.startswith('WATCH '):
            _, i, n, who = line.split(' ', 3)
            out[int(i) - 1] = (int(n), who)
    if len(out) != len(runs):
        sys.exit('Mesen printed no result:\n' + res.stdout[-2000:])
    return out


def self_test():
    spans = [(0x7F0000, 0x7F0010), (0x7F0008, 0x7F0020), (0x7F0040, 0x7F0050)]
    runs = [r for r in free_runs(spans, {0x7F0030}, 8) if r[0].endswith('Bank7F.h')]
    assert runs[0] == ('include/wram/Bank7F.h', 0x7F0020, 0x7F0030), runs
    assert runs[1] == ('include/wram/Bank7F.h', 0x7F0031, 0x7F0040), runs
    assert LIT_RE.findall(code('  sta $7F83F7,x ; $7E0000')) == ['7F83F7']
    with tempfile.TemporaryDirectory() as tmp:
        vice = os.path.join(tmp, 'vice.txt')
        open(vice, 'w').write('al 808000 .rlColdResetClearMemory\n'
                               'al 808010 .rlColdResetClearMemory:_loop\n'
                               'al 808020 .rlNextRoutine\n')
        assert clear_routine(vice) == (0x808000, 0x808020)
        tass = os.path.join(tmp, 'tass.txt')
        open(tass, 'w').write('rlColdResetClearMemory = $808000\n'
                               'rlNextRoutine = $808020\n')
        assert clear_routine(tass) == (0x808000, 0x808020)
    print('self-test OK')


def fmt(a):
    return f'${a:06X}' if a >= 0x7E0000 else f'${a:04X}'


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--free', nargs='?', type=int, const=16, metavar='MIN')
    ap.add_argument('--blocks', action='store_true')
    ap.add_argument('--watch', metavar='ROM')
    ap.add_argument('--symbolize', metavar='FILE')
    ap.add_argument('--prefix', nargs='+', default=[])
    ap.add_argument('--dry-run', action='store_true')
    ap.add_argument('--frames', type=int, default=36000)
    ap.add_argument('--labels', default='labels.txt')
    ap.add_argument('--write-baseline', action='store_true')
    ap.add_argument('--self-test', action='store_true')
    ap.add_argument('--lang', default='jpn',
                    help='measure the RAM blocks in the build of LANG (build.py --lang LANG first); default jpn')
    args = ap.parse_args()
    global LANG
    LANG = args.lang
    if args.self_test:
        return self_test()

    if args.symbolize:
        if not args.prefix:
            ap.error('--symbolize needs --prefix')
        done, left = symbolize(args.symbolize, args.prefix, measure()[1], args.dry_run)
        for lit, new in sorted(set(done)):
            print(f'  ${lit} -> {new}')
        print(f'{args.symbolize}: {len(done)} address(es) named, {len(left)} left'
              + (' (dry run)' if args.dry_run else ''))
        if left:
            print('  left: ' + ' '.join(sorted({'$' + l for l, _ in left})))
        return 0

    errors = []
    found = scan_literals()
    if args.write_baseline:
        write_baseline(found)
        print(f'Wrote {os.path.relpath(BASELINE, ROOT)}: {sum(map(len, found.values()))} addresses in {len(found)} files')
        return 0

    bl = blocks()
    region = {rel: (lo, hi) for rel, lo, hi in REGIONS}
    prev = {}
    for rel, n, start in bl:
        lo, hi = region[rel]
        if not lo <= start < hi:
            errors.append(f'{rel}:{n}: .virtual {fmt(start)} is outside {fmt(lo)}-{fmt(hi - 1)}')
        if rel in prev and start < prev[rel]:
            errors.append(f'{rel}:{n}: .virtual {fmt(start)} comes after {fmt(prev[rel])}: keep the blocks in address order')
        prev[rel] = start

    baseline = read_baseline()
    new = [(rel, a) for rel, addrs in found.items() for a in addrs if a not in baseline.get(rel, ())]
    for rel, a in new:
        errors.append(f'{rel}: raw ${a}: name it in include/wram/ (or, once named elsewhere, '
                      'run --write-baseline)')

    if args.watch and args.free is None:
        args.free = 16
    if args.blocks or args.free is not None or not errors:
        end = ends()
        spans = []
        for rel, n, start in bl:
            e = end[(rel, n)]
            spans.append((start, e))
            hi = region[rel][1]
            if e > hi:
                errors.append(f'{rel}:{n}: the block at {fmt(start)} runs to {fmt(e - 1)}, past {fmt(hi - 1)}')
            if args.blocks:
                print(f'{rel}:{n}: {fmt(start)}-{fmt(e - 1)} ({e - start} bytes)')
        if args.free is not None:
            runs = free_runs(spans, literal_reach(found), args.free)
            total = sum(e - s for _, s, e in runs)
            print(f'Undeclared runs of {args.free}+ bytes (candidates; see --help): {total} bytes')
            seen = watch(args.watch, args.frames, runs, args.labels) if args.watch else {}
            for i, (rel, s, e) in enumerate(runs):
                note = ''
                if args.watch:
                    n, who = seen[i]
                    note = f'  written {n} times, first by {who}' if n else '  not written'
                print(f'  {fmt(s)}-{fmt(e - 1)}  {e - s:6d} bytes  {rel}{note}')

    for e in errors:
        print(f'ERROR: {e}', file=sys.stderr)
    if errors:
        return 1
    print(f'OK: {len(bl)} blocks in order; {sum(map(len, found.values()))} known raw addresses, 0 new')
    return 0


if __name__ == '__main__':
    sys.exit(main())
