#!/usr/bin/env python3
"""Capture game screens headless in Mesen 2 and measure their BG3 menu text.

usage: tools/mesen_screens.py ROM OUT_DIR [--mesen PATH] [--only NAME,...] [--state FILE]
       tools/mesen_screens.py --analyze OUT_DIR

Plays ROM from a new game (SRAM zeroed), pressing A (and Start early on)
until the Prologue map is idle: wMapCursorState ($7E07D8) free (0) and none
of wMapSystemFlags' ($7E0788) event, menu, minimap or phase-setup bits
($00F0). The cursor is also free between the opening's scenes, so only that
pair counts. The buttons stop the frame it holds, and a state is saved once it
has held for 360 frames (a translated build's opening takes longer). Then, for
each screen in SCREENS loads that state, presses its buttons and, after its
wait, writes OUT_DIR/NAME.png (screenshot), NAME.vram (64 KB), NAME.cgram,
and a line in OUT_DIR/screens.txt with BGMODE, BG12NBA, BG34NBA and BG3SC
(the game's buffered copies, $7E0074-$7E007B).

--analyze reads those and prints, per screen, the BG3 tile budget for menu
text rendered as tiles:
  - the menu font (gcHiraganaFont) sits at the start of BG3's tiles on every
    screen; its tiles that only kana and kanji reach through the text
    lookup (aMenuFontBankOffsets, aMenuFontKanjiOverrides) are free in an
    English build ("free");
  - the BG3 tilemap cells that show such tiles, per 32x28 visible page, are
    the Japanese characters on screen ("cells"); a tile used 40+ times is a
    fill tile and is left out of both;
  - an English string in a two-row font takes 2 tiles per 8 px and runs
    about 1.5x the width of the Japanese, so "need" is cells x 3.

Savestates must be made inside an exec callback for the main CPU, so the
script hooks rlVBlank's bank-$80 entry ($80/81BD, run every frame); Lua file
access is off by default, so the dumps come back as hex on stdout.
"""
import argparse
import collections
import io
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MESEN = '/Applications/Mesen.app/Contents/MacOS/Mesen'
CURSOR_STATE = 0x07D8   # wMapCursorState
MAP_FLAGS = 0x0788      # wMapSystemFlags

# name, [(frames after the state is loaded, button), ...], frames until capture.
# A step can also be (frame, 'poke', address, word): write a word to WRAM
# ($7E0000-$7FFFFF) that frame, to put the game in a state (tests).
# Select toggles the danger zone, so the map menu opens with A on a tile with no unit
# and no home castle: one tile below where the cursor rests on Sigurd at (60, 13).
# MENU is how much longer that takes than Select did.
MENU = 30


def via_map_menu(name, steps, wait):
    """A screen reached from the map menu: steps as written for Select at frame 10, the
    menu's old button; it becomes Down there and A MENU frames on, and every later
    step and the capture move by MENU."""
    out = []
    for step in steps:
        if step[:2] == (10, 'select'):
            out += [(10, 'down'), (10 + MENU, 'a')]
        elif step[0] > 10:
            out.append((step[0] + MENU,) + tuple(step[1:]))
        else:
            out.append(step)
    return (name, out, wait + MENU)


