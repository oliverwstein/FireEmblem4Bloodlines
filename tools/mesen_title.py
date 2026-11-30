#!/usr/bin/env python3
"""Capture the title intro's captions headless in Mesen 2.

usage: tools/mesen_title.py ROM OUT_DIR [--mesen PATH]

Boots ROM with SRAM zeroed and no input, and lets the title intro play
(docs/reference/title.md). Each time rlShowNextTitleCaption moves on
(bTitleCaption, $7FD8AB) it waits for the caption to fade in, that is for
bTitleCaptionBrightness ($7FD073) to hold one value from 1 to $0F (not forced blank) for 20 frames,
then writes OUT_DIR/captionNN.png (the screenshot) and OUT_DIR/captionNN.cgram
(512 bytes). captions.png stacks the bottom 40 lines of every shot, which
hold the caption strip (scanlines 189 and down). Stops after 13 captions,
or at frame 12000.

Uses Mesen's --testrunner mode, as tools/mesen_screens.py does; Lua file
access is off by default, so the results come back as hex on stdout.
"""
import argparse
import os
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mesen_boot import find_mesen  # noqa: E402

CAPTIONS = 13
CAPTION = 0x1D8AB      # bTitleCaption, $7FD8AB, as a work RAM offset
BRIGHTNESS = 0x1D073   # bTitleCaptionBrightness, $7FD073

LUA = r'''
for i = 0, 0x1FFF do emu.write(i, 0, emu.memType.snesSaveRam) end
local f, last, since, held, value, n = 0, nil, nil, 0, -1, 0
local function hex(s) local h = {} for i = 1, #s do h[#h+1] = string.format("%%02x", s:byte(i)) end return table.concat(h) end
local function dump(mt, k) local h = {} for i = 0, k-1 do h[#h+1] = string.format("%%02x", emu.read(i, mt)) end return table.concat(h) end
emu.addEventCallback(function() emu.setInput({}, 0) end, emu.eventType.inputPolled)
emu.addEventCallback(function()
  f = f + 1
  local c = emu.read(%(caption)d, emu.memType.snesWorkRam)
  local b = emu.read(%(brightness)d, emu.memType.snesWorkRam)
  if last == nil then last = c end
  if c ~= last then last = c; since = f; held = 0; value = -1 end
  if since then
    if b ~= 0 and b < 0x80 and b == value then held = held + 1 else held = 0; value = b end
    if held == 20 then
      n = n + 1
      local name = string.format("caption%%02d", n)
      print(string.format("CAP %%s frame=%%d brightness=%%02X", name, f, b))
      print("CGRAM " .. name .. " " .. dump(emu.memType.snesCgRam, 0x200))
      print("SHOT " .. name .. " " .. hex(emu.takeScreenshot()))
      since = nil
      if n == %(captions)d then emu.stop(0) end
    end
  end
  if f > 12000 then print("CAP stopped at frame 12000"); emu.stop(1) end
end, emu.eventType.endFrame)
'''


def capture(rom, out_dir, mesen):
    os.makedirs(out_dir, exist_ok=True)
    with tempfile.NamedTemporaryFile('w', suffix='.lua', delete=False) as f:
        f.write(LUA % {'caption': CAPTION, 'brightness': BRIGHTNESS, 'captions': CAPTIONS})
        script = f.name
    try:
        res = subprocess.run([mesen, '--testrunner', os.path.abspath(rom), script],
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                             text=True, errors='replace', timeout=900)
    finally:
        os.remove(script)
    shots = []
    for line in res.stdout.splitlines():
        p = line.split(' ', 2)
        if p[0] == 'CAP':
            print(line[4:])
        elif p[0] in ('CGRAM', 'SHOT') and len(p) == 3:
            ext = '.png' if p[0] == 'SHOT' else '.cgram'
            path = os.path.join(out_dir, p[1] + ext)
            with open(path, 'wb') as f:
                f.write(bytes.fromhex(p[2]))
            if ext == '.png':
                shots.append(path)
    if shots:
        from PIL import Image
        ims = [Image.open(s) for s in shots]
        w, h = ims[0].size
        strip = 40 * h // 224
        out = Image.new('RGB', (w, strip * len(ims)))
        for i, im in enumerate(ims):
            out.paste(im.crop((0, h - strip, w, h)), (0, i * strip))
        out.save(os.path.join(out_dir, 'captions.png'))
    print(f'{len(shots)} of {CAPTIONS} captions captured in {out_dir}')
    return len(shots) == CAPTIONS


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('rom')
    ap.add_argument('out_dir')
    ap.add_argument('--mesen')
    args = ap.parse_args()
    mesen = find_mesen(args.mesen)
    if not mesen:
        sys.exit(2)
    sys.exit(0 if capture(args.rom, args.out_dir, mesen) else 1)


if __name__ == '__main__':
    main()
