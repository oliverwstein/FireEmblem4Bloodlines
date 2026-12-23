#!/usr/bin/env python3
r"""Lint dialogue scripts for formatting errors: what would fail to build, or show wrong in game.

usage: dialogue_lint.py [--lang LANG] [--only CHECK,...] [--errors] [--summary] [PATH ...]
       dialogue_lint.py --lang LANG --baseline       (build.py test)
       dialogue_lint.py --lang LANG --write-baseline

Each script is checked on its own (no comparison with another language), so the checks
apply as much to an edited script as to a new one. PATHs are the dialogue Markdown
(tools/dialogue_md.py), single .txt scripts (as .build/dialogue/LANG/ has them), or a
dialogue folder (its *.md); the default
is the language's scripts (text/dialogue for jpn, locales/LANG/text/dialogue otherwise:
the scripts a language does not translate are checked as jpn). Problems print as
FILE:LINE: LEVEL CHECK: message; the exit status is 1 on an error.

--baseline fails only on errors beyond the known ones: dialogue_lint.baseline beside this
tool counts, per language, script and check, the errors the scripts had when it was
written (the English patch's scroll errors). A script with more errors of a check than
it lists fails, so a new script or an edit is held to every rule; --write-baseline
rewrites the language's lines once errors are fixed.

Every rule holds for the whole Japanese script, except where noted: vanilla is the
evidence that it is a rule. Its exceptions are listed in dialogue_lint.ignore.

Errors (the build fails, or the text is broken in game):
  syntax       the Markdown does not parse: a speaker on no side, text outside a script,
               a script defined twice
  code         a {code} include/Dialogue.h does not define
  args         a code with the wrong number of arguments for its .segment in
               include/Dialogue.h ({child_sibling_name} may omit its CharacterID, as
               vanilla does)
  glyph        a character the language's DialogueFont.txt does not have
  width        a line that does not fit its box, which takes a line narrower than the box,
               not one as wide: 224 px on the map in jpn (28 tiles) or 232 px in localized
               builds (29 tiles); in conversations (DIALOGUE_WITH_BG) and on the world map
               240 in jpn, and 233 and 229 in localized builds (232 and 228 px at most: a wider
               line runs into the box's frame); in a translation,
               160 for battle and death quotes, which also play in the battle scene's
               message window, 20 tiles from column 10 (rsBattleSceneSetUpMessageDialogue;
               vanilla's are wider and are not held to it). A line exactly as wide as
               its box sends the next line into the wrong tiles: see tools/dialogue_width.py.
               Widths count the engine's page 0 kerning.
  closed-box   text or a portrait on a side whose box this script closed and has not
               opened again
  eof          the script does not end in DIALOGUE_EOF or DIALOGUE_STACK_EOF
  scroll       a newline past the last row of its box (3 rows; 2 on the world map, counted
               per side from its last scroll; DIALOGUE_SCROLL_ALL and _CLEAR clear both):
               the box scrolls up a line by itself, so its top line leaves before the
               player can press A. Seen in tools/mesen_dialogue.py (Chapter04/LowerBridge,
               Chapter05/AyraChulainnTalk). Most often a third line ending in a newline
               before ‖: end it with \ instead. The credits and the epilogue world maps
               scroll on purpose and are skipped.

Warnings (works, but probably not what was meant):
  unread       text scrolled or cleared away with no wait or pause since it was drawn
               (vanilla: twice)
  reopen       a box opened again while open (vanilla: twice)
  portrait     a portrait that is not a PortraitDataIDs.csv label (vanilla loads one by
               the character ID Larcei)
  raw-portrait a portrait by number ($0011) where a label exists: no speaker tags in Markdown
  style        (not jpn) doubled spaces, straight quotes, "..." for "…"

Known exceptions go in dialogue_lint.ignore beside this tool, one per line:
SCRIPT-GLOB CHECK  # reason (required); SCRIPT-GLOB is a script path as fnmatch reads it.
"""
import argparse
import collections
import csv
import fnmatch
import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dialogue_md as dm
import dialogue_width

