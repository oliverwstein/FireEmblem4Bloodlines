#!/usr/bin/env python3
"""Capture the epilogue's ranking screen headless in Mesen 2, from the Prologue.

usage: tools/mesen_rankings.py ROM STATE OUT_DIR [--mesen PATH]

STATE is an idle-Prologue-map savestate of ROM, as tools/mesen_screens.py
--state writes it. The ranking screen is the end of the epilogue's part 2
(docs/reference/epilogue.md), which only the final chapter's ending event
reaches, so this starts the epilogue by hand: after loading STATE, at the
next entry to rlMainLoopWaitForVBlank (which begins with rep #$30, so 16-bit
registers are safe there) it does what a jsl would, pushing a return to that
same entry and jumping to rlStartEpilogue. That sets wEpiloguePart to 0 and
fades to rsOpenEpilogueScreen; the script holds wEpiloguePart ($08DA) at 2
until the ranking screen starts, so the play record runs and then the
rankings, with whatever the Prologue's save gives them. When
rlShowEpilogueRankingScreen runs it writes OUT_DIR/rankings.png 60 frames
later and OUT_DIR/rankings_time.png 900 frames later, once the TIME and CLEAR
row is up (384 frames after the fade-in). The run takes about a minute.

The addresses come from the ROM's labels file (.build/<lang>/labels.txt for
a localized ROM, labels.txt for jpn), so the script follows the build.
"""
import argparse
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import asmlib  # noqa: E402
from mesen_boot import find_mesen  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EPILOGUE_PART = 0x08DA   # wEpiloguePart

LUA = r'''
local STATE = "%(state)s"
local b = {} for i = 1, #STATE, 2 do b[#b+1] = string.char(tonumber(STATE:sub(i, i+1), 16)) end
STATE = table.concat(b)
local f, phase, hit = 0, "load", nil
local function hex(s) local h = {} for i = 1, #s do h[#h+1] = string.format("%%02x", s:byte(i)) end return table.concat(h) end
emu.addMemoryCallback(function()
  if phase == "load" then emu.loadSavestate(STATE); phase = "wait"; f = 0 return end
  if phase == "wait" and f > 30 then
    local s = emu.getState()
    local sp = s["cpu.sp"]
    local ret = 0x%(wait)06X - 1
    emu.write(sp, 0x%(wait)06X >> 16, emu.memType.snesMemory)
    emu.write(sp - 1, (ret >> 8) & 0xFF, emu.memType.snesMemory)
    emu.write(sp - 2, ret & 0xFF, emu.memType.snesMemory)
    s["cpu.sp"] = sp - 3
    s["cpu.k"] = 0x%(start)06X >> 16
    s["cpu.pc"] = 0x%(start)06X & 0xFFFF
    s["cpu.ps"] = s["cpu.ps"] & 0xCF
    emu.setState(s)
    print(string.format("START frame %%d db %%02X", f, s["cpu.dbr"] or 0))
    phase = "epilogue"
  end
end, emu.callbackType.exec, 0x%(wait)06X, 0x%(wait)06X)
emu.addMemoryCallback(function()
  if not hit then hit = f; phase = "rankings"; print("RANKINGS frame " .. f) end
end, emu.callbackType.exec, 0x%(rankings)06X, 0x%(rankings)06X)
emu.addEventCallback(function() emu.setInput({}, 0) end, emu.eventType.inputPolled)
emu.addEventCallback(function()
  f = f + 1
  if phase == "epilogue" then emu.write(%(part)d, 2, emu.memType.snesWorkRam); emu.write(%(part)d + 1, 0, emu.memType.snesWorkRam) end
  if hit and f == hit + 60 then print("SHOT rankings " .. hex(emu.takeScreenshot())) end
  if hit and f == hit + 900 then print("SHOT rankings_time " .. hex(emu.takeScreenshot())); emu.stop(0) end
  if f > 30000 then print("RANKINGS never reached"); emu.stop(1) end
end, emu.eventType.endFrame)
'''


def labels_for(rom):
    lang = asmlib.rom_lang(rom)
    path = (os.path.join(ROOT, '.build', lang, 'labels.txt') if lang not in (None, 'jpn')
            else os.path.join(ROOT, 'labels.txt'))
    out = {}
    for line in open(path):
        p = line.split()
        if len(p) == 3 and p[0] == 'al':
            out.setdefault(p[2].lstrip('.'), int(p[1], 16))
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('rom')
    ap.add_argument('state')
    ap.add_argument('out_dir')
    ap.add_argument('--mesen')
    args = ap.parse_args()
    mesen = find_mesen(args.mesen)
    if not mesen:
        sys.exit(2)
    labels = labels_for(args.rom)
    os.makedirs(args.out_dir, exist_ok=True)
    with tempfile.NamedTemporaryFile('w', suffix='.lua', delete=False) as f:
        f.write(LUA % {'state': open(args.state, 'rb').read().hex(), 'part': EPILOGUE_PART,
                       'wait': labels['rlMainLoopWaitForVBlank'], 'start': labels['rlStartEpilogue'],
                       'rankings': labels['rlShowEpilogueRankingScreen']})
        script = f.name
    try:
        res = subprocess.run([mesen, '--testrunner', os.path.abspath(args.rom), script],
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                             text=True, errors='replace', timeout=1800)
    finally:
        os.remove(script)
    shots = 0
    for line in res.stdout.splitlines():
        p = line.split(' ', 2)
        if p[0] == 'SHOT' and len(p) == 3:
            open(os.path.join(args.out_dir, p[1] + '.png'), 'wb').write(bytes.fromhex(p[2]))
            shots += 1
        elif p[0] in ('START', 'RANKINGS'):
            print(line)
    print(f'{shots} of 2 shots in {args.out_dir}')
    sys.exit(0 if shots == 2 else 1)


if __name__ == '__main__':
    main()