SCREENS = [
    # 90 frames: at 30 the map has not faded in from the loaded state yet.
    ('map_idle', [], 90),
    # The cursor off its unit and back, so the unit window is drawn by the ROM
    # under test (map_idle shows the boot state's VRAM, drawn by whatever built it).
    ('map_unit_window', [(10, 'right'), (40, 'left')], 120),
    via_map_menu('main_menu', [(10, 'select')], 90),
    via_map_menu('unit_list', [(10, 'select'), (80, 'a')], 150),
    via_map_menu('unit_page2', [(10, 'select'), (80, 'a'), (160, 'right')], 230),
    via_map_menu('unit_page3', [(10, 'select'), (80, 'a'), (160, 'right'), (200, 'right')], 270),
    via_map_menu('unit_page4', [(10, 'select'), (80, 'a'), (160, 'right'), (200, 'right'), (240, 'right')], 310),
    # Sort type 7 (might) set before the window opens: its sort label.
    via_map_menu('unit_sort_label', [(5, 'poke', 0x7E5319, 7), (10, 'select'), (80, 'a')], 150),
    via_map_menu('item_list', [(10, 'select'), (80, 'down'), (100, 'a')], 170),
    # Sort mode 2 (name; wItemWindowSortMode, kept between visits) set first.
    via_map_menu('item_list_name', [(5, 'poke', 0x7E5333, 2), (10, 'select'), (80, 'down'), (100, 'a')], 170),
    via_map_menu('data_window', [(10, 'select'), (80, 'down'), (95, 'down'), (115, 'a')], 185),
    via_map_menu('skill_window', [(10, 'select'), (80, 'down'), (95, 'down'), (110, 'down'), (130, 'a')], 200),
    via_map_menu('options', [(10, 'select'), (80, 'down'), (95, 'down'), (110, 'down'), (125, 'down'), (145, 'a')], 215),
    ('status_screen', [(10, 'x')], 120),
    ('status_page2_down', [(10, 'x'), (130, 'down')], 220),
    ('status_page2_right', [(10, 'x'), (130, 'right')], 220),
    # The holy blood page (the genealogy wheel): A on the status screen.
    ('status_holy_blood', [(10, 'x'), (130, 'a')], 330),
    ('unit_command', [(10, 'r'), (60, 'a'), (110, 'a')], 200),
    ('castle_screen', [(10, 'l'), (60, 'a')], 260),
    ('castle_shop', [(10, 'l'), (60, 'a'), (260, 'a')], 420),
    # The save menu (map menu Save). Headless input doesn't reach this screen,
    # so it can't save: SRAM holds three fake slots (chapter 5 turn 12, final
    # chapter turn 999, chapter 10 turn 1; FAKE_SLOTS) whose checksums fail, so
    # the game ignores them, and the pokes mark them used in
    # aSave.aSlotDataBuffer, which the menu reads.
    via_map_menu('save_menu', [(5, 'poke', 0x7E1B11, 1), (6, 'poke', 0x7E1B13, 1), (7, 'poke', 0x7E1B15, 1),
                               (10, 'select'), (80, 'down'), (95, 'down'), (110, 'down'), (125, 'down'), (140, 'down'),
                               (160, 'a')], 360),
]

# Fake save slots in SRAM for the save menu: (slot, chapter, turn). Each sets
# structSaveDataEntry's chapter, turn and magic number; the checksum is left
# wrong, so the game treats the slot as empty until a screen pokes
# aSave.aSlotDataBuffer.
FAKE_SLOTS = [(0, 5, 12), (1, 11, 999), (2, 10, 1)]

LUA = r'''
for i = 0, 0x1FFF do emu.write(i, 0, emu.memType.snesSaveRam) end
for _, s in ipairs(%(slots)s) do
  local o = s[1] * 0x800
  emu.write(o + 1, s[2], emu.memType.snesSaveRam)
  emu.write(o + 2, s[3] & 0xFF, emu.memType.snesSaveRam); emu.write(o + 0x15, s[3] >> 8, emu.memType.snesSaveRam)
  emu.write(o + 0x7BC, 0x07, emu.memType.snesSaveRam); emu.write(o + 0x7BD, 0x92, emu.memType.snesSaveRam)
end
local SCREENS = %(screens)s
local f, phase, idx, t0, state, want = 0, "boot", 1, 0, nil, nil
local BOOTSTATE = %(bootstate)s
if BOOTSTATE then
  local b = {} for i = 1, #BOOTSTATE, 2 do b[#b+1] = string.char(tonumber(BOOTSTATE:sub(i, i+1), 16)) end
  state = table.concat(b); phase = "screen"; want = "load"; t0 = 1
  print("BOOT from saved state")
end
local sawScene, idleSince, bootAt = false, nil, nil
local function hex(s) local h = {} for i = 1, #s do h[#h+1] = string.format("%%02x", s:byte(i)) end return table.concat(h) end
local function dump(mt, n) local h = {} for i = 0, n-1 do h[#h+1] = string.format("%%02x", emu.read(i, mt)) end return table.concat(h) end
emu.addMemoryCallback(function()
  if want == "save" then state = emu.createSavestate(); want = nil
    if %(savestate)s then print("STATE " .. hex(state)) end
  elseif want == "load" then emu.loadSavestate(state); want = nil; t0 = f + 1 end
end, emu.callbackType.exec, 0x8081BD, 0x8081BD)
emu.addEventCallback(function()
  if phase == "boot" then
    if not idleSince then emu.setInput({a = (f %% 20) < 2, start = (f %% 120) < 2 and f < 4000}, 0) else emu.setInput({}, 0) end
  else
    local s = SCREENS[idx]; local inp = {}
    for _, p in ipairs(s[2]) do
      if p[2] == "poke" then
        if f - t0 == p[1] then emu.write(p[3] - 0x7E0000, p[4] & 0xFF, emu.memType.snesWorkRam); emu.write(p[3] - 0x7E0000 + 1, p[4] >> 8, emu.memType.snesWorkRam) end
      elseif f - t0 >= p[1] and f - t0 < p[1] + 2 then inp[p[2]] = true end
    end
    emu.setInput(inp, 0)
  end
end, emu.eventType.inputPolled)
emu.addEventCallback(function()
  f = f + 1
  if phase == "boot" then
    local cs = emu.read(%(cursor)d, emu.memType.snesWorkRam) + emu.read(%(cursor)d + 1, emu.memType.snesWorkRam) * 256
    local fl = emu.read(%(flags)d, emu.memType.snesWorkRam)
    if cs == 0xFFFF then sawScene = true end
    if sawScene and cs == 0 and (fl & 0xF0) == 0 then
      if not idleSince then idleSince = f end
    else idleSince = nil end
    if idleSince and f == idleSince + 360 then want = "save"; phase = "screen"; t0 = f + 1; print("BOOT idle at frame " .. idleSince) end
    if f > 40000 then print("BOOT never idle"); emu.stop(1) end
    return
  end
  local s = SCREENS[idx]
  if f - t0 == s[3] then
    local r = function(a) return emu.read(a, emu.memType.snesWorkRam) end
    print(string.format("CAP %%s BGMODE=%%02X BG12NBA=%%02X BG34NBA=%%02X BG3SC=%%02X", s[1], r(0x74), r(0x7A), r(0x7B), r(0x78)))
    print("VRAM " .. s[1] .. " " .. dump(emu.memType.snesVideoRam, 0x10000))
    print("CGRAM " .. s[1] .. " " .. dump(emu.memType.snesCgRam, 0x200))
    print("SHOT " .. s[1] .. " " .. hex(emu.takeScreenshot()))
    idx = idx + 1
    if idx > #SCREENS then emu.stop(0) return end
    want = "load"; t0 = f + 1
  end
end, emu.eventType.endFrame)
'''


