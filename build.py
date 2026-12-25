#!/usr/bin/env python3
"""Cross-platform incremental build driver for the Fire Emblem 4 disassembly.

Usage:
  python3 build.py             build FE4Disassembly.sfc and compare it to fe4.sfc
  python3 build.py mod [--disable-checks]
                               build FE4Disassembly.sfc and update code/header
                               checksums without comparing to fe4.sfc
  python3 build.py coverage    also report how much of the ROM is built from source
  python3 build.py pad SECTION N [--fix-checksums|--disable-checks]
                               padding test: build FE4Padded.sfc with N bytes
                               inserted at the start of SECTION
  python3 build.py test [--full]
                               run static checks and tool self-tests
  python3 build.py clean       remove generated files

  --lang LANG (before or after the command; default jpn) builds another
  language: FE4Disassembly_LANG.sfc, an 8 MB ExHiROM ROM, assembled in
  .build/LANG/ from the source tree with locales/LANG/ files in place of the
  vanilla ones (see locales/eng/README.md). A non-jpn build and mod are the
  same thing (no fe4.sfc, checksums written); test also builds and verifies it.

  --define NAME=VALUE (repeatable; build, mod and test) sets a build option,
  overriding its default in include/Config.h.

  project.toml sets the ROM's name (FE4Disassembly above), the languages
  built (languages; without jpn, test checks the language's own build and
  skips the comparisons with jpn), the default language, whether build
  compares with fe4.sfc (verify; when false, build is mod), and a script test
  runs after its checks (test_hook), which is given --lang, --rom and the
  arguments test does not know itself.
"""
import argparse
import csv
import datetime
import glob
import hashlib
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import asmlib  # noqa: E402

# The generated sources (.csv.asm tables, compiled dialogue): kept out of the
# source tree, at the same paths under .build/gen/, on 64tass's include path.
GEN = os.path.join(ROOT, asmlib.GEN_DIR)
ROM = 'fe4.sfc'
PROJECT = asmlib.project()
OUT = asmlib.rom_name('jpn')
EXPECTED_SHA1 = '90f0bdeaf0151899f96281258fcb30899fbd0d44'
ASFLAGS = ['-x', '-f', '-C', '-a', '-Wall', '-Wno-portable', '-Wno-deprecated']
# A shadow definition is a name defined in a scope that also sees another definition
# of it (a table's row named like a global ID, a field named like another table's):
# the build stops on one. The library's size(byte)/size(word) structs shadow 64tass's
# built-in types on purpose.
ALLOWED_SHADOWS = ('include/LibraryHelpers.h:',)

# What 64tass reads, mirrored into .build/<lang>/ for non-jpn builds.
SOURCE_ENTRIES = ['build.asm', 'engine', 'include', 'data', 'text', 'gfx', 'events', 'audio', 'mod']

ASSET_COMPILERS = [
    'tools/portrait_pack.py',
    'tools/map_sprites.py',
    'tools/map_battle_sprites.py',
    'tools/battle_animations.py',
    'tools/battle_effects.py',
    'tools/palettes.py',
    'tools/scene_pack.py',
    'tools/item_icons.py',
    'tools/chapter_maps.py',
    'tools/map_battle_layouts.py',
]

STREAMS_ENTRY_RE = re.compile(r'^([A-Za-z_]\w*)\s+([A-Za-z0-9_./-]+)')


def find_64tass():
    """Return path to 64tass executable or exit with instructions."""
    found = shutil.which('64tass')
    if found:
        return found
    for candidate in (os.path.join(ROOT, 'tools', '64tass.exe'),
                      os.path.join(ROOT, 'tools', '64tass')):
        if os.path.isfile(candidate):
            return candidate
    sys.exit('Missing 64tass (on macOS: brew install tass64; on Windows: put 64tass.exe in tools/)')


def rmtree(path):
    """shutil.rmtree, again if macOS's Finder wrote a .DS_Store into a folder
    while it was being emptied ('Directory not empty')."""
    for attempt in range(3):
        try:
            return shutil.rmtree(path)
        except OSError:
            if attempt == 2:
                raise
            for folder, _, files in os.walk(path):
                if '.DS_Store' in files:
                    os.remove(os.path.join(folder, '.DS_Store'))


def run_tool(rel_path, *args, cwd=None, check=True, capture=False):
    """Run a Python tool under tools/ with sys.executable."""
    cmd = [sys.executable, os.path.join(ROOT, rel_path), *args]
    return subprocess.run(
        cmd,
        cwd=cwd or ROOT,
        check=check,
        text=True,
        capture_output=capture,
    )


def stamp(out_path, tool_rel, src_rel):
    """Prepend a generated-file header comment to out_path."""
    today = datetime.date.today().isoformat()
    header = f'; Made by {tool_rel} from {src_rel} on {today}; do not edit.\n'
    content = open(out_path, 'r', encoding='utf-8').read()
    with open(out_path, 'w', encoding='utf-8') as f:
        f.write(header + content)


def write_csv_asm(csv_path, out_path):
    """Convert a table CSV to its .csv.asm with tools/csv_asm.py."""
    import csv_asm
    table = os.path.splitext(os.path.basename(csv_path))[0].strip()
    try:
        text = csv_asm.convert(open(csv_path, encoding='utf-8').read(), table)
    except (ValueError, IndexError) as e:
        sys.exit(f'{os.path.relpath(csv_path, ROOT)}: {e}')
    open(out_path, 'w', encoding='utf-8').write(text)


def is_newer(src_paths, out_path):
    """Return True if out_path is missing or any existing src_path is newer than out_path."""
    if not os.path.exists(out_path):
        return True
    out_mtime = os.path.getmtime(out_path)
    return any(os.path.exists(s) and os.path.getmtime(s) > out_mtime for s in src_paths)


def _iter_streams_entries(streams_path):
    """Yield (label, name) pairs from a .streams manifest."""
    with open(streams_path, encoding='utf-8') as f:
        for line in f:
            code = line.split(';', 1)[0].split('#', 1)[0].split()
            if not code or code[0] in ('start', 'end'):
                continue
            yield code[0], code[1]


def remove_old_generated():
    """Delete what builds before .build/gen/ wrote into the source tree: 64tass
    would find a stale file there before the one in .build/gen/."""
    for pattern in ('data/**/*.csv.asm', 'text/**/*.dialogue.txt'):
        for p in glob.glob(os.path.join(ROOT, pattern), recursive=True):
            os.remove(p)
    compiled = os.path.join(ROOT, 'text', 'dialogue', 'compiled')
    if os.path.isdir(compiled):
        rmtree(compiled)
    offset = os.path.join(ROOT, 'data', 'offset')
    if os.path.isdir(offset) and not os.listdir(offset):
        os.rmdir(offset)


