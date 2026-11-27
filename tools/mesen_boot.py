#!/usr/bin/env python3
"""Run ROMs headless in Mesen 2 and compare what they leave in WRAM.

usage: tools/mesen_boot.py ROM [ROM2] [--frames N] [--mesen PATH]

Starts each ROM with SRAM zeroed (Mesen fills it with random bytes otherwise,
and the game copies the saved options from it at boot), lets it run N frames
(default 1800, about 30 seconds of boot, logo and intro), and prints where the
CPU is and a hash of each 256-byte WRAM block. With two ROMs it lists the
blocks that differ. Block $7E1F00 (the stack and the reset signature) differs
between two runs of the same ROM, so it is left out of the comparison.

Exit status: 0 if the ROMs match (or one ROM ran), 1 if they differ, 2 if
Mesen is missing or a run printed nothing.

Uses Mesen's --testrunner mode, which runs a Lua script with no window. Lua
file access is off by default in Mesen, so the script prints its results.
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile

MESEN_CANDIDATES = [
    '/Applications/Mesen.app/Contents/MacOS/Mesen',
    'Mesen', 'Mesen.exe',
]
NOISY_BLOCKS = {0x1F}   # 256-byte WRAM blocks that differ run to run

LUA = r'''
for i = 0, 0x1FFF do emu.write(i, 0, emu.memType.snesSaveRam) end
local f = 0
emu.addEventCallback(function()
  f = f + 1
  if f == %(frames)d then
    local s = emu.getState()
    print(string.format("BOOT pc %%02X:%%04X", s["cpu.k"] or 0, s["cpu.pc"] or 0))
    local line = {}
    for blk = 0, 0x1FF do
      local h = 0
      for i = 0, 0xFF do h = (h * 31 + emu.read(blk * 256 + i, emu.memType.snesWorkRam)) %% 65521 end
      line[#line + 1] = string.format("%%04X", h)
    end
    print("BOOT wram " .. table.concat(line, " "))
    emu.stop(0)
  end
end, emu.eventType.endFrame)
'''


def find_mesen(given):
    for c in ([given] if given else MESEN_CANDIDATES):
        p = c if os.path.isfile(c) else shutil.which(c)
        if p:
            return p
    return None


def run(mesen, rom, frames):
    """Return (pc, [block hashes]) for one ROM, or None."""
    with tempfile.NamedTemporaryFile('w', suffix='.lua', delete=False) as f:
        f.write(LUA % {'frames': frames})
        script = f.name
    try:
        res = subprocess.run([mesen, '--testrunner', os.path.abspath(rom), script],
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                             text=True, errors='replace', timeout=frames // 6 + 120)
    finally:
        os.remove(script)
    pc = blocks = None
    for line in res.stdout.splitlines():
        if line.startswith('BOOT pc '):
            pc = line.split()[2]
        elif line.startswith('BOOT wram '):
            blocks = line.split()[2:]
    return (pc, blocks) if pc and blocks else None


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('roms', nargs='+', metavar='ROM')
    ap.add_argument('--frames', type=int, default=1800)
    ap.add_argument('--mesen')
    args = ap.parse_args()
    if len(args.roms) > 2:
        ap.error('one or two ROMs')
    mesen = find_mesen(args.mesen)
    if not mesen:
        print('Mesen not found (pass --mesen PATH)', file=sys.stderr)
        return 2
    results = []
    for rom in args.roms:
        r = run(mesen, rom, args.frames)
        if not r:
            print(f'{rom}: no result from Mesen', file=sys.stderr)
            return 2
        print(f'{rom}: frame {args.frames}, CPU at ${r[0]}')
        results.append(r)
    if len(results) == 1:
        return 0
    diff = [i for i, (x, y) in enumerate(zip(results[0][1], results[1][1]))
            if x != y and i not in NOISY_BLOCKS]
    if diff:
        print('WRAM blocks that differ: ' + ', '.join(f'${0x7E0000 + i * 256:06X}' for i in diff))
        return 1
    print('WRAM matches (except the stack block $7E1F00)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