def lua_screens():
    def one(name, presses, wait):
        ps = ', '.join('{%d, "%s"}' % p if len(p) == 2 else '{%d, "%s", 0x%06X, 0x%04X}' % p for p in presses)
        return '{"%s", {%s}, %d}' % (name, ps, wait)
    return '{\n  ' + ',\n  '.join(one(*s) for s in SCREENS) + '\n}'


def capture(rom, out_dir, mesen, state_file=None):
    os.makedirs(out_dir, exist_ok=True)
    boot = None
    if state_file and os.path.exists(state_file):
        boot = open(state_file, 'rb').read().hex()
    slots = '{' + ', '.join('{%d, %d, %d}' % s for s in FAKE_SLOTS) + '}'
    with tempfile.NamedTemporaryFile('w', suffix='.lua', delete=False) as f:
        f.write(LUA % {'screens': lua_screens(), 'cursor': CURSOR_STATE, 'flags': MAP_FLAGS, 'slots': slots,
                       'bootstate': f'"{boot}"' if boot else 'nil',
                       'savestate': 'true' if state_file and not boot else 'false'})
        script = f.name
    try:
        res = subprocess.run([mesen, '--testrunner', os.path.abspath(rom), script],
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                             text=True, errors='replace', timeout=1800)
    finally:
        os.remove(script)
    lines = []
    for line in res.stdout.splitlines():
        p = line.split(' ', 2)
        if p[0] == 'BOOT':
            print(line)
        elif p[0] == 'STATE' and len(p) == 2 and state_file:
            with open(state_file, 'wb') as f:
                f.write(bytes.fromhex(p[1]))
            print(f'saved the boot state to {state_file}')
        elif p[0] == 'CAP':
            lines.append(line[4:])
        elif p[0] in ('VRAM', 'CGRAM', 'SHOT') and len(p) == 3:
            ext = {'VRAM': '.vram', 'CGRAM': '.cgram', 'SHOT': '.png'}[p[0]]
            with open(os.path.join(out_dir, p[1] + ext), 'wb') as f:
                f.write(bytes.fromhex(p[2]))
    with open(os.path.join(out_dir, 'screens.txt'), 'w') as f:
        f.write('\n'.join(lines) + '\n')
    print(f'{len(lines)} of {len(SCREENS)} screens captured in {out_dir}')
    return len(lines) == len(SCREENS)