def generate():
    """Convert dialogue, CSV tables, graphics, and stream layouts incrementally."""
    import gfx
    remove_old_generated()

    # 1. Dialogue: the Markdown scripts (text/dialogue/*.md) -> .build/dialogue/jpn/**/*.txt
    #    (tools/dialogue_md.py) -> .build/gen/text/dialogue/compiled/**/*.dialogue.txt
    #    (tools/encode_dialogue.py), which build.asm includes as text/dialogue/compiled/....
    #    A language's scripts are compiled by generate_overlay().
    import dialogue_md, encode_dialogue
    scripts = dialogue_md.expand()
    font = os.path.join(ROOT, 'text', 'dialogue', 'DialogueFont.txt')
    pages = None
    for rel, t in sorted(scripts.get('jpn', {}).items()):
        out = os.path.join(GEN, 'text', 'dialogue', 'compiled', rel + '.dialogue.txt')
        if is_newer([t, font, os.path.join(ROOT, 'tools', 'encode_dialogue.py')], out):
            os.makedirs(os.path.dirname(out), exist_ok=True)
            pages = pages or encode_dialogue.read_font(font)
            encode_dialogue.encode_file(t, pages, out)
            stamp(out, 'tools/encode_dialogue.py', os.path.relpath(t, ROOT).replace(os.sep, '/'))

    # 1b. The Jugdral history: one file, compiled line by line.
    history = os.path.join(ROOT, 'text', 'JugdralHistory.txt')
    history_out = os.path.join(GEN, 'text', 'JugdralHistory.dialogue.txt')
    if is_newer([history, font, os.path.join(ROOT, 'tools', 'jugdral_history.py'),
                 os.path.join(ROOT, 'engine', 'save', 'jugdral_history.asm')], history_out):
        os.makedirs(os.path.dirname(history_out), exist_ok=True)
        run_tool('tools/jugdral_history.py', history, font, history_out)

    # 2. CSV tables -> .build/gen/data/**/*.csv.asm (tools/csv_asm.py). CharacterData.csv
    #    and ItemData.csv take each struct's field order from its .struct line in include/.
    struct_headers = [os.path.join(ROOT, 'include', h) for h in ('Characters.h', 'Items.h')]
    for t in sorted(glob.glob(os.path.join(ROOT, 'data', '**', '*.csv'), recursive=True)):
        out = os.path.join(GEN, os.path.relpath(t, ROOT)[:-4] + '.csv.asm')
        deps = [t, os.path.join(ROOT, 'tools', 'csv_asm.py')]
        if os.path.basename(t) in ('CharacterData.csv', 'ItemData.csv'):
            deps += struct_headers
        if is_newer(deps, out):
            os.makedirs(os.path.dirname(out), exist_ok=True)
            write_csv_asm(t, out)
            stamp(out, 'tools/csv_asm.py', os.path.relpath(t, ROOT).replace(os.sep, '/'))

    # 3. Direct PNG -> .4bpp / .2bpp (excluding gfx/effects/, handled by battle_effects.py)
    effects_dir = os.path.join(ROOT, 'gfx', 'effects') + os.sep
    for t in sorted(glob.glob(os.path.join(ROOT, 'gfx', '**', '*.[24]bpp.png'), recursive=True)):
        if t.startswith(effects_dir):
            continue
        out = t[:-4]
        if is_newer([t], out):
            data = gfx.png_to_bpp(t, gfx.depth_of(t))
            with open(out, 'wb') as f:
                f.write(data)

    # 4. Asset compilers (before .4bpp/.2bpp/.bin LZ compression)
    for compiler in ASSET_COMPILERS:
        if os.path.exists(os.path.join(ROOT, compiler)):
            run_tool(compiler, 'build')

    # 5. LZ compression for .comp files and any new streams declared in *.streams
    lz_targets = {}  # (uncompressed_path, comp_path, lz_path)
    for comp_path in sorted(
        glob.glob(os.path.join(ROOT, 'gfx', '**', '*.4bpp.comp'), recursive=True)
        + glob.glob(os.path.join(ROOT, 'gfx', '**', '*.2bpp.comp'), recursive=True)
        + glob.glob(os.path.join(ROOT, 'gfx', '**', '*.bin.comp'), recursive=True)
        + glob.glob(os.path.join(ROOT, 'audio', '**', '*.bin.comp'), recursive=True)
    ):
        raw_path = comp_path[:-5]
        if os.path.exists(raw_path):
            lz_targets[raw_path] = (raw_path, comp_path, raw_path + '.lz')

    streams_files = sorted(glob.glob(os.path.join(ROOT, 'gfx', '**', '*.streams'), recursive=True))
    for sp in streams_files:
        folder = os.path.dirname(sp)
        for _label, name in _iter_streams_entries(sp):
            for ext in ('.4bpp', '.2bpp', '.bin'):
                raw_path = os.path.join(folder, name + ext)
                comp_path = raw_path + '.comp'
                if os.path.exists(raw_path) and raw_path not in lz_targets:
                    lz_targets[raw_path] = (raw_path, comp_path, raw_path + '.lz')
                    break

    for raw_path, comp_path, lz_path in sorted(lz_targets.values()):
        deps = [raw_path] + ([comp_path] if os.path.exists(comp_path) else [])
        if is_newer(deps, lz_path):
            raw_bytes = open(raw_path, 'rb').read()
            lz_bytes = gfx.lz(raw_bytes, comp_path)
            with open(lz_path, 'wb') as f:
                f.write(lz_bytes)

    # 6. Stream layouts across bank halves
    stream_layout_tool = os.path.join(ROOT, 'tools', 'stream_layout.py')
    for sp in streams_files:
        folder = os.path.dirname(sp)
        out_asm = os.path.join(folder, 'Layout.asm')
        deps = [sp, stream_layout_tool] + glob.glob(os.path.join(folder, '*.lz')) + glob.glob(os.path.join(folder, '*.comp'))
        if is_newer(deps, out_asm):
            run_tool('tools/stream_layout.py', sp, out_asm)

    # 7. Auto-generated offset tables
    run_tool('tools/gen_offsets.py')


def lang_out(lang):
    """The ROM file a language builds."""
    return asmlib.rom_name(lang)


# Self-tests that check a tool against the jpn build (its labels.txt or ROM, with
# fe4.sfc): a project that does not build jpn skips them; the disassembly runs them.
JPN_SELFTESTS = {
    'tools/chapter_maps.py',
    'tools/decompress.py',
    'tools/backgrounds.py',
    'tools/battle_frames.py',
    'tools/battle_moves.py',
    'tools/sound.py',
    'tools/dialogue.py',
}


def languages():
    """The languages this project builds: project.toml's languages, else jpn and every
    language in locales/."""
    found = {'jpn', 'eng'}
    if os.path.isdir(os.path.join(ROOT, 'locales')):
        found |= {d for d in os.listdir(os.path.join(ROOT, 'locales'))
                  if os.path.isdir(os.path.join(ROOT, 'locales', d))}
    chosen = PROJECT['languages']
    unknown = [l for l in chosen if l not in found]
    if unknown:
        sys.exit(f'project.toml: languages {unknown} are not jpn or in locales/')
    return sorted(chosen or found)


def _link(src, dst):
    """Symlink dst -> src, or copy where symlinks are not allowed (Windows)."""
    try:
        os.symlink(src, dst)
    except OSError:
        shutil.copy2(src, dst)


def shadow_tree(lang):
    """Build .build/<lang>/: the source tree as real directories of file links,
    with each file under locales/<lang>/ linked in place of the vanilla file at
    the same path.

    64tass resolves an include from the including file's directory before any
    -I path, so overriding by include path can't work; this tree can. The
    directories must be real: through a directory link, a path like
    include/../text resolves back into the main tree.

    The generators run for the main tree first (into .build/gen/, which 64tass
    searches after this tree); generate_overlay() then rebuilds, into this
    tree, the outputs whose inputs the overlay replaces.
    """
    tree = os.path.join(ROOT, '.build', lang)
    if os.path.isdir(tree):
        rmtree(tree)
    os.makedirs(tree)
    for entry in SOURCE_ENTRIES:
        src = os.path.join(ROOT, entry)
        if os.path.isfile(src):
            _link(src, os.path.join(tree, entry))
            continue
        for dirpath, _dirs, files in os.walk(src):
            out_dir = os.path.join(tree, os.path.relpath(dirpath, ROOT))
            os.makedirs(out_dir, exist_ok=True)
            for name in files:
                _link(os.path.join(dirpath, name), os.path.join(out_dir, name))
    overlay = os.path.join(ROOT, 'locales', lang)
    count = 0
    for dirpath, _dirs, files in os.walk(overlay):
        rel_dir = os.path.relpath(dirpath, overlay)
        rel_dir = '' if rel_dir == '.' else rel_dir
        top = rel_dir.split(os.sep)[0] if rel_dir else None
        for name in files:
            if name.startswith('.'):
                continue
            if (top or name) not in SOURCE_ENTRIES:
                continue   # README.md and the like
            os.makedirs(os.path.join(tree, rel_dir), exist_ok=True)
            dst = os.path.join(tree, rel_dir, name)
            if os.path.lexists(dst):
                os.remove(dst)
            _link(os.path.join(dirpath, name), dst)
            count += 1
    print(f'{lang}: {count} file(s) from locales/{lang}/ in .build/{lang}/', flush=True)
    return tree


def overlay_files(lang):
    """Relative paths (with /) of the files under locales/<lang>/ that go in the tree."""
    overlay = os.path.join(ROOT, 'locales', lang)
    out = set()
    for dirpath, _dirs, files in os.walk(overlay):
        for name in files:
            rel = os.path.relpath(os.path.join(dirpath, name), overlay).replace(os.sep, '/')
            if not name.startswith('.') and rel.split('/')[0] in SOURCE_ENTRIES:
                out.add(rel)
    return out


