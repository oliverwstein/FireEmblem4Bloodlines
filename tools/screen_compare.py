#!/usr/bin/env python3
"""Capture menu screens from a ROM in Mesen and compare two sets, zoomed.

usage: tools/screen_compare.py capture ROM DIR [--only NAME,...]
       tools/screen_compare.py check BEFORE_DIR SPEC ... [--rom ROM] [--out PNG] [--scale N]
       tools/screen_compare.py zoom BEFORE_DIR AFTER_DIR OUT.png SPEC ... [--scale N]
       tools/screen_compare.py mosaic BEFORE_DIR AFTER_DIR OUT.png

For checking a layout tweak in a localized build without capturing every
screen. The screens are tools/mesen_screens.py's (SCREENS there, by name).

capture  runs ROM headless and writes DIR/NAME.png (and .vram, .cgram) for
         the screens named (all by default), adding to what DIR holds. The
         first capture with a ROM boots it to the Prologue map (~90 s) and
         keeps that state in .build/screens/boot-<ROM name>.mss; later ones
         load it, so a screen takes seconds. Delete the state if a capture
         looks wrong (it holds the VRAM of the build that made it: map_idle
         shows its unit window, for one).
check    the usual loop after a rebuild: captures the screens SPEC names from
         ROM (default FE4Disassembly_eng.sfc) into .build/screens/after, then
         writes the zoomed comparison with BEFORE_DIR (default
         .build/screens/compare.png) and prints its path.
zoom     each SPEC's region of BEFORE_DIR's and AFTER_DIR's screen, before on
         the left and after on the right, one SPEC a row, scaled (4x).
mosaic   every screen both directories have, as before/after pairs, numbered,
         two pairs a row at 2x; a pair whose screens differ is marked yellow.

SPEC is NAME or NAME@X,Y,W,H (a region in screen pixels, 256x224).

A baseline is a capture of the ROM before the change, made once:
  tools/screen_compare.py capture before.sfc .build/screens/before
(build it from the earlier commit in a worktree, or copy the .sfc before
rebuilding).
"""
import argparse
import os
import shutil
import sys

from PIL import Image, ImageChops, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import asmlib  # noqa: E402
import mesen_screens  # noqa: E402

WORK = os.path.join(ROOT, '.build', 'screens')
W, H = 256, 224


def parse_spec(spec):
    name, _, box = spec.partition('@')
    if box:
        x, y, w, h = (int(v) for v in box.split(','))
    else:
        x, y, w, h = 0, 0, W, H
    if name not in {s[0] for s in mesen_screens.SCREENS}:
        sys.exit(f'unknown screen {name!r}; screens: {", ".join(s[0] for s in mesen_screens.SCREENS)}')
    return name, (x, y, x + w, y + h)


def capture(rom, out_dir, names=None, mesen=mesen_screens.MESEN):
    os.makedirs(WORK, exist_ok=True)
    state = os.path.join(WORK, 'boot-' + os.path.splitext(os.path.basename(rom))[0] + '.mss')
    all_screens = mesen_screens.SCREENS
    if names:
        mesen_screens.SCREENS = [s for s in all_screens if s[0] in names]
    try:
        # Copy the ROM: Mesen may write beside it, and the build may replace it.
        os.makedirs(out_dir, exist_ok=True)
        rom_copy = os.path.join(WORK, 'capture.sfc')
        shutil.copyfile(rom, rom_copy)
        ok = mesen_screens.capture(rom_copy, out_dir, mesen, state)
    finally:
        mesen_screens.SCREENS = all_screens
    return ok


def load(d, name):
    path = os.path.join(d, name + '.png')
    if not os.path.exists(path):
        sys.exit(f'{path} is missing: capture {name} there first')
    return Image.open(path).convert('RGB')


