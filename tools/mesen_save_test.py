#!/usr/bin/env python3
"""Save, reset, load and save again in Mesen 2, headless, and compare the saves.

usage: tools/mesen_save_test.py ROM OUT_DIR [--mesen PATH]

Drives ROM with tools/mesen_screens.py's machinery (a new game to the
Prologue map, SRAM zeroed first): on the map, saves to slot 1 (map menu,
opened with A below Sigurd, Save, A, A); resets the console in the same run, so SRAM survives; on the title
menu, Load and slot 1; back on the map, saves to slot 2. Then slot 1 and slot
2 must be the same save, byte for byte, except the play timer
(structSaveDataEntry.GameTimerLow, $7F0-$7F1) and the word after each slot
(aSRAM's wLastUsedOptions, wRankingScore...). Writes OUT_DIR/saved.png,
loaded.png, resaved.png and stdout.txt, prints the result and exits 1 on a
mismatch. The save menu takes held buttons: a 2-frame press (mesen_screens'
default) doesn't reach it, so A is pressed 8 times 2 frames apart.

Mesen maps SRAM at $30:6000 and its mirror $B0:6000 for both builds, so this
proves a save written and read through the localized builds' aSRAM at
$B0:6000 round-trips; it can't tell whether real ExHiROM hardware maps $30.
"""
import argparse
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mesen_screens as m  # noqa: E402


def hold(f0, button, n):
    return [(f0 + 2 * i, button) for i in range(n)]


def later(presses, frames):
    return [(f + frames, b) for f, b in presses]


# Select toggles the danger zone, so the map menu opens with A on a tile with no unit
# and no home castle: one tile below where the cursor rests on Sigurd at (60, 13). That
# takes MENU frames more than Select did, and every later press moves by as much. The
# load puts the cursor back there, so the second save opens the menu with A alone and
# saves the same camera and cursor as the first.
MENU = 30
OPEN_SAVE = [(10, 'down'), (10 + MENU, 'a')] + later(
    [(80, 'down'), (95, 'down'), (110, 'down'), (125, 'down'), (140, 'down'), (160, 'a')], MENU)
SAVE = OPEN_SAVE + later(hold(380, 'a', 8) + hold(480, 'a', 8), MENU)
LOAD = later([(650, 'reset')] + [(700 + 120 * i, 'start') for i in range(4)] + hold(1300, 'a', 8) + hold(1500, 'a', 8), MENU)
RESAVE = [(2300 + 2 * MENU, 'a')] + later([(2370, 'down'), (2385, 'down'), (2400, 'down'), (2415, 'down'), (2430, 'down'),
                                          (2450, 'a'), (2700, 'down')] + hold(2760, 'a', 8) + hold(2860, 'a', 8), 2 * MENU)
SCREENS = [('saved', SAVE, 640 + MENU), ('loaded', SAVE + LOAD, 2200 + MENU),
           ('resaved', SAVE + LOAD + RESAVE, 3100 + 2 * MENU)]
SLOT, TIMER = 0x800, (0x7F0, 0x7F2)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('rom')
    ap.add_argument('out_dir')
    ap.add_argument('--mesen', default=m.MESEN)
    args = ap.parse_args()
    os.makedirs(args.out_dir, exist_ok=True)

    m.FAKE_SLOTS = []
    m.SCREENS = SCREENS
    m.LUA = (m.LUA
             .replace('      if p[2] == "poke" then',
                      '      if p[2] == "reset" then\n        if f - t0 == p[1] then emu.reset() end\n'
                      '      elseif p[2] == "poke" then')
             .replace('    print("SHOT " .. s[1] .. " " .. hex(emu.takeScreenshot()))',
                      '    print("SHOT " .. s[1] .. " " .. hex(emu.takeScreenshot()))\n'
                      '    print("SRAMDUMP " .. s[1] .. " " .. dump(emu.memType.snesSaveRam, 0x2000))'))
    run = subprocess.run

    def tee(*a, **k):
        r = run(*a, **k)
        out = r.stdout if isinstance(r.stdout, str) else r.stdout.decode('utf-8', 'replace')
        with open(os.path.join(args.out_dir, 'stdout.txt'), 'w') as f:
            f.write(out)
        return r
    m.subprocess.run = tee
    if not m.capture(args.rom, args.out_dir, args.mesen):
        sys.exit('not every screen was captured')

    dumps = {}
    for line in open(os.path.join(args.out_dir, 'stdout.txt')):
        p = line.split()
        if len(p) == 3 and p[0] == 'SRAMDUMP':
            dumps[p[1]] = bytes.fromhex(p[2])
    sram = dumps['resaved']
    one, two = sram[:SLOT], sram[SLOT:2 * SLOT]
    if not any(one) or not any(two):
        print(f'FAIL: slot 1 holds {sum(map(bool, one))} bytes, slot 2 {sum(map(bool, two))}')
        return 1
    diff = [i for i in range(SLOT - 2) if one[i] != two[i] and not TIMER[0] <= i < TIMER[1]]
    if diff:
        print(f'FAIL: the saves differ at {", ".join(f"${i:03X}" for i in diff[:16])}'
              + (' ...' if len(diff) > 16 else ''))
        return 1
    print(f'OK: saved, reset, loaded and saved again; the two saves ({sum(map(bool, one))} '
          f'nonzero bytes) match except the play timer')
    return 0


if __name__ == '__main__':
    sys.exit(main())
