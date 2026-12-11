#!/usr/bin/env python3
"""Check the dialogue stubs of a language build against the scripts they run.

usage: tools/dialogue_stubs.py ROM LABELS [-v]

For a language, build.py replaces each moved dialogue script with a stub
(DIALOGUE_SET_TEXT to its copy in banks $50-$6F, DIALOGUE_EOF, and the
script's first DIALOGUE_LOAD_PORTRAIT, never run). For every copy label
dialogueExHiROM_X in LABELS (a 64tass VICE label file), this finds the stubs
that point at it and checks, on the ROM's bytes:

  - the stub is DIALOGUE_SET_TEXT (00 2A) to the copy, then DIALOGUE_EOF (01);
  - the copy does not cross a bank (the engine steps through a script with
    16-bit increments) and ends where its _End label says;
  - rlDialogueFindPortraitIDInText / rlDialogueFindRawPortraitIDInText, run on
    the stub, find the portrait they find on the copy: both scan up to 256
    bytes from the start for the word $3F00 (the bytes 00 3F) and take the
    word after it, past the script's end if need be. The battle scene, the
    only caller, scans quotes, which open with their portrait; the stub
    repeats it after its DIALOGUE_EOF. A copy with no portrait of its own in
    reach gives whatever follows it, for the copy, the stub and the vanilla
    script alike; those are counted, not compared (-v lists them). The battle
    scene's messages, scanned and without a portrait, stay in place (build.py).

A script the language adds, with no Japanese script of its name, has no stub:
code of the language's own runs it, such as an event override that gives it to
WM_DIALOGUE (locales/<lang>/events/). Such a copy passes if its address is
written as a 24-bit pointer somewhere outside the copies (-v lists where);
otherwise nothing runs it.

Exits 1 on an error. `python3 build.py --lang LANG test` runs it.
"""
import struct
import sys


def rom_offset(addr):
    bank = addr >> 16
    if 0x40 <= bank <= 0x7D:
        return addr                      # ExHiROM: file $400000-$7DFFFF
    if 0x80 <= bank <= 0xFF:
        return addr & 0x3FFFFF
    raise ValueError(f'${addr:06X} is not a ROM address')


def scan_portrait(rom, off, limit=0x100):
    """What the portrait scanners return for a script at file offset off;
    with a limit under 256, only a portrait in the first limit bytes counts."""
    y = 0
    end = min(limit, 0x100)
    while y < end and off + y + 3 < len(rom):
        word = struct.unpack_from('<H', rom, off + y)[0]
        if word == 0x3F00:
            return struct.unpack_from('<H', rom, off + y + 2)[0]
        y += 1
    return 0


def direct_refs(rom, addr, spans):
    """File offsets outside the copies (spans) where addr is written as 3 bytes."""
    key, out, i = addr.to_bytes(3, 'little'), [], rom.find(addr.to_bytes(3, 'little'))
    while i >= 0:
        if not any(a <= i < b for a, b in spans):
            out.append(i)
        i = rom.find(key, i + 1)
    return out


def main():
    verbose = '-v' in sys.argv[3:]
    if len(sys.argv) not in (3, 4):
        sys.exit(__doc__.split('\n\n')[1])
    rom = open(sys.argv[1], 'rb').read()
    labels = {}
    for line in open(sys.argv[2], encoding='utf-8'):
        p = line.split()
        if len(p) == 3 and p[0] == 'al':
            labels[p[2].lstrip('.')] = int(p[1], 16)
    copies = {n: a for n, a in labels.items() if n.startswith('dialogueExHiROM_') and not n.endswith('_End')}
    by_target = {}
    # A stub is any label whose bytes are 00 2A <copy address>.
    for name, addr in labels.items():
        if not name.startswith('dialogue') or name.startswith('dialogueExHiROM_'):
            continue
        try:
            off = rom_offset(addr)
        except ValueError:
            continue
        if rom[off:off + 2] == b'\x00\x2A':
            target = int.from_bytes(rom[off + 2:off + 5], 'little')
            by_target.setdefault(target, []).append((name, off))
    copy_spans = [(rom_offset(a), rom_offset(labels[n + '_End'])) for n, a in copies.items()
                  if n + '_End' in labels]
    errors, notes, direct = [], [], []
    for name, addr in sorted(copies.items(), key=lambda kv: kv[1]):
        end = labels.get(name + '_End')
        if end is None:
            errors.append(f'{name}: no {name}_End label')
            continue
        if addr >> 16 != (end - 1) >> 16:
            errors.append(f'{name}: ${addr:06X}-${end - 1:06X} crosses a bank')
        stubs = by_target.get(addr, [])
        if not stubs:
            refs = direct_refs(rom, addr, copy_spans)
            if refs:
                direct.append(f'{name}: no stub; run from ' + ', '.join(f'file ${r:06X}' for r in refs))
            else:
                errors.append(f'{name}: no stub runs it, and nothing else points at it')
        for stub, off in stubs:
            if rom[off + 5] != 0x01:
                errors.append(f'{stub}: DIALOGUE_SET_TEXT is not followed by DIALOGUE_EOF')
            # Only the copy's own portrait (in its own bytes, in reach) is
            # its; past its end the scan finds whatever follows, which differs
            # between the copy, the stub and the vanilla script anyway.
            want = scan_portrait(rom, rom_offset(addr), end - addr)
            got = scan_portrait(rom, off)
            if want == 0:
                notes.append(f'{stub}: no portrait of its own in reach; the scan finds ${got:04X} after it')
            elif want != got:
                errors.append(f'{stub}: the portrait scan finds ${got:04X} on the stub, ${want:04X} on {name}')
    if verbose:
        for n in notes + direct:
            print('note: ' + n)
    for e in errors:
        print('ERROR: ' + e, file=sys.stderr)
    n_stubs = sum(len(by_target.get(a, [])) for a in copies.values())
    print(f'{len(copies)} moved script(s), {n_stubs} stub(s) checked; '
          f'{len(notes)} have no portrait of their own in reach'
          + (f'; {len(direct)} added script(s) run without a stub' if direct else ''))
    return 1 if errors else 0


if __name__ == '__main__':
    sys.exit(main())