ROOT = dm.ROOT
ROWS, WM_ROWS = 3, 2
MAP_WIDTH, MAP_WIDTH_LOC, BOX_WIDTH, QUOTE_WIDTH = 224, 232, 240, 160
WM_WIDTH_LOC, BOX_WIDTH_LOC = 229, 233   # a line must be narrower than its limit: 228 and 232 px at most
OPTIONAL_ARGS = {'CHILD_SIBLING_NAME'}
GLYPH = re.compile(r'\[[^\]]*\]|.')
LINE_ENDS = {'NL', 'SCROLL', 'SCROLL_ALL', 'CLEAR', 'OPEN_BOX', 'CLOSE_BOX', 'EOF', 'STACK_EOF', 'STACK_NL',
             'SET_TEXT', 'SET_TEXT_POSITION', 'CLEAR_WMM', 'LEFT', 'RIGHT', 'SIDE'}


# ---------------------------------------------------------------- reference data

def code_args():
    """{code name: number of arguments} from the .segment definitions."""
    out = {}
    for f in ('include/Dialogue.h', 'text/dialogue/Dialogue.h'):
        p = os.path.join(ROOT, f)
        if os.path.exists(p):
            for name, params in re.findall(r'^\s*DIALOGUE_([A-Z0-9_]+)\s+\.segment ?(.*)$', open(p).read(), re.M):
                out[name] = len([x for x in params.split(',') if x.strip()])
    return out


def count_args(a):
    if not a:
        return 0
    depth, n = 0, 1
    for ch in a:
        depth += ch == '['
        depth -= ch == ']'
        n += ch == ',' and depth == 0
    return n


def portrait_ids():
    rows = [r[0] for r in csv.reader(open(os.path.join(ROOT, 'data/character/PortraitDataIDs.csv')))][1:]
    return {i + 1: label for i, label in enumerate(rows)}


def font(lang):
    base = ROOT if lang == 'jpn' else os.path.join(ROOT, 'locales', lang)
    glyphs = {}
    with open(os.path.join(base, 'text/dialogue/DialogueFont.txt'), encoding='utf-8') as f:
        for line_no, line in enumerate(f):
            for col, text in enumerate(line.rstrip('\n').split('\t')):
                glyphs.setdefault(text, line_no * 8 + col)
    wpath = os.path.join(base, 'data/dialogue/DialogueFontWidth.asm')
    if not os.path.exists(wpath):
        wpath = os.path.join(ROOT, 'data/dialogue/DialogueFontWidth.asm')
    widths = [int(m, 16) for m in re.findall(r'^\s*\.byte\s+\$([0-9A-Fa-f]+)', open(wpath).read(), re.M)]
    return glyphs, widths, dialogue_width.load_kerning(base)


def conversations():
    """Labels of the scripts played as conversations over a background."""
    labels = set()
    for f in glob.glob(os.path.join(ROOT, 'events', '**', '*.asm'), recursive=True):
        labels |= set(re.findall(r'DIALOGUE_WITH_BG\s+(dialogue\w+)', open(f, encoding='utf-8', errors='replace').read()))
    return labels


def labels_by_path():
    """{script path: label} from build.asm's includes."""
    src = open(os.path.join(ROOT, 'build.asm'), encoding='utf-8').read()
    return {rel: label for label, rel in
            re.findall(r'^\s*(dialogue\w+)\s+\.include\s+"text/dialogue/compiled/(.+?)\.dialogue\.txt"', src, re.M)}


# ---------------------------------------------------------------- sources