def zoom(before, after, out, specs, scale=4):
    rows = []
    for spec in specs:
        name, box = parse_spec(spec)
        rows.append((spec, load(before, name).crop(box), load(after, name).crop(box)))
    gap, label = 4, 12
    width = max(b.width for _, b, _ in rows) * scale
    img = Image.new('RGB', (2 * width + 3 * gap, sum(b.height * scale + label + gap for _, b, _ in rows) + gap),
                    (30, 30, 38))
    d = ImageDraw.Draw(img)
    y = gap
    for spec, b, a in rows:
        same = ImageChops.difference(b, a).getbbox() is None
        d.text((gap, y), f'{spec}: before', fill=(200, 200, 200))
        d.text((2 * gap + width, y), 'after (no change)' if same else 'after', fill=(200, 200, 200) if same else (255, 220, 80))
        y += label
        img.paste(b.resize((b.width * scale, b.height * scale), Image.NEAREST), (gap, y))
        img.paste(a.resize((a.width * scale, a.height * scale), Image.NEAREST), (2 * gap + width, y))
        y += b.height * scale + gap
    img.save(out)
    return out


def mosaic(before, after, out):
    names = [s[0] for s in mesen_screens.SCREENS
             if os.path.exists(os.path.join(before, s[0] + '.png')) and os.path.exists(os.path.join(after, s[0] + '.png'))]
    if not names:
        sys.exit('no screen is in both directories')
    s, pad, lab = 2, 6, 16
    w, h = W * s, H * s
    rows = (len(names) + 1) // 2
    img = Image.new('RGB', (4 * (w + pad) + pad, rows * (h + lab + pad) + pad), (30, 30, 38))
    d = ImageDraw.Draw(img)
    for i, n in enumerate(names):
        b, a = load(before, n), load(after, n)
        same = ImageChops.difference(b, a).getbbox() is None
        r, c = divmod(i, 2)
        y = pad + r * (h + lab + pad)
        for k, (im, text) in enumerate(((b, f'{i + 1}. {n}: before'),
                                        (a, f'{i + 1}. after (no change)' if same else f'{i + 1}. after'))):
            x = pad + (c * 2 + k) * (w + pad)
            d.text((x, y), text, fill=(200, 200, 200) if k == 0 or same else (255, 220, 80))
            img.paste(im.resize((w, h), Image.NEAREST), (x, y + lab))
    img.save(out)
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = ap.add_subparsers(dest='cmd', required=True)
    p = sub.add_parser('capture')
    p.add_argument('rom')
    p.add_argument('dir')
    p.add_argument('--only', help='comma-separated screen names (default: all)')
    p = sub.add_parser('check')
    p.add_argument('before')
    p.add_argument('specs', nargs='+')
    p.add_argument('--rom', default=os.path.join(ROOT, asmlib.rom_name('eng')))
    p.add_argument('--out', default=os.path.join(WORK, 'compare.png'))
    p.add_argument('--scale', type=int, default=4)
    p = sub.add_parser('zoom')
    p.add_argument('before')
    p.add_argument('after')
    p.add_argument('out')
    p.add_argument('specs', nargs='+')
    p.add_argument('--scale', type=int, default=4)
    p = sub.add_parser('mosaic')
    p.add_argument('before')
    p.add_argument('after')
    p.add_argument('out')
    args = ap.parse_args()

    if args.cmd == 'capture':
        names = args.only.split(',') if args.only else None
        for n in names or []:
            parse_spec(n)
        return 0 if capture(args.rom, args.dir, names) else 1
    if args.cmd == 'check':
        names = sorted({parse_spec(s)[0] for s in args.specs})
        after = os.path.join(WORK, 'after')
        if not capture(args.rom, after, names):
            return 1
        print(zoom(args.before, after, args.out, args.specs, args.scale))
        return 0
    if args.cmd == 'zoom':
        print(zoom(args.before, args.after, args.out, args.specs, args.scale))
        return 0
    print(mosaic(args.before, args.after, args.out))
    return 0


if __name__ == '__main__':
    sys.exit(main())
