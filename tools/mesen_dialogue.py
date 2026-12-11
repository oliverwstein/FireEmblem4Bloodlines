#!/usr/bin/env python3
"""Show any dialogue script in Mesen 2, headless: a screenshot of every box the player reads.

usage: tools/mesen_dialogue.py ROM STATE OUT_DIR SCRIPT [SCRIPT ...] [--bg NAME|--map]
                               [--every N] [--mesen PATH]
       tools/mesen_dialogue.py ROM STATE OUT_DIR --event LABEL [...]

STATE is an idle-Prologue-map savestate of ROM, as tools/mesen_screens.py --state
writes it. A SCRIPT is a dialogue label (dialogueChapterPrologueOpening1) or a script
path under text/dialogue (ChapterPrologue/Opening1). For each one the script loads
STATE and, at the next entry to rlMainLoopWaitForVBlank, starts a three-command event
the way the death quotes start theirs (rsRunMapDialogueEventScript): it writes the
event into aEventScriptBuffer, points lR18 at it and does what a jsl to
rlStartEventScript would. The event is

    DIALOGUE script          (map dialogue, the default)
    DIALOGUE_WITH_BG script, background, exit mode, fade timer
                             (when an event plays the script that way, with the same
                              arguments, or with --bg NAME: DIALOGUE_BG_NAME, exit to the map)
    YIELD
    END_EVENT

--map forces map dialogue. --event LABEL runs a real event script instead (an
aEvent... label, such as aEventPrologueWorldMap), for text that needs its scene: the
world map, a battle.

Each time the dialogue engine waits for a button (DialogueStatusWaitForInput) the
script lets the caret settle for 8 frames, writes OUT_DIR/NAME/NN.png (01, 02, ...)
and presses A.
It also writes a shot when the dialogue engine starts its end sequence
(rlRunDialogueEndSequence), end.png, so text that ends without a wait is seen (left
out when its pixels repeat the last page), and with
--every N a shot every N frames, fNNNNN.png by frame (for pauses and scrolls). A script is done when the
event engine has been idle (wEventEngineFlags 0) for 60 frames; OUT_DIR/NAME/sheet.png
lays its shots out in order. The state is the Prologue's: units, flags and names
(DIALOGUE_UNIT1_NAME and the like) are whatever that save has.
"""
import argparse
import math
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import asmlib  # noqa: E402
from mesen_boot import find_mesen  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WAIT_FOR_INPUT = 0x0004          # DialogueStatusWaitForInput
STATUS_OFFSET = 0x1882 - 0x1868  # aDialogue.wStatus