def scripts_in(path, lang):
    """Yield (file, script path, [(token, line)], parse error or None)."""
    base = 'text/dialogue' if lang == 'jpn' else f'locales/{lang}/text/dialogue'
    if path.endswith('.md'):
        md = open(path, encoding='utf-8').read()
        try:
            secs = dm.sections(md, dm.default_folder(path, md))
        except ValueError as e:
            m = re.match(r'line (\d+): (.*)', str(e))
            yield path, None, [], (int(m.group(1)), m.group(2)) if m else (1, str(e))
            return
        for rel, (first, lines) in secs.items():
            origin = []
            try:
                dm.script_to_txt(lines, origin, first)
                yield path, rel, origin, None
            except ValueError as e:
                bad = next((n for n, l in enumerate(lines, first) if l and '**' in l and str(e).split("'")[1] in l), first)
                yield path, rel, origin, (bad, str(e))
    else:
        text = open(path, encoding='utf-8').read()
        under = os.path.relpath(os.path.abspath(path), dm.OUT)
        if not under.startswith('..'):
            rel = under.split(os.sep, 1)[1][:-4]          # .build/dialogue/LANG/<script>.txt
        else:
            rel = os.path.relpath(path, os.path.join(ROOT, base))[:-4]
        rel = rel.replace(os.sep, '/')
        toks, line = [], 1
        for t in dm.TOKEN.findall(text):
            for k, piece in enumerate([t] if t.startswith('{') else t.split('\n')):
                line += k > 0
                if piece:
                    toks.append((piece, line))
            if t.startswith('{'):
                line += t.count('\n')
        yield path, rel, toks, None


def expand(paths, lang):
    base = os.path.join(ROOT, 'text/dialogue' if lang == 'jpn' else f'locales/{lang}/text/dialogue')
    out = []
    for p in paths or [base]:
        if os.path.isdir(p):
            out += dm.md_files(p)
        else:
            out.append(p)
    return out


# ---------------------------------------------------------------- checks