# Dialogue folders whose translated scripts stay in the dialogue banks: names
# are as short as a stub (7 bytes), so moving them saves nothing; and the
# battle scene's messages (BattleScene/) have no portrait of their own, so its
# portrait scan (rlDialogueFindPortraitIDInText, 256 bytes from the start)
# runs on into the scripts after them: in place, those stay the same. The save
# menu's rows (SaveMenu/) are read through word pointers in bank $8D and drawn
# by rlStartTextToTiles, so they stay in their bank too.
DIALOGUE_KEEP_IN_PLACE = {'BattleScene', 'SaveMenu'}

# Generator inputs that generate_overlay() can't rebuild for a language yet.
UNSUPPORTED_OVERLAY = [
    (re.compile(r'^data/class/ClassMapSpriteAssignment\.asm$'), 'gen_offsets.py'),
    (re.compile(r'^gfx/.*\.(png|json|csv|streams|bin)$'), 'the gfx/ packers'),
    (re.compile(r'^data/palettes/'), 'palettes.py'),
]


def generate_overlay(lang, tree):
    """Rebuild, for a language, the generator outputs whose inputs locales/<lang>/
    replaces, and link them into the shadow tree in place of the main tree's.

    Outputs are kept in .build/<lang>.gen/ (same relative paths) and rebuilt only
    when older than their inputs, so they survive the tree being relinked.
    Handled: dialogue (the language's *.txt, compiled with its
    DialogueFont.txt when it has one), CSV tables (csv_asm.py), plain .2bpp/.4bpp sheets,
    compressed sheets, scene pictures (scene_pack.py) and grid tilemaps. Other
    generator inputs in the overlay are reported and left alone.
    """
    import gfx

    files = overlay_files(lang)
    gen = os.path.join(ROOT, '.build', lang + '.gen')
    src = lambda rel: os.path.join(ROOT, 'locales', lang, rel) if rel in files else os.path.join(ROOT, rel)
    built = 0

    def place(rel_out, deps, make):
        """Build gen/rel_out with make(path) if stale, then link it into the tree,
        where 64tass finds it before .build/gen/'s (asmlib.include_flags)."""
        nonlocal built
        out = os.path.join(gen, rel_out)
        if is_newer(deps + [os.path.abspath(__file__)], out):
            os.makedirs(os.path.dirname(out), exist_ok=True)
            make(out)
            built += 1
        dst = os.path.join(tree, rel_out)
        if os.path.lexists(dst):
            os.remove(dst)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        _link(out, dst)

    # 1. Dialogue
    font_rel = 'text/dialogue/DialogueFont.txt'
    font = src(font_rel)
    # Only the language's own dialogue files are compiled with its font: the
    # files it hasn't translated keep the main tree's (Japanese) output, which
    # its Dialogue.h still encodes, though their glyphs show the new font.
    # The language's scripts are its Markdown's (locales/<lang>/text/dialogue/*.md),
    # expanded by generate() to .build/dialogue/<lang>/; rel is text/dialogue/<script>.txt.
    import dialogue_md
    own = dialogue_md.lang_scripts(lang)
    # In Markdown order (files by name, scripts as they stand in each), which is
    # also the order they are placed in banks $50-$6F: renaming a script does
    # not move it, so a rename leaves the ROM byte for byte the same.
    texts = [f'text/dialogue/{r}.txt' for r in own]
    txt = lambda rel: os.path.join(dialogue_md.txt_dir(lang), rel[len('text/dialogue/'):])
    # Each translated script is compiled whole to <name>.full.dialogue.txt.
    # Except for the name lists, its file in the tree becomes a stub that runs
    # it from banks $50-$6F (text/dialogue/ExHiROMLayout.asm): the dialogue
    # banks have about 11 KB free, and English takes about twice the bytes.
    # A Japanese source switches to the kanji pages with explicit
    # {DIALOGUE_FONT_1}..{_5}; kept in a translation, they put its letters on a
    # kanji page, and 64tass fails with "can't encode character".
    for rel in texts:
        for line in open(txt(rel), encoding='utf-8'):
            m = re.search(r'\{DIALOGUE_FONT_[1-5]\}', line)
            if m:
                md, first, _ = own[rel[len('text/dialogue/'):-4]]
                sys.exit(f'{os.path.relpath(md, ROOT)}:{first}: {rel[len("text/dialogue/"):-4]}: '
                         f'{dialogue_md.short(m.group())} switches to a page without the '
                         f'{lang} glyphs; remove it. The compiler switches pages itself: type a '
                         f'special glyph such as \u2665 directly (see locales/{lang}/README.md)')
    jobs = []
    moved = []
    for rel in texts:
        name = 'text/dialogue/compiled/' + rel[len('text/dialogue/'):-4]
        def make(out, rel=rel):
            jobs.append((txt(rel), out, rel))
        place(name + '.full.dialogue.txt', [txt(rel), font], make)
        if rel.split('/')[2] in DIALOGUE_KEEP_IN_PLACE:
            dst = os.path.join(tree, name + '.dialogue.txt')
            if os.path.lexists(dst):
                os.remove(dst)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            _link(os.path.join(gen, name + '.full.dialogue.txt'), dst)
            continue
        label = 'dialogueExHiROM_' + re.sub(r'[^A-Za-z0-9]', '_', rel[len('text/dialogue/'):-4])
        moved.append((rel, label))
        def make_stub(out, rel=rel, label=label):
            # The script's first portrait command within the 256-byte window that
            # rlDialogueFindPortraitIDInText / rlDialogueFindRawPortraitIDInText scan.
            body = re.sub(r';[^\n]*', '', open(txt(rel), encoding='utf-8').read())
            portrait = re.search(r'\{DIALOGUE_LOAD_PORTRAIT\s+([^}]+)\}', body)
            with open(out, 'w', encoding='utf-8') as f:
                f.write(f'; Made by build.py for {lang} from {os.path.relpath(txt(rel), ROOT)}; do not edit.\n'
                        f'; Runs the script from banks $50-$6F (text/dialogue/ExHiROMLayout.asm).\n'
                        f'DIALOGUE_SET_TEXT {label}\n'
                        'DIALOGUE_EOF\n')
                if portrait:
                    f.write('; Not run: the portrait rlDialogueFindPortraitIDInText and\n'
                            '; rlDialogueFindRawPortraitIDInText look for (they scan 256 bytes,\n'
                            '; past the end).\n'
                            f'DIALOGUE_LOAD_PORTRAIT {portrait.group(1).strip()}\n')
        place(name + '.dialogue.txt', [txt(rel)], make_stub)
    def make_layout(out):
        with open(out, 'w', encoding='utf-8') as f:
            f.write(f'; Made by build.py for {lang}; do not edit. The {len(moved)} {lang} dialogue\n'
                    '; script(s) whose files in the dialogue banks are stubs (DIALOGUE_SET_TEXT).\n'
                    '; Included by build.asm at $500000.\n\n')
            for rel, label in moved:
                inc = 'compiled/' + rel[len('text/dialogue/'):-4] + '.full.dialogue.txt'
                f.write(f'  #DIALOGUE_EXHIROM_ALIGN {label}, {label}_End\n'
                        f'{label}\n'
                        f'  .include "{inc}"\n'
                        f'{label}_End\n\n')
    # Written every build (it is small): the list of moved files can change
    # without any of them changing.
    layout = os.path.join(gen, 'text', 'dialogue', 'ExHiROMLayout.asm')
    os.makedirs(os.path.dirname(layout), exist_ok=True)
    make_layout(layout)
    dst = os.path.join(tree, 'text', 'dialogue', 'ExHiROMLayout.asm')
    if os.path.lexists(dst):
        os.remove(dst)
    _link(layout, dst)
    if jobs:
        import encode_dialogue
        pages = encode_dialogue.read_font(font)
        for t, o, rel in jobs:
            encode_dialogue.encode_file(t, pages, o)
            stamp(o, 'tools/encode_dialogue.py', f'{os.path.relpath(t, ROOT)}'.replace(os.sep, '/'))

    # The Jugdral history (text/JugdralHistory.md or text/JugdralHistory.txt). With
    # fonts/jugdral_history.json the language draws it as pre-rendered rows
    # (tools/jugdral_history_render.py: the entry table, the rows for bank $74 and an
    # empty dialogue file); otherwise it is compiled line by line with the language's
    # font, and its widths checked against the 160 px a line gets.
    history_cfg = os.path.join(ROOT, 'locales', lang, 'fonts', 'jugdral_history.json')
    history_rel = ('text/JugdralHistory.md' if 'text/JugdralHistory.md' in files
                   else 'text/JugdralHistory.txt' if 'text/JugdralHistory.txt' in files
                   else None)
    if history_rel and os.path.exists(history_cfg):
        import json
        render_tool = os.path.join(ROOT, 'tools', 'jugdral_history_render.py')
        cfg = json.load(open(history_cfg, encoding='utf-8'))
        faces = set()
        for kind in ('text', 'year', 'heading'):
            spec = cfg[kind]
            if 'sheet' in spec:
                sheet = os.path.join(os.path.dirname(history_cfg), spec['sheet'])
                faces |= {sheet, os.path.splitext(sheet)[0] + '.txt',
                          os.path.join(ROOT, 'tools', 'tone_font.py')}
            else:
                faces.add(os.path.join(os.path.dirname(history_cfg), spec.get('font', cfg.get('font'))))
        deps = [src(history_rel), history_cfg, render_tool, *sorted(faces)]
        rendered = []

        def render_history(out):
            if not rendered:
                run_tool('tools/jugdral_history_render.py', src(history_rel),
                         history_cfg, gen)
                rendered.append(True)
        for rel in ('text/JugdralHistoryEntries.asm', 'text/JugdralHistoryRows.asm',
                    'text/JugdralHistory.dialogue.txt'):
            place(rel, deps, render_history)
    elif history_rel == 'text/JugdralHistory.txt':
        history_tool = os.path.join(ROOT, 'tools', 'jugdral_history.py')
        def make_history(out):
            run_tool('tools/jugdral_history.py', src('text/JugdralHistory.txt'), font, out,
                     '--width-root', tree)
        place('text/JugdralHistory.dialogue.txt',
              [src('text/JugdralHistory.txt'), font, history_tool,
               os.path.join(ROOT, 'engine', 'save', 'jugdral_history.asm'),
               src('data/dialogue/DialogueFontWidth.asm')], make_history)

    # 1b. Menu text name tables & fixed menu strings: tools/menu_vwf.py renders the
    # language's text/menutext/<Table>.asm and text/menutext/strings/<File>.asm
    # into 4-byte descriptors and strips.
    menu_tables = sorted(r for r in files if re.match(r'^text/menutext/[^/]+\.asm$', r))
    menu_strings = sorted(r for r in files if re.match(r'^text/menutext/strings/[^/]+\.asm$', r))
    if menu_tables or menu_strings:
        import json
        menu_font_cfg_path = os.path.join(ROOT, 'locales', lang, 'fonts', 'menu_font.json')
        menu_font_cfg = json.load(open(menu_font_cfg_path, encoding='utf-8'))
        menu_bdf = os.path.join(ROOT, 'locales', lang, 'fonts', menu_font_cfg['bdf'])
        # The tone copies of name tables (menu_font.json "tone"), and the pixel
        # sheets the fonts are drawn from.
        tone_cfg = menu_font_cfg.get('tone', {})
        tone_tables = [f'text/menutext/Tone{t}.asm' for t in tone_cfg.get('tables', {})]
        sheets = [os.path.join(dp, f) for dp, _, fs in os.walk(os.path.join(ROOT, 'locales', lang, 'fonts'))
                  for f in fs if f.endswith(('.png', '.txt'))]
        outs = menu_tables + menu_strings + tone_tables + ['text/menutext/VWFStrips.asm']
        deps = ([src(r) for r in menu_tables + menu_strings]
                + [os.path.join(ROOT, r) for r in menu_tables + menu_strings]
                + [os.path.join(ROOT, 'tools', f) for f in ('menu_vwf.py', 'tone_font.py', 'label_font.py')]
                + [menu_font_cfg_path, menu_bdf] + sheets
                + [os.path.join(ROOT, 'locales', lang, 'fonts', f) for f in ('label_font.json', 'alagard/alagard.ttf')])
        if any(is_newer(deps + [os.path.abspath(__file__)], os.path.join(gen, o)) for o in outs):
            run_tool('tools/menu_vwf.py', lang, gen)
            built += len(outs)
        for o in outs:
            dst = os.path.join(tree, o)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            if os.path.lexists(dst):
                os.remove(dst)
            _link(os.path.join(gen, o), dst)

    # 1b'. The phase banner's army names (engine/localization/
    # phase_banner_names.asm): each name of the language's FactionNames.asm
    # as full-width capitals for the vanilla menu font, paired with the
    # address of its entry in aFactionNames.
    names_rel = 'text/menutext/FactionNames.asm'
    banner_rel = 'text/menutext/FactionBannerNames.asm'

    def make_banner_names(out):
        pairs, strings = [], []
        for line in open(src(names_rel), encoding='utf-8'):
            m = re.match(r'^(\w+)\s+\.text\s+"(.*)\\n"\s*$', line)
            if not m:
                continue
            label, name = m.groups()
            if not re.fullmatch(r"[A-Za-z ]+", name):
                sys.exit(f'{names_rel}: {label} "{name}": the phase banner draws only letters and spaces '
                         f'(full-width capitals in the menu font)')
            wide = ''.join('　' if c == ' ' else chr(ord(c.upper()) + 0xFEE0) for c in name)
            short = label[len('Faction'):] if label.startswith('Faction') else label
            pairs.append(f'        .word <>aFactionNames.{label}, <>aFactionBannerName{short}\n')
            strings.append(f'      aFactionBannerName{short} .text "{wide}\\n"\n')
        with open(out, 'w', encoding='utf-8') as f:
            f.write(f'; Made by build.py for {lang} from locales/{lang}/{names_rel}; do not edit.\n'
                    '; The phase banner\'s army names (engine/localization/phase_banner_names.asm).\n\n'
                    '    .section FactionBannerNamesSection\n\n'
                    '      aFactionBannerNamePairs\n' + ''.join(pairs) +
                    '      aFactionBannerNamePairsEnd\n\n'
                    '        .enc "SJIS"\n' + ''.join(strings) +
                    '        .enc "none"\n\n'
                    '    .endsection FactionBannerNamesSection\n')
    place(banner_rel, [src(names_rel)], make_banner_names)

    # 1b''. The item window's name sort (data/item/ItemNameSortScores.asm, read
    # by rsItemWindowGetNameSortScores): the language's item names in
    # alphabetical order, one byte per effective item ID (the ItemData.csv
    # rows), lower first; items with the same name share a value, as in jpn.
    items_rel = 'text/menutext/ItemNames.asm'
    sort_rel = 'data/item/ItemNameSortScores.asm'

    def make_item_sort(out):
        names = {}
        for line in open(src(items_rel), encoding='utf-8'):
            m = re.match(r'^(\w+)\s+\.text\s+"(.*?)(?:\\n)?"\s*$', line)
            if m:
                names[m.group(1)] = m.group(2)
        offsets = {}
        for r in csv.reader(open(os.path.join(ROOT, 'data', 'item', 'ItemNameOffsets.csv'), encoding='utf-8')):
            if len(r) > 1 and r[1].startswith('aItemNames.'):
                offsets[r[0]] = r[1].split('.')[1].split()[0]
        rows = list(csv.reader(open(os.path.join(ROOT, 'data', 'item', 'ItemData.csv'), encoding='utf-8')))
        col = rows[0].index('Name')
        items = [(r[0] or r[1], names[offsets[r[col]]]) for r in rows[1:] if r and (r[0] or r[1])]
        order = sorted({n.casefold() for _, n in items})
        if len(order) > 256:
            sys.exit(f'{items_rel}: {len(order)} distinct item names; the sort table holds byte values')
        rank = {n: i for i, n in enumerate(order)}
        with open(out, 'w', encoding='utf-8') as f:
            f.write(f'; Made by build.py for {lang} from locales/{lang}/{items_rel}; do not edit.\n'
                    '; The item window\'s name sort (rsItemWindowGetNameSortScores): one byte per\n'
                    '; effective item ID, the rank of its name in alphabetical order.\n\n')
            f.writelines(f'  .byte ${rank[n.casefold()]:02X} ; {label}: {n}\n' for label, n in items)
    place(sort_rel, [src(items_rel), os.path.join(ROOT, 'data', 'item', 'ItemData.csv'),
                     os.path.join(ROOT, 'data', 'item', 'ItemNameOffsets.csv')], make_item_sort)

    # 1c. Chapter title cards: tools/chapter_titles.py packs the language's
    # gfx/ui/ChapterTitleCards.png into each card's tiles and tilemap
    # (gfx/ui/ChapterTitleCards/ChapterTitleCards.asm, which build.asm includes
    # in bank $70 for every language but jpn).
    cards_rel = 'gfx/ui/ChapterTitleCards.png'
    if cards_rel not in files:
        sys.exit(f'locales/{lang}/{cards_rel} is missing: render it with '
                 f'tools/chapter_titles.py render {lang}')
    cards_dir = 'gfx/ui/ChapterTitleCards'
    cards_asm = os.path.join(gen, cards_dir, 'ChapterTitleCards.asm')
    if is_newer([src(cards_rel), os.path.join(ROOT, 'tools', 'chapter_titles.py'),
                 os.path.abspath(__file__)], cards_asm):
        run_tool('tools/chapter_titles.py', 'pack', src(cards_rel), os.path.join(gen, cards_dir))
        built += 1
    os.makedirs(os.path.join(tree, cards_dir), exist_ok=True)
    for name in sorted(os.listdir(os.path.join(gen, cards_dir))):
        dst = os.path.join(tree, cards_dir, name)
        if os.path.lexists(dst):
            os.remove(dst)
        _link(os.path.join(gen, cards_dir, name), dst)

    # 2. CSV tables
    for rel in sorted(r for r in files if r.startswith('data/') and r.endswith('.csv')):
        def make(out, rel=rel):
            write_csv_asm(src(rel), out)
            stamp(out, 'tools/csv_asm.py', f'locales/{lang}/{rel}')
        place(rel[:-4] + '.csv.asm', [src(rel)], make)

    # 3. Plain tile sheets (uncompressed only; compressed sheets with .comp or under gfx/build/ need packers/stream_layout)
    def is_plain_sheet(rel):
        return (re.match(r'^gfx/(?!effects/|build/).*\.[24]bpp\.png$', rel)
                and not os.path.exists(os.path.join(ROOT, rel[:-4] + '.comp')))

    plain_sheets = sorted(r for r in files if is_plain_sheet(r))
    for rel in plain_sheets:
        def make(out, rel=rel):
            with open(out, 'wb') as f:
                f.write(gfx.png_to_bpp(src(rel), gfx.depth_of(src(rel))))
        place(rel[:-4], [src(rel)], make)

    # 4. Compressed sheets & tilemaps. A gfx/build/<dir>/NAME.[24]bpp.png or
    # NAME.bin that a .streams manifest in <dir> names is converted (if PNG) and
    # compressed afresh, and its stream moves to bank $71 (gfx/build/localized/
    # Layout.asm, which build.asm includes there for every language but jpn): an
    # edited stream rarely compresses to its old size, and the streams after it
    # should not move. The region's Layout.asm is copied with the stream's label
    # taken off its vanilla bytes, which stay where they were, unread.
    loc_dir = 'gfx/build/localized'
    os.makedirs(os.path.join(gen, loc_dir), exist_ok=True)
    stream_sheets, moved = [], []          # moved: (label, name.ext, folder)
    for rel in sorted(files):
        m = re.match(r'^(gfx/build/[^/]+)/([^/]+)\.(?:([24]bpp)\.png|(bin))$', rel)
        if not m:
            continue
        folder, name, bpp_ext, bin_ext = m.groups()
        ext = bpp_ext or bin_ext
        labels = [label for sp in glob.glob(os.path.join(ROOT, folder, '*.streams'))
                  for label, n in _iter_streams_entries(sp) if n == name]
        if not labels:
            continue
        stream_sheets.append(rel)
        moved.append((labels[0], f'{name}.{ext}', folder))

        def make_lz(out, rel=rel, bin_ext=bin_ext):
            if bin_ext:
                raw = open(src(rel), 'rb').read()
            else:
                raw = gfx.png_to_bpp(src(rel), gfx.depth_of(src(rel)))
            with open(out[:-3], 'wb') as f:
                f.write(raw)
            with open(out, 'wb') as f:
                f.write(gfx.lz(raw, ''))          # no original: compress afresh
        place(f'{loc_dir}/{name}.{ext}.lz', [src(rel)], make_lz)

    # Scene pictures: a PNG that a gfx/ .scene.json names as a "png" layer
    # (the title intro's captions) is packed afresh by scene_pack (fresh: the
    # manifest's own writable sheets start empty, so only the new art's tiles
    # count against max_tiles). Each compressed output, sheet or tilemap, moves
    # to bank $71 as above; an uncompressed one replaces its file.
    import scene_pack
    layer_of = {}
    for mp in scene_pack.manifests():
        for layer in scene_pack.load_manifest(mp)['layers']:
            if 'png' in layer:
                for name in [layer['png'], *(layer.get('overlays') or ())]:
                    rel = os.path.relpath(os.path.join(os.path.dirname(mp), name), ROOT).replace(os.sep, '/')
                    layer_of[rel] = (mp, name)
    scene_pngs = sorted(r for r in files if r in layer_of)
    by_manifest = {}
    for rel in scene_pngs:
        mp, png = layer_of[rel]
        by_manifest.setdefault(mp, {})[png] = src(rel)

    # The world map, drawn for a language with its own WorldMapLabels.json by
    # tools/world_map_render.py from the terrain and region bitmaps: its three
    # pictures replace the vanilla ones and are packed as above.
    wm_labels = 'gfx/scenes/worldmap/WorldMapLabels.json'
    if wm_labels in files:
        import world_map_render
        wm_dir = 'gfx/scenes/worldmap'
        wm_deps = world_map_render.inputs(lang)
        wm_cache = {}

        def make_wm(out):
            if not wm_cache:
                print(f'{lang}: drawing the world map (tools/world_map_render.py)', flush=True)
                try:
                    wm_cache.update(world_map_render.render(lang, log=lambda *a: None))
                except ValueError as e:
                    sys.exit(f'{lang}: {e}')
            wm_cache[os.path.basename(out)].save(out)
        mp = world_map_render.MANIFEST
        for name in ('WorldMap.png', 'WorldMapCities.png', 'WorldMapLabels.png'):
            place(f'{wm_dir}/{name}', wm_deps, make_wm)
            by_manifest.setdefault(mp, {})[name] = os.path.join(gen, wm_dir, name)
    for mp, pngs in sorted(by_manifest.items()):
        m = scene_pack.load_manifest(mp)
        outputs = [s['comp'][:-5] if 'comp' in s else s['png'][:-4]
                   for s in m['sheets'] if s.get('writable', False)] + \
            [out for l in m['layers'] for out in scene_pack.layer_outputs(l)]
        own = [os.path.join(os.path.dirname(mp), n) for l in m['layers'] if 'png' in l
               for n in [l['png'], *(l.get('overlays') or ())] if n not in pngs]
        deps = [mp, *pngs.values(), *own, os.path.join(ROOT, 'tools', 'scene_pack.py')]
        packed = {}

        def result(mp=mp, pngs=pngs, packed=packed):
            if not packed:
                try:
                    sheets, tilemaps = scene_pack.pack_scene(mp, write=False, layer_pngs=pngs, fresh=True,
                                                              lang=lang)
                except ValueError as e:
                    sys.exit(f'{lang}: {e}')
                packed.update({os.path.relpath(k, ROOT).replace(os.sep, '/'): v
                               for k, v in {**sheets, **tilemaps}.items()})
            return packed

        for rel in outputs:
            if not os.path.exists(os.path.join(ROOT, rel + '.comp')):
                def make_raw(out, rel=rel, result=result):
                    open(out, 'wb').write(result()[rel])
                place(rel, deps, make_raw)
                continue
            mm = re.match(r'^(gfx/build/[^/]+)/([^/]+)\.([24]bpp|bin)$', rel)
            labels = [label for sp in glob.glob(os.path.join(ROOT, mm.group(1), '*.streams'))
                      for label, n in _iter_streams_entries(sp) if n == mm.group(2)] if mm else []
            if not labels:
                sys.exit(f'{lang}: {rel} is compressed, but no .streams manifest in its folder names it')
            folder, name, ext = mm.groups()
            moved.append((labels[0], f'{name}.{ext}', folder))

            def make_scene_lz(out, rel=rel, result=result):
                raw = result()[rel]
                open(out[:-3], 'wb').write(raw)
                open(out, 'wb').write(gfx.lz(raw, ''))
            place(f'{loc_dir}/{name}.{ext}.lz', deps, make_scene_lz)

    # Grid tilemaps with a compressed tilemap (the ranking screen's): the CSV
    # is read as scene_pack reads it, and the tilemap moves to bank $71 as
    # above. Uncompressed ones are section 5's.
    grids = {}
    for mp in scene_pack.manifests():
        for layer in scene_pack.load_manifest(mp)['layers']:
            if 'grid' in layer:
                rel = os.path.relpath(os.path.join(os.path.dirname(mp), layer['grid']), ROOT).replace(os.sep, '/')
                grids[rel] = layer
    comp_grids = sorted(r for r in files if r in grids
                        and os.path.exists(os.path.join(ROOT, grids[r]['tilemap'] + '.comp')))
    for rel in comp_grids:
        layer = grids[rel]
        mm = re.match(r'^(gfx/build/[^/]+)/([^/]+)\.bin$', layer['tilemap'])
        labels = [label for sp in glob.glob(os.path.join(ROOT, mm.group(1), '*.streams'))
                  for label, n in _iter_streams_entries(sp) if n == mm.group(2)] if mm else []
        if not labels:
            sys.exit(f'{lang}: {layer["tilemap"]} is compressed, but no .streams manifest in its folder names it')
        folder, name = mm.groups()
        moved.append((labels[0], f'{name}.bin', folder))

        def make_grid_lz(out, rel=rel, layer=layer):
            words = scene_pack.read_grid(src(rel), layer['width'], layer['height'])
            raw = struct.pack(f'<{len(words)}H', *words)
            open(out[:-3], 'wb').write(raw)
            open(out, 'wb').write(gfx.lz(raw, ''))
        place(f'{loc_dir}/{name}.bin.lz', [src(rel)], make_grid_lz)

    for folder in sorted({f for _, _, f in moved}):
        def make_layout(out, folder=folder):
            text = open(os.path.join(ROOT, folder, 'Layout.asm'), encoding='utf-8').read()
            for label, file_name, f in moved:
                if f != folder:
                    continue
                # The comment goes after any offset and length (a stream split
                # at a bank boundary: .binary "NAME.lz", $0, $298D).
                text, n = re.subn(rf'^(\s*){re.escape(label)} (\.binary "{re.escape(file_name)}\.lz"(?:,[^;\n]*?)?)[ \t]*(?=;|$)',
                                  rf'\1\2 ; was {label}: {lang} loads its own from bank $71',
                                  text, flags=re.M)
                if n != 1:
                    sys.exit(f'{folder}/Layout.asm: no line labels {label}')
            open(out, 'w', encoding='utf-8').write(
                f'; Made by build.py for {lang} from {folder}/Layout.asm; do not edit.\n' + text)
        # Which labels move is an input too: kept in a file beside it, rewritten
        # only when the list changes, so a stream that starts or stops moving
        # remakes the Layout.asm.
        moved_list = os.path.join(gen, folder, 'Layout.moved')
        want = ''.join(f'{label} {file_name}\n' for label, file_name, f in sorted(moved) if f == folder)
        if not os.path.exists(moved_list) or open(moved_list, encoding='utf-8').read() != want:
            os.makedirs(os.path.dirname(moved_list), exist_ok=True)
            open(moved_list, 'w', encoding='utf-8').write(want)
        place(f'{folder}/Layout.asm', [os.path.join(ROOT, folder, 'Layout.asm'), moved_list], make_layout)

    loc_list = os.path.join(gen, loc_dir, 'Localized.streams')
    base = open(os.path.join(ROOT, loc_dir, 'Localized.streams'), encoding='utf-8').read()
    open(loc_list + '.new', 'w', encoding='utf-8').write(
        f'# Made by build.py for {lang} from {loc_dir}/Localized.streams; do not edit.\n' + base
        + ''.join(f'{label} {file_name.rsplit(".", 1)[0]}\n' for label, file_name, _ in moved))
    if not os.path.exists(loc_list) or open(loc_list).read() != open(loc_list + '.new').read():
        os.replace(loc_list + '.new', loc_list)
    else:
        os.remove(loc_list + '.new')
    loc_layout = os.path.join(gen, loc_dir, 'Layout.asm')
    lz_paths = [os.path.join(gen, loc_dir, f + '.lz') for _, f, _ in moved]
    if is_newer([loc_list, os.path.join(ROOT, 'tools', 'stream_layout.py')] + lz_paths, loc_layout):
        run_tool('tools/stream_layout.py', loc_list, loc_layout)
        built += 1
    os.makedirs(os.path.join(tree, loc_dir), exist_ok=True)
    for name in sorted(os.listdir(os.path.join(gen, loc_dir))):
        dst = os.path.join(tree, loc_dir, name)
        if os.path.lexists(dst):
            os.remove(dst)
        _link(os.path.join(gen, loc_dir, name), dst)

    # 5. Grid tilemaps: a layout CSV (a "grid" layer of a gfx/ .scene.json) is
    # read as scene_pack.py reads it into its uncompressed tilemap .bin (a
    # compressed one moved to bank $71 in 4).
    grid_files = sorted(r for r in files if r in grids)
    for rel in grid_files:
        layer = grids[rel]
        tm = layer['tilemap']
        if rel in comp_grids:
            continue

        def make_tm(out, rel=rel, layer=layer):
            words = scene_pack.read_grid(src(rel), layer['width'], layer['height'])
            with open(out, 'wb') as f:
                f.write(struct.pack(f'<{len(words)}H', *words))
        place(tm, [src(rel)], make_tm)

    handled = (set(texts) | {font_rel} | set(menu_tables) | set(menu_strings)
               | {r for r in files if r.startswith('data/') and r.endswith('.csv')}
               | set(plain_sheets) | {cards_rel} | set(stream_sheets) | set(scene_pngs) | set(grid_files)
               | {wm_labels})
    for rel in sorted(files - handled):
        for pattern, tool in UNSUPPORTED_OVERLAY:
            if pattern.match(rel):
                print(f'warning: locales/{lang}/{rel} is an input of {tool}, which '
                      f'does not run per language yet; it has no effect', file=sys.stderr)
    print(f'{lang}: {built} generated file(s) rebuilt in .build/{lang}.gen/', flush=True)


