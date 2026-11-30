#!/usr/bin/env python3
"""Capture the two anti-tamper warning screens headless in Mesen 2.

usage: tools/mesen_warnings.py ROM OUT_DIR [--mesen PATH]

The warning screens (docs/reference/frame.md, "The anti-tamper hang") show
when the reset signature matches. Before the first instruction this copies
the signature ($88/8888-$88/8907) into WRAM $1E00-$1E7F, so the boot takes
the real anti-tamper path: with SRAM zeroed there is no mark, so it writes
the mark and shows the first screen; 120 frames later the script writes
OUT_DIR/abnormality.png and soft-resets, which (the signature still in WRAM,
the mark now in SRAM) shows the second screen, OUT_DIR/piracy.png. A few
seconds. Calling the screens' routines from the main loop instead shows
garbage: they need the boot's state.
"""
import argparse
import os
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mesen_boot import find_mesen  # noqa: E402

SCREENS = ['abnormality', 'piracy']

LUA = r'''
for i = 0, 0x1FFF do emu.write(i, 0, emu.memType.snesSaveRam) end
local function arm()
  for i = 0, 0x7F do emu.write(0x1E00 + i, emu.read(0x888888 + i, emu.memType.snesMemory), emu.memType.snesWorkRam) end
end
arm()
local f, n = 0, 0
local function hex(s) local h = {} for i = 1, #s do h[#h+1] = string.format("%02x", s:byte(i)) end return table.concat(h) end
emu.addEventCallback(function() emu.setInput({}, 0) end, emu.eventType.inputPolled)
emu.addEventCallback(function()
  f = f + 1
  if f == 120 then
    n = n + 1
    print("SHOT " .. n .. " " .. hex(emu.takeScreenshot()))
    if n == 2 then emu.stop(0) return end
    f = 0
    emu.reset()
  end
end, emu.eventType.endFrame)
'''


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('rom')
    ap.add_argument('out_dir')
    ap.add_argument('--mesen')
    args = ap.parse_args()
    mesen = find_mesen(args.mesen)
    if not mesen:
        sys.exit(2)
    os.makedirs(args.out_dir, exist_ok=True)
    with tempfile.NamedTemporaryFile('w', suffix='.lua', delete=False) as f:
        f.write(LUA)
        script = f.name
    try:
        res = subprocess.run([mesen, '--testrunner', os.path.abspath(args.rom), script],
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                             text=True, errors='replace', timeout=300)
    finally:
        os.remove(script)
    done = 0
    for line in res.stdout.splitlines():
        p = line.split(' ', 2)
        if p[0] == 'SHOT' and len(p) == 3:
            name = SCREENS[int(p[1]) - 1]
            open(os.path.join(args.out_dir, name + '.png'), 'wb').write(bytes.fromhex(p[2]))
            done += 1
    print(f'{done} of {len(SCREENS)} screens in {args.out_dir}')
    sys.exit(0 if done == len(SCREENS) else 1)


if __name__ == '__main__':
    main()