class Linter:
    def __init__(self, lang, only):
        self.lang, self.only = lang, only
        self.args = code_args()
        self.ids = portrait_ids()
        self.labels = set(self.ids.values())
        self.glyphs, self.widths, self.kern = font(lang)
        self.convs, self.label_of = conversations(), labels_by_path()
        self.found, self.rel, self.ignore = [], None, []
        ign = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'dialogue_lint.ignore')
        if os.path.exists(ign):
            for n, line in enumerate(open(ign, encoding='utf-8'), 1):
                body, _, reason = line.partition('#')
                if body.strip():
                    if not reason.strip():
                        sys.exit(f'{ign}:{n}: give a reason after #')
                    self.ignore.append(tuple(body.split()))

    def report(self, f, line, level, check, msg):
        if self.only and check not in self.only:
            return
        if any(c == check and fnmatch.fnmatch(self.rel or '', g) for g, c in self.ignore):
            return
        self.found.append((os.path.relpath(f), line, level, check, msg, self.rel))

    def lint(self, f, rel, toks, err):
        self.rel = rel
        if err:
            self.report(f, err[0], 'error', 'syntax', err[1])
            if not toks:
                return
        names = [dm.code(t)[0] for t, _ in toks]
        # by name too: some world-map scripts have no WM code (Chapter01/WorldMap6)
        wm = any(n and n.startswith('WM') for n in names) or bool(
            rel and (os.path.basename(rel).startswith('WorldMap') or rel.startswith('EpilogueWorldMap/')))
        scrolling = rel and (rel.startswith('EpilogueWorldMap/') or '/Credits' in rel or '/Memorial' in rel)
        if wm and self.lang != 'jpn':
            limit = WM_WIDTH_LOC
        elif wm or self.label_of.get(rel) in self.convs:
            limit = BOX_WIDTH if self.lang == 'jpn' else BOX_WIDTH_LOC
        elif self.lang != 'jpn' and rel and ('BattleQuote' in os.path.basename(rel) or rel.startswith('DeathQuote/')):
            limit = QUOTE_WIDTH
        else:
            limit = MAP_WIDTH if self.lang == 'jpn' else MAP_WIDTH_LOC
        rows_max = WM_ROWS if wm else ROWS

        if toks and names[-1] not in ('EOF', 'STACK_EOF') and not err:
            self.report(f, toks[-1][1], 'error', 'eof', 'the script does not end in DIALOGUE_EOF')

        side, row, box = 'X', {}, {}   # box: side -> True/False once this script opened/closed it
        width, shown, start, unread, raw = 0, '', None, None, []
        prev = None    # the glyph before, for kerning, while only DIALOGUE_FONT_0 has come since
        for (t, line), name in zip(toks, names):
            arg = dm.code(t)[1]
            if t.startswith('{') and name != 'FONT_0':
                prev = None
            if t.startswith('{'):
                if name is None and not t.startswith('{.'):
                    self.report(f, line, 'error', 'code', f'{t}: not a dialogue code')
                elif name and name not in self.args:
                    self.report(f, line, 'error', 'code', f'{dm.short(t)}: include/Dialogue.h has no DIALOGUE_{name}')
                elif name:
                    want, got = self.args[name], count_args(arg)
                    if got != want and not (got == 0 and name in OPTIONAL_ARGS):
                        self.report(f, line, 'error', 'args', f'{dm.short(t)}: takes {want} argument(s), has {got}')
                if name == 'LOAD_PORTRAIT' and arg:
                    if arg.startswith('$'):
                        raw.append((line, f'{arg}={self.ids.get(int(arg[1:], 16), "?")}'))
                    elif arg not in self.labels:
                        self.report(f, line, 'warning', 'portrait', f'{arg} is not a PortraitDataIDs.csv label')
            # width: a line ends where tools/dialogue_width.py ends it
            if name in LINE_ENDS and shown:
                if width >= limit:
                    self.report(f, start, 'error', 'width', f'{width} px, box {limit}: {shown!r}')
                width, shown = 0, ''
            # boxes, rows, unread text
            if name in ('LEFT', 'RIGHT'):
                side = name
            elif name == 'SIDE':
                side = arg
            elif name == 'OPEN_BOX':
                if box.get(side) is True:
                    self.report(f, line, 'warning', 'reopen', f'the {side.lower()} box is already open')
                box[side] = True
                row[side] = 0
            elif name == 'CLOSE_BOX':
                box[side] = False
                row[side] = 0
            elif name in ('WAIT_PRESS', 'PAUSE'):
                unread = None
            elif name in ('SCROLL', 'SCROLL_ALL', 'CLEAR'):
                if unread:
                    self.report(f, line, 'warning', 'unread',
                                f'{dm.short(t)} with no wait or pause since {unread[1]!r} (line {unread[0]})')
                    unread = None
                if name == 'SCROLL':
                    row[side] = 0
                else:
                    row = {}
            elif name == 'NL':
                row[side] = row.get(side, 0) + 1
                if row[side] == rows_max and not scrolling:
                    self.report(f, line, 'error', 'scroll',
                                f'newline past row {rows_max} of the box: it scrolls before the player can read its top line')
            if name == 'LOAD_PORTRAIT' and box.get(side) is False:
                self.report(f, line, 'error', 'closed-box', f'portrait on the {side.lower()} side after its box closed')
            if dm.is_text(t):
                if box.get(side) is False:
                    self.report(f, line, 'error', 'closed-box', f'text on the {side.lower()} side after its box closed')
                    box[side] = None
                unread = unread or (line, t[:30])
                if t.startswith('{'):
                    shown += t
                    continue
                if not shown:
                    start = line
                for g in GLYPH.findall(t):
                    idx = self.glyphs.get(g)
                    if idx is None:
                        self.report(f, line, 'error', 'glyph', f'{g!r} is not in the font')
                    elif idx < len(self.widths):
                        if prev is not None and self.kern(prev, idx):
                            width -= 1
                        width += self.widths[idx]
                    prev = idx
                shown += t
                if self.lang != 'jpn':
                    self.style(f, line, t)
        if shown and width >= limit:
            self.report(f, start, 'error', 'width', f'{width} px, box {limit}: {shown!r}')
        if raw:
            self.report(f, raw[0][0], 'warning', 'raw-portrait',
                        'portraits by number: ' + ', '.join(sorted({r for _, r in raw})))

    def style(self, f, line, t):
        for pat, msg in ((r'  ', 'doubled space'), (r"'", "straight apostrophe (’)"),
                         (r'"', 'straight quote (“ ”)'), (r'\.\.\.', '"..." (…)')):
            if re.search(pat, t):
                self.report(f, line, 'warning', 'style', f'{msg}: {t.strip()[:40]!r}')