def assemble(out_name, log_name, lang='jpn', defines=()):
    """Assemble build.asm with 64tass into out_name, writing output to log_name.

    jpn assembles in place; other languages in their shadow tree (shadow_tree,
    already built) with -D LANG, writing labels and the log there. defines are
    the --define options, NAME=VALUE each (include/Config.h)."""
    tass = find_64tass()
    cwd = ROOT
    labels = 'labels.txt'
    flags = []
    if lang != 'jpn':
        cwd = os.path.join(ROOT, '.build', lang)
        flags = ['-D', f'LANG="{lang}"']
        out_name = os.path.join(ROOT, out_name)
    for define in defines:
        flags += ['-D', define]
    cmd = [tass, *ASFLAGS, *asmlib.include_flags(lang), *flags, '-o', out_name,
           '--vice-labels', '-l', labels, 'build.asm']
    res = subprocess.run(cmd, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    log_path = os.path.join(cwd, log_name)
    with open(log_path, 'w', encoding='utf-8') as f:
        f.write(res.stdout)
    if res.returncode != 0:
        err_lines = [l for l in res.stdout.splitlines() if 'error' in l.lower()]
        for l in err_lines[:20]:
            print(l, file=sys.stderr)
        sys.exit(f'Assembly failed; see {os.path.relpath(log_path, ROOT)}')
    shadows = [l for l in res.stdout.splitlines()
               if '[-Wshadow]' in l and not l.startswith(ALLOWED_SHADOWS)]
    if shadows:
        for l in shadows[:20]:
            print(l, file=sys.stderr)
        sys.exit(f'{len(shadows)} shadowed name(s): a name defined twice where both are seen; '
                 f'rename one (see {os.path.relpath(log_path, ROOT)})')


def verify():
    """Verify FE4Disassembly.sfc SHA-1 and internal code checksums against fe4.sfc."""
    out_path = os.path.join(ROOT, OUT)
    rom_path = os.path.join(ROOT, ROM)
    sha = hashlib.sha1(open(out_path, 'rb').read()).hexdigest()
    if sha == EXPECTED_SHA1:
        print(f'OK: {OUT} matches the original ROM')
        run_tool('tools/checksums.py', '--verify', OUT)
        return
    print(f'MISMATCH: {OUT} differs from the original ROM', file=sys.stderr)
    a = open(rom_path, 'rb').read()
    b = open(out_path, 'rb').read()
    if len(a) != len(b):
        print(f'  size differs: original {len(a):,} bytes, built {len(b):,} bytes', file=sys.stderr)
    diffs = [i for i, (x, y) in enumerate(zip(a, b)) if x != y]
    for i in diffs[:10]:
        print(f'  {0xC00000 + i:06X}: original {a[i]:02X}, built {b[i]:02X}', file=sys.stderr)
    print(f'  {len(diffs):,} bytes differ', file=sys.stderr)
    sys.exit(1)


def cmd_clean():
    """Remove generated build artifacts."""
    patterns = [
        os.path.join(ROOT, 'gfx', '**', '*.4bpp'),
        os.path.join(ROOT, 'gfx', '**', '*.2bpp'),
        os.path.join(ROOT, 'gfx', '**', '*.4bpp.lz'),
        os.path.join(ROOT, 'gfx', '**', '*.2bpp.lz'),
        os.path.join(ROOT, 'gfx', '**', '*.bin.lz'),
        os.path.join(ROOT, 'gfx', '**', 'Layout.asm'),
        os.path.join(ROOT, 'audio', '**', '*.bin.lz'),
    ]
    for pat in patterns:
        for p in glob.glob(pat, recursive=True):
            if os.path.isfile(p):
                os.remove(p)
    for compiler in ASSET_COMPILERS:
        if os.path.exists(os.path.join(ROOT, compiler)):
            run_tool(compiler, 'clean')
    for fname in (OUT, 'FE4Padded.sfc', 'log.txt', 'labels.txt'):
        p = os.path.join(ROOT, fname)
        if os.path.exists(p):
            os.remove(p)
    for p in glob.glob(os.path.join(ROOT, glob.escape(PROJECT['name']) + '_*.sfc')):
        os.remove(p)
    remove_old_generated()
    shutil.rmtree(os.path.join(ROOT, '.build'), ignore_errors=True)


def cmd_coverage():
    """Build with $00 and $FF base ROMs to prove 100% source coverage."""
    tass = find_64tass()
    with tempfile.TemporaryDirectory() as tmp:
        src = os.path.join(tmp, 'src')
        shutil.copytree(
            ROOT,
            src,
            ignore=shutil.ignore_patterns('.git', '*.smc', OUT),
        )
        for fill in (0x00, 0xFF):
            with open(os.path.join(src, ROM), 'wb') as f:
                f.write(bytes([fill]) * 0x400000)
            out_file = os.path.join(tmp, f'{fill:02X}.sfc')
            subprocess.run(
                [tass, *ASFLAGS, *asmlib.include_flags(), '-o', out_file, 'build.asm'],
                cwd=src,
                check=True,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
            )
        a = open(os.path.join(tmp, '00.sfc'), 'rb').read()
        b = open(os.path.join(tmp, 'FF.sfc'), 'rb').read()
        n = sum(x == y for x, y in zip(a, b))
        print(f'Coverage: {n:,} of {len(a):,} bytes built from source ({n / len(a) * 100:.2f}%)')


def build_lang(lang, disable_checks=False, defines=()):
    """Build a non-jpn language: generate, assemble in its shadow tree, write checksums."""
    generate()
    run_tool('tools/check_paths.py')
    out = lang_out(lang)
    tree = shadow_tree(lang)
    generate_overlay(lang, tree)
    assemble(out, 'log.txt', lang, defines)
    cs_args = ['--update', out, '--labels', os.path.join('.build', lang, 'labels.txt')]
    if disable_checks:
        cs_args.append('--disable-checks')
    run_tool('tools/checksums.py', *cs_args)
    return out


def cmd_test(full=False, lang='jpn', defines=(), hook_args=()):
    """Run static validation checks and tool self-tests, then project.toml's test_hook.

    In a project that does not build jpn (project.toml: languages), the language
    is built first and the checks that read a build read it; those that compare
    with the jpn build are skipped."""
    failures = []
    build_jpn = 'jpn' in languages()
    out = None
    labels_args = []
    if not build_jpn:
        out = build_lang(lang, defines=defines)
        labels_args = ['--labels', os.path.join(ROOT, '.build', lang, 'labels.txt')]

    def check(label, rel_tool, *args, check_stdout=None):
        print(f'==> {label} ...', flush=True)
        res = run_tool(rel_tool, *args, check=False, capture=True)
        ok = res.returncode == 0
        if ok and check_stdout is not None:
            ok = check_stdout(res.stdout)
        if ok:
            print(f'PASS: {label}')
        else:
            print(f'FAIL: {label}', file=sys.stderr)
            if res.stdout.strip():
                print(res.stdout.strip(), file=sys.stderr)
            if res.stderr.strip():
                print(res.stderr.strip(), file=sys.stderr)
            failures.append(label)

    # Static checks
    check('check_paths', 'tools/check_paths.py')
    check('stale_notes', 'tools/stale_notes.py',
          check_stdout=lambda s: '0 are reached now' in s)
    lang_args = [] if build_jpn else ['--lang', lang]
    check('bank_addresses', 'tools/bank_addresses.py', *lang_args,
          check_stdout=lambda s: s.strip() == '')
    check('raw_addresses', 'tools/raw_addresses.py', *lang_args,
          check_stdout=lambda s: '0 label, 0 entry, 0 offset; 0 local labels to add' in s)
    check('code_pointers', 'tools/code_pointers.py', *labels_args,
          check_stdout=lambda s: 'Raw stores: 0.' in s)
    check('sound_kinds', 'tools/sound_kinds.py')
    check('names', 'tools/names.py', '--check')
    check('check_tables', 'tools/check_tables.py')
    check('check_wram', 'tools/check_wram.py', *lang_args)
    check('check_raw_pointers', 'tools/check_raw_pointers.py', *labels_args)
    check('save_budget', 'tools/save_budget.py', '--check')
    # Not a check: keeps the (uncommitted) reference index in docs/reference/ current.
    check('reference index', 'tools/reference.py')

    fast_selftests = [
        'tools/gfx_inventory.py',
        'tools/gfx.py',
        'tools/chapter_maps.py',
        'tools/map_battle_layouts.py',
        'tools/portrait_pack.py',
        'tools/scene_pack.py',
        'tools/item_icons.py',
        'tools/font_preview.py',
        'tools/map_sprites.py',
        'tools/map_battle_sprites.py',
        'tools/battle_animations.py',
        'tools/battle_effects.py',
        'tools/battle_scene_palettes.py',
        'tools/palettes.py',
        'tools/decompress.py',
        'tools/check_overlaps.py',
        'tools/chapter_titles.py',
        'tools/label_font.py',
        'tools/check_tables.py',
        'tools/check_bank_space.py',
        'tools/check_wram.py',
        'tools/save_budget.py',
    ]
    for tool in fast_selftests:
        if not build_jpn and tool in JPN_SELFTESTS:
            print(f'SKIP: {os.path.basename(tool)} --self-test (tests the tool against the jpn build)')
        elif os.path.exists(os.path.join(ROOT, tool)):
            check(f'{os.path.basename(tool)} --self-test', tool, '--self-test')

    if build_jpn:
        check('check_overlaps (jpn)', 'tools/check_overlaps.py')
    check('dialogue_lint (jpn)', 'tools/dialogue_lint.py', '--lang', 'jpn', '--baseline')
    if lang != 'jpn':
        check(f'dialogue_lint ({lang})', 'tools/dialogue_lint.py', '--lang', lang, '--baseline')
    check(f'world_map_cities ({lang})', 'tools/world_map_cities.py', 'check', '--lang', lang)

    if full:
        slow_selftests = [
            ('tools/backgrounds.py', '--self-test'),
            ('tools/battle_frames.py', '--self-test'),
            ('tools/battle_moves.py', '--self-test'),
            ('tools/sound.py', '--self-test'),
            ('tools/dialogue.py', '--self-test'),
            ('tools/dialogue_md.py', '--self-test'),
            ('tools/compress.py', '--self-test'),
            ('tools/disasm.py', '--selftest'),
        ]
        for tool, flag in slow_selftests:
            if not build_jpn and tool in JPN_SELFTESTS:
                print(f'SKIP: {os.path.basename(tool)} {flag} (tests the tool against the jpn build)')
            elif os.path.exists(os.path.join(ROOT, tool)):
                check(f'{os.path.basename(tool)} {flag}', tool, flag)

    if lang != 'jpn':
        loc = os.path.join(ROOT, 'locales', lang)
        if os.path.exists(os.path.join(loc, 'fonts', 'font.json')):
            check(f'dialogue_font.py {lang} --check', 'tools/dialogue_font.py', lang, '--check')
        out = out or build_lang(lang, defines=defines)
        check(f'{out} checksums', 'tools/checksums.py', '--verify', out,
              '--labels', os.path.join('.build', lang, 'labels.txt'))
        check(f'{out} dialogue stubs', 'tools/dialogue_stubs.py', out,
              os.path.join('.build', lang, 'labels.txt'))
        check('vwf_slots.py --check', 'tools/vwf_slots.py', '--check',
              *([] if build_jpn else [*labels_args, '--rom', os.path.join(ROOT, out)]))
        check(f'check_overlaps ({lang})', 'tools/check_overlaps.py', '--lang', lang)
        # Routines at their jpn addresses (hooks the same size as the code they
        # replace): against a fresh jpn build's labels.txt (a few seconds). Not in
        # a project that does not build jpn: its code is free to move.
        if build_jpn:
            print('==> jpn build (for its labels) ...', flush=True)
            define_args = [arg for define in defines for arg in ('--define', define)]
            jpn = subprocess.run([sys.executable, os.path.join(ROOT, 'build.py'), 'build', '--lang', 'jpn',
                                  *define_args], cwd=ROOT, capture_output=True, text=True)
            if jpn.returncode != 0:
                print(jpn.stdout + jpn.stderr, file=sys.stderr)
                failures.append('jpn build')
            else:
                check(f'check_code_addresses ({lang})', 'tools/check_code_addresses.py', lang)
        # Line widths are dialogue_lint's (above): every box, with the battle quotes at 160.

    hook = PROJECT['test_hook']
    if hook:
        print(f'==> {hook} ...', flush=True)
        res = subprocess.run([sys.executable, os.path.join(ROOT, hook), '--lang', lang,
                              '--rom', os.path.join(ROOT, lang_out(lang)), *hook_args], cwd=ROOT)
        if res.returncode == 0:
            print(f'PASS: {hook}')
        else:
            print(f'FAIL: {hook}', file=sys.stderr)
            failures.append(hook)

    if failures:
        sys.exit(f'\n{len(failures)} check(s) failed: {", ".join(failures)}')
    print('\nAll checks passed.')


def main():
    os.chdir(ROOT)
    langs = languages()
    default_lang = PROJECT['lang']
    if default_lang not in langs:
        sys.exit(f'project.toml: lang {default_lang!r} is not one of the languages it builds, '
                 f'{", ".join(langs)}')
    verify_build = PROJECT['verify']
    build_help = (f'Build {OUT} and compare against {ROM}' if verify_build
                  else f'Build {OUT} and update checksums (project.toml: verify = false)')
    # --lang, --define and --disable-checks are accepted before or after the command.
    common = argparse.ArgumentParser(add_help=False)
    common.add_argument('--lang', choices=langs, default=argparse.SUPPRESS,
                        help=f'language to build (default {default_lang})')
    defining = argparse.ArgumentParser(add_help=False)
    # Its own dest: a subcommand's values would replace the ones before the command.
    defining.add_argument('--define', action='append', metavar='NAME=VALUE', dest='define_after',
                          default=[], help='set a build option (include/Config.h); repeatable')
    ap = argparse.ArgumentParser(add_help=True, description='FE4 Disassembly build driver')
    ap.add_argument('--lang', choices=langs, default=default_lang,
                    help=f'language to build (default {default_lang})')
    ap.add_argument('--define', action='append', metavar='NAME=VALUE', default=[],
                    help='set a build option (include/Config.h); repeatable')
    ap.add_argument('--disable-checks', action='store_true',
                    help='with build when project.toml has verify = false, or mod')
    sub = ap.add_subparsers(dest='cmd')

    p_build = sub.add_parser('build', parents=[common, defining], help=build_help)
    p_build.add_argument('--disable-checks', action='store_true', default=argparse.SUPPRESS)

    p_mod = sub.add_parser('mod', parents=[common, defining],
                           help=f'Build {OUT} without {ROM} and update checksums')
    p_mod.add_argument('--disable-checks', action='store_true', default=argparse.SUPPRESS)

    sub.add_parser('coverage', parents=[common], help='Build and verify 100%% source coverage')
    sub.add_parser('clean', parents=[common], help='Remove generated files')

    p_pad = sub.add_parser('pad', parents=[common], help='Run padding/shiftability test on SECTION')
    p_pad.add_argument('section')
    p_pad.add_argument('n')
    p_pad.add_argument('--fix-checksums', action='store_true')
    p_pad.add_argument('--disable-checks', action='store_true')

    p_test = sub.add_parser('test', parents=[common, defining],
                            help='Run static checks and tool self-tests, then project.toml\'s test_hook')
    p_test.add_argument('--full', action='store_true', help='Also run slower end-to-end self-tests')

    args, extra = ap.parse_known_args()
    cmd = args.cmd or 'build'
    if extra and not (cmd == 'test' and PROJECT['test_hook']):
        ap.error(f'unrecognized arguments: {" ".join(extra)}')

    if cmd == 'clean':
        cmd_clean()
        return

    lang = args.lang
    defines = args.define + getattr(args, 'define_after', [])
    for define in defines:
        m = re.match(r'([A-Za-z_]\w*)=.', define)
        if not m:
            ap.error(f'--define {define!r}: expected NAME=VALUE')
        if m.group(1) == 'LANG':
            ap.error('--define LANG: use --lang')
    if defines and cmd not in ('build', 'mod', 'test'):
        ap.error(f'--define is for build, mod and test, not {cmd}')
    disable_checks = args.disable_checks
    if cmd == 'build' and not verify_build:
        cmd = 'mod'
    if disable_checks and cmd == 'build':
        ap.error(f'--disable-checks: build compares with {ROM} (project.toml: verify); use mod')

    if cmd == 'test':
        cmd_test(full=args.full, lang=lang, defines=defines, hook_args=extra)
        return

    if lang != 'jpn':
        if cmd not in ('build', 'mod'):
            sys.exit(f'{cmd} is for the jpn build only')
        build_lang(lang, disable_checks=disable_checks, defines=defines)
        return

    if cmd in ('build', 'coverage', 'pad'):
        if not os.path.isfile(os.path.join(ROOT, ROM)):
            sys.exit(f'Missing {ROM}')

    generate()
    run_tool('tools/check_paths.py')
    assemble(OUT, 'log.txt', defines=defines)

    if cmd == 'mod':
        cs_args = ['--update', OUT]
        if disable_checks:
            cs_args.append('--disable-checks')
        run_tool('tools/checksums.py', *cs_args)
        return

    verify()

    if cmd == 'coverage':
        cmd_coverage()
    elif cmd == 'pad':
        pad_args = [args.section, args.n]
        if args.fix_checksums:
            pad_args.append('--fix-checksums')
        if disable_checks:
            pad_args.append('--disable-checks')
        run_tool('tools/pad_test.py', *pad_args, '--', *ASFLAGS, *asmlib.include_flags())


if __name__ == '__main__':
    main()