def text_only_font_tiles():
    """Font tiles that only kana and kanji reach through the text lookup."""
    labels = {}
    for line in open(os.path.join(ROOT, 'labels.txt')):
        p = line.split()
        if len(p) == 3 and p[0] == 'al':
            labels[p[2].lstrip('.')] = int(p[1], 16)
    rom = open(os.path.join(ROOT, 'FE4Disassembly.sfc'), 'rb').read()
    base = labels['aMenuFontBankOffsets'] & 0x3FFFFF
    users = collections.defaultdict(set)
    h = open(os.path.join(ROOT, 'include', 'MenuText.h'), encoding='utf-8').read()
    for ch, a, b in re.findall(r'\.edef "((?:[^"]|"")*)",\s*\[\$([0-9A-F]{2}), \$([0-9A-F]{2})\]', h):
        lead, trail = int(a, 16), int(b, 16)
        if not 0x81 <= lead <= 0x83:
            continue
        w0 = struct.unpack_from('<H', rom, base + (lead - 0x81) * 2)[0]
        idx = trail - 0x40
        x = ((idx & ~7) * 2 + (idx & 7)) * 2 + w0
        for e in (struct.unpack_from('<H', rom, base + x)[0], struct.unpack_from('<H', rom, base + x + 16)[0]):
            if e != 0xFF:
                users[e & 0x3FF].add(ch)
    ko = labels['aMenuFontKanjiOverrides'] & 0x3FFFFF
    for i in range(15):
        _, t, b = struct.unpack_from('<HHH', rom, ko + i * 6)
        users[t & 0x3FF].add('kanji')
        users[b & 0x3FF].add('kanji')

    def kana(c):
        if c == 'kanji':
            return True
        o = ord(c[0])
        return 0x3040 <= o <= 0x30FF or 0x4E00 <= o <= 0x9FFF
    return {t for t in range(384) if users[t] and all(kana(c) for c in users[t])}


def analyze(out_dir):
    free = text_only_font_tiles()
    print(f'menu font tiles only kana and kanji reach: {len(free)} of 384')
    print(f'{"screen":15s} {"BG3 tiles":>9s} {"map":>6s} {"cells/page":>12s} {"need":>5s} {"free":>5s}')
    for line in open(os.path.join(out_dir, 'screens.txt')):
        p = line.split()
        if not p:
            continue
        name = p[0]
        regs = {k: int(v, 16) for k, v in (x.split('=') for x in p[1:])}
        v = open(os.path.join(out_dir, name + '.vram'), 'rb').read()
        tiles_base = (regs['BG34NBA'] & 0x0F) * 0x1000
        map_base = (regs['BG3SC'] >> 2) * 0x400
        pages = 2 if regs['BG3SC'] & 3 in (1, 2) else 1
        ents = [v[(map_base + i) * 2] | v[(map_base + i) * 2 + 1] << 8 for i in range(0x400 * pages)]
        counts = collections.Counter(e & 0x3FF for e in ents)
        fill = {t for t, k in counts.items() if k >= 40}
        per = [sum(1 for e in ents[pg * 0x400:pg * 0x400 + 28 * 32] if (e & 0x3FF) in free and (e & 0x3FF) not in fill)
               for pg in range(pages)]
        need = max(per) * 3
        avail = len(free - fill)
        verdict = 'fits' if need <= avail else f'short {need / avail:.1f}x'
        print(f'{name:15s} ${tiles_base:04X}{"":4s} ${map_base:04X} {str(per):>12s} {need:5d} {avail:5d}  {verdict}')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('rom', nargs='?')
    ap.add_argument('out_dir')
    ap.add_argument('--analyze', action='store_true')
    ap.add_argument('--mesen', default=MESEN)
    ap.add_argument('--only', help='comma-separated screen names to capture (default: all)')
    ap.add_argument('--state', help='boot state file: loaded if it exists (skipping the ~90 s boot), '
                    'else written after booting. It is taken on the idle Prologue map, in code both '
                    'builds share, so it survives rebuilds; delete it if a capture looks wrong')
    args = ap.parse_args()
    if args.analyze:
        analyze(args.out_dir)
        return 0
    if not args.rom:
        ap.error('ROM is required unless --analyze')
    if not (os.path.isfile(args.mesen) or shutil.which(args.mesen)):
        print(f'Mesen not found at {args.mesen}', file=sys.stderr)
        return 2
    if args.only:
        global SCREENS
        names = args.only.split(',')
        unknown = [n for n in names if n not in {s[0] for s in SCREENS}]
        if unknown:
            sys.exit(f'unknown screen(s): {", ".join(unknown)}')
        SCREENS = [s for s in SCREENS if s[0] in names]
    ok = capture(args.rom, args.out_dir, args.mesen, args.state)
    analyze(args.out_dir)
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