BASELINE = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'dialogue_lint.baseline')


def baseline(lint, lang, write, partial=False):
    """Compare (or write) the errors per script and check with dialogue_lint.baseline."""
    now = collections.Counter((rel, chk) for _, _, lvl, chk, _, rel in lint.found if lvl == 'error')
    keep, known = [], collections.Counter()
    if os.path.exists(BASELINE):
        for line in open(BASELINE, encoding='utf-8'):
            parts = line.split()
            if len(parts) == 4 and not line.startswith('#'):
                if parts[0] == lang:
                    known[(parts[1], parts[2])] = int(parts[3])
                else:
                    keep.append(line.rstrip('\n'))
    if write and partial:
        sys.exit('--write-baseline checks every script: give no PATH')
    if write:
        rows = keep + [f'{lang} {rel} {chk} {n}' for (rel, chk), n in sorted(now.items())]
        with open(BASELINE, 'w', encoding='utf-8') as f:
            f.write('# Known dialogue_lint.py errors: LANG SCRIPT CHECK COUNT. Written by\n'
                    '# dialogue_lint.py --write-baseline; a script with more fails build.py test.\n')
            f.write('\n'.join(sorted(rows)) + '\n')
        print(f'dialogue_lint.baseline: {sum(now.values())} known {lang} error(s) in {len(now)} script/check pair(s)')
        return 0
    new = {k for k, n in now.items() if n > known.get(k, 0)}
    for f, line, lvl, chk, msg, rel in lint.found:
        if lvl == 'error' and (rel, chk) in new:
            print(f'{f}:{line}: {lvl} {chk}: {msg}')
    fixed = 0 if partial else sum(n - now.get(k, 0) for k, n in known.items() if now.get(k, 0) < n)
    print(f'dialogue_lint ({lang}): {sum(now.values())} error(s), {sum(now[k] - known.get(k, 0) for k in new)} '
          f'beyond the baseline' + (f'; {fixed} fixed since it was written (--write-baseline)' if fixed else ''))
    return 1 if new else 0


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('paths', nargs='*')
    ap.add_argument('--lang', default='jpn')
    ap.add_argument('--only', help='comma-separated checks')
    ap.add_argument('--errors', action='store_true', help='errors only')
    ap.add_argument('--summary', action='store_true', help='counts per check only')
    ap.add_argument('--baseline', action='store_true', help='fail only on errors beyond dialogue_lint.baseline')
    ap.add_argument('--write-baseline', action='store_true', help="rewrite the language's dialogue_lint.baseline lines")
    args = ap.parse_args()
    lint = Linter(args.lang, set(args.only.split(',')) if args.only else None)
    for p in expand(args.paths, args.lang):
        for f, rel, toks, err in scripts_in(p, args.lang):
            lint.lint(f, rel, toks, err)
    if args.baseline or args.write_baseline:
        sys.exit(baseline(lint, args.lang, args.write_baseline, partial=bool(args.paths)))
    found = [x for x in lint.found if not (args.errors and x[2] == 'warning')]
    if args.summary:
        for (lvl, chk), n in sorted(collections.Counter((x[2], x[3]) for x in found).items()):
            print(f'{lvl:8} {chk:13} {n}')
    else:
        for f, line, lvl, chk, msg, _ in found:
            print(f'{f}:{line}: {lvl} {chk}: {msg}')
    sys.exit(1 if any(x[2] == 'error' for x in lint.found) else 0)


if __name__ == '__main__':
    main()