LUA = r'''
local function unhex(s) local b = {} for i = 1, #s, 2 do b[#b+1] = string.char(tonumber(s:sub(i, i+1), 16)) end return table.concat(b) end
local function hex(s) local h = {} for i = 1, #s do h[#h+1] = string.format("%%02x", s:byte(i)) end return table.concat(h) end
local STATE = unhex("%(state)s")
local JOBS = {%(jobs)s}
local EVERY = %(every)d
local job, phase, f, t0, pages, waitSince, press, idle, ended = 0, "next", 0, 0, 0, nil, 0, 0, false
local function shot(tag)
  print(string.format("SHOT %%d %%s %%s", job, tag, hex(emu.takeScreenshot())))
end
local function wram(a) return emu.read(a, emu.memType.snesWorkRam) end
local function wram16(a) return wram(a) + 256 * wram(a + 1) end
emu.addMemoryCallback(function()
  if phase == "next" then
    job = job + 1
    if job > #JOBS then emu.stop(0) return end
    emu.loadSavestate(STATE); phase = "settle"; t0 = f; pages = 0; waitSince = nil; press = 0; idle = 0; ended = false
    return
  end
  if phase == "settle" and f > t0 + 20 then
    local j = JOBS[job]
    local ptr = j.ptr
    if j.event then
      ptr = j.event
    else
      for i, b in ipairs(j.bytes) do emu.write(%(buffer)d + i - 1, b, emu.memType.snesWorkRam) end
      ptr = 0x7E0000 + %(buffer)d
    end
    emu.write(%(r18)d, ptr & 0xFF, emu.memType.snesWorkRam)
    emu.write(%(r18)d + 1, (ptr >> 8) & 0xFF, emu.memType.snesWorkRam)
    emu.write(%(r18)d + 2, (ptr >> 16) & 0xFF, emu.memType.snesWorkRam)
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
    print(string.format("START %%d frame %%d", job, f))
    phase = "run"; t0 = f
  end
end, emu.callbackType.exec, 0x%(wait)06X, 0x%(wait)06X)
emu.addMemoryCallback(function()
  if phase == "run" and not ended then ended = true; shot("end") end
end, emu.callbackType.exec, 0x%(endseq)06X, 0x%(endseq)06X)
emu.addEventCallback(function()
  emu.setInput({a = press > 0}, 0)
end, emu.eventType.inputPolled)
emu.addEventCallback(function()
  f = f + 1
  if phase ~= "run" then return end
  if press > 0 then press = press - 1 end
  local status = wram16(%(status)d)
  if (status & %(waitbit)d) ~= 0 and press == 0 then
    if not waitSince then waitSince = f end
    if f == waitSince + 8 then pages = pages + 1; shot(string.format("%%02d", pages)); press = 3; waitSince = nil end
  else
    waitSince = nil
  end
  if EVERY > 0 and (f - t0) %% EVERY == 0 then shot(string.format("f%%05d", f - t0)) end
  if wram16(%(flags)d) == 0 and f > t0 + 30 then idle = idle + 1 else idle = 0 end
  if idle >= 60 then print(string.format("DONE %%d %%d", job, f - t0)); phase = "next" end
  if f > t0 + 30000 then print(string.format("TIMEOUT %%d", job)); phase = "next" end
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


def constants():
    """NAME = value definitions from include/ (the event and castle constants)."""
    out = {}
    for dirpath, _, files in os.walk(os.path.join(ROOT, 'include')):
        for fn in files:
            if fn.endswith('.h'):
                for name, val in re.findall(r'^\s*([A-Z][A-Z0-9_]*)\s*=\s*(\$[0-9A-Fa-f]+|\d+)\s*(?:;.*)?$',
                                            open(os.path.join(dirpath, fn), encoding='utf-8', errors='replace').read(), re.M):
                    out.setdefault(name, int(val[1:], 16) if val.startswith('$') else int(val))
    return out


def script_label(name):
    """A label, or a script path under text/dialogue, -> its label (build.asm's includes)."""
    if name.startswith('dialogue'):
        return name
    src = open(os.path.join(ROOT, 'build.asm'), encoding='utf-8').read()
    m = re.search(r'^\s*(dialogue\w+)\s+\.include\s+"text/dialogue/compiled/' + re.escape(name) + r'\.dialogue\.txt"', src, re.M)
    if not m:
        sys.exit(f'no dialogue script {name} in build.asm')
    return m.group(1)


def with_bg_args(label):
    """(background, exit mode, fade) of an event that plays label with DIALOGUE_WITH_BG, or None."""
    for dirpath, _, files in os.walk(os.path.join(ROOT, 'events')):
        for fn in files:
            m = re.search(r'DIALOGUE_WITH_BG\s+' + label + r'\s*,\s*(\w+)\s*,\s*(\w+)\s*,\s*(\w+)',
                          open(os.path.join(dirpath, fn), encoding='utf-8', errors='replace').read())
            if m:
                return m.groups()
    return None


def value(tok, consts):
    if tok.startswith('$'):
        return int(tok[1:], 16)
    if tok.isdigit():
        return int(tok)
    if tok not in consts:
        sys.exit(f'unknown constant {tok}')
    return consts[tok]


def event_bytes(ptr, bg):
    """The event: DIALOGUE or DIALOGUE_WITH_BG, YIELD, END_EVENT."""
    p = [ptr & 0xFF, (ptr >> 8) & 0xFF, ptr >> 16]
    head = [0x0C] + p if bg is None else [0x14] + p + list(bg)
    return head + [0xFD, 0xFF, 0xFF]


def same_picture(path, png):
    """Whether the PNG file at path shows the same pixels as the PNG bytes png."""
    try:
        import io
        from PIL import Image
        a = Image.open(path).convert('RGB')
        b = Image.open(io.BytesIO(png)).convert('RGB')
        return a.size == b.size and a.tobytes() == b.tobytes()
    except ImportError:
        return open(path, 'rb').read() == png


def contact_sheet(paths, out):
    try:
        from PIL import Image
    except ImportError:
        return
    imgs = [Image.open(p) for p in paths]
    if not imgs:
        return
    w, h = imgs[0].size
    cols = min(4, len(imgs))
    rows = math.ceil(len(imgs) / cols)
    sheet = Image.new('RGB', (cols * (w + 4) + 4, rows * (h + 4) + 4), (40, 40, 40))
    for i, im in enumerate(imgs):
        sheet.paste(im.convert('RGB'), (4 + (i % cols) * (w + 4), 4 + (i // cols) * (h + 4)))
    sheet.save(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('rom')
    ap.add_argument('state')
    ap.add_argument('out_dir')
    ap.add_argument('scripts', nargs='*')
    ap.add_argument('--event', action='append', default=[], help='run this aEvent... label')
    ap.add_argument('--bg', help='DIALOGUE_BG_ name (FOUNTAIN, GATE, ALLEY, THRONE, HALLWAY, CLOISTER)')
    ap.add_argument('--map', action='store_true', help='map dialogue, even for a conversation script')
    ap.add_argument('--every', type=int, default=0, metavar='N', help='also a shot every N frames')
    ap.add_argument('--mesen')
    args = ap.parse_args()
    if not args.scripts and not args.event:
        ap.error('give a SCRIPT or --event')
    mesen = find_mesen(args.mesen)
    if not mesen:
        sys.exit(2)
    labels, consts = labels_for(args.rom), constants()

    jobs, names = [], []
    for s in args.scripts:
        label = script_label(s)
        if label not in labels:
            sys.exit(f'{label} is not in the ROM\'s labels')
        bg = None
        if args.bg:
            bg = (value('DIALOGUE_BG_' + args.bg.upper(), consts), consts['CONVERSATION_EXIT_MAP'], 1)
        elif not args.map and (found := with_bg_args(label)):
            bg = tuple(value(t, consts) for t in found)
        b = event_bytes(labels[label], bg)
        jobs.append('{bytes = {%s}}' % ', '.join(str(x) for x in b))
        names.append(label[len('dialogue'):] + ('' if bg is None else '_bg'))
    for e in args.event:
        if e not in labels:
            sys.exit(f'{e} is not in the ROM\'s labels')
        jobs.append('{event = %d}' % labels[e])
        names.append(e)

    with tempfile.NamedTemporaryFile('w', suffix='.lua', delete=False) as f:
        f.write(LUA % {
            'state': open(args.state, 'rb').read().hex(), 'jobs': ', '.join(jobs), 'every': args.every,
            'buffer': labels['aEventScriptBuffer'] & 0xFFFF, 'r18': labels['lR18'] & 0xFFFF,
            'wait': labels['rlMainLoopWaitForVBlank'], 'start': labels['rlStartEventScript'],
            'endseq': labels['rlRunDialogueEndSequence'], 'flags': labels['wEventEngineFlags'] & 0xFFFF,
            'status': (labels['aDialogue'] + STATUS_OFFSET) & 0xFFFF, 'waitbit': WAIT_FOR_INPUT})
        script = f.name
    try:
        res = subprocess.run([mesen, '--testrunner', os.path.abspath(args.rom), script],
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                             text=True, errors='replace', timeout=3600)
    finally:
        os.remove(script)

    shots = {i: [] for i in range(1, len(jobs) + 1)}
    status = {}
    for line in res.stdout.splitlines():
        p = line.split(' ', 3)
        if p[0] == 'SHOT' and len(p) == 4:
            job = int(p[1])
            d = os.path.join(args.out_dir, names[job - 1])
            os.makedirs(d, exist_ok=True)
            png = bytes.fromhex(p[3])
            # the end shot repeats the last page when the script ends on a wait
            if p[2] == 'end' and shots[job] and same_picture(shots[job][-1], png):
                continue
            path = os.path.join(d, p[2] + '.png')
            open(path, 'wb').write(png)
            shots[job].append(path)
        elif p[0] in ('DONE', 'TIMEOUT'):
            status[int(p[1])] = p[0]
        elif p[0] not in ('START',) and line.strip() and not line.startswith('[CPU] Uninitialized memory read'):
            print(line)
    bad = 0
    for i, name in enumerate(names, 1):
        st = status.get(i, 'NOT RUN')
        bad += st != 'DONE'
        d = os.path.join(args.out_dir, name)
        if shots[i]:
            contact_sheet(shots[i], os.path.join(d, 'sheet.png'))
        print(f'{name}: {len(shots[i])} shot(s), {st.lower()}' + (f' -> {d}' if shots[i] else ''))
    sys.exit(1 if bad else 0)


if __name__ == '__main__':
    main()
