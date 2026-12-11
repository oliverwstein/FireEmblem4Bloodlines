#!/usr/bin/env python3
"""Rename labels everywhere in the source.

usage: tools/rename.py [--parts] [--dry-run] FILE

FILE has one rename per line, OLD NEW (# starts a comment line).

  Without --parts, OLD and NEW are whole labels, optionally followed by | and a comment
  to add below the routine's .databank ? line.
  With --parts, OLD and NEW are name parts, the words labels are made of (Azelle Azel,
  Dragonrider DragonRider), and every label with OLD as a word in it is renamed
  (rlASMCEpilogueAzelleSonLoverCall, aMapBattleDragonriderLayout0). A word is OLD not
  followed by a lowercase letter (Iuchar is not in IucharbaDied) and, when OLD starts
  with a lowercase letter or _, not preceded by a letter or digit. A label that has OLD
  with a possessive s (AzellesSon) is listed and not renamed: name it without the s.

Where it renames:
  code     engine/, include/, events/, data/, audio/, mod/, text/menutext/,
           locales/*/text/menutext/, build.asm, and gfx/'s .streams and .asm files:
           whole words, comments included.
  dialogue the Markdown (text/dialogue/*.md, locales/*/text/dialogue/*.md), only where it
           holds labels: script names (### `NAME`, - `NAME`:), {commands} and @ lines,
           and the short names of a renamed portrait (@left Midir, **Midir:**). Every
           script must compile to the same text as before, with its labels renamed;
           nothing is written otherwise.
  files    a tracked file under events/, gfx/, data/, text/, audio/ or locales/ whose name
           (up to its first dot) is renamed moves with git mv; generated (gitignored)
           files with the old name are deleted, so a case-only rename cannot leave them.

A NEW label already used in a file that uses OLD is refused (they would meet in one
scope); one used only in other files is reported, and the build's byte comparison is
the check. Names left in tools/, docs/ and gfx/'s .json files are listed to fix by hand.
Afterwards: python3 build.py and python3 build.py --lang eng (both should be byte for
byte the same), then tools/names.py and tools/gfx_inventory.py --write.
"""
import os, re, subprocess, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dialogue_md as dm

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IDENT = re.compile(r'[A-Za-z_][A-Za-z0-9_]*')
CODE = re.compile(r'^(engine|include|events|data|audio|mod)/.*\.(asm|h|csv)$|^build\.asm$'
                  r'|^(locales/[^/]+/)?text/menutext/.*\.asm$|^gfx/.*\.(streams|asm)$')
MD = re.compile(r'^(locales/[^/]+/)?text/dialogue/[^/]+\.md$')
MOVABLE = ('events/', 'gfx/', 'data/', 'text/', 'audio/', 'locales/')
LEFTOVERS = re.compile(r'^(tools/.*\.py|docs/.*\.(md|csv)|gfx/.*\.json)$')


def git(*args):
    return subprocess.run(['git', *args], cwd=ROOT, check=True, capture_output=True, text=True).stdout


def compiled(path, md):
    """A Markdown file's scripts -> {script: token list}."""
    return {rel: dm.tokens(dm.script_to_txt(lines))
            for rel, (_, lines) in dm.sections(md, dm.default_folder(path, md)).items()}


def md_label_spans(md):
    """The label-holding pieces of a Markdown file: (start, end) offsets."""
    spans, pos = [], 0
    for line in md.split('\n'):
        if dm.HEAD.match(line) or dm.ITEM.match(line):
            m = re.search(r'`[\w/]+`', line)
            spans.append((pos + m.start(), pos + m.end()))
        if line.startswith('@'):
            spans.append((pos, pos + len(line)))
        else:
            spans += [(pos + m.start(), pos + m.end()) for m in re.finditer(r'\{[^}]*\}', line)]
        pos += len(line) + 1
    return spans


def md_sub(md, sub):
    """Apply sub to the label-holding pieces of a Markdown file only."""
    out, last = [], 0
    for a, b in md_label_spans(md):
        out += [md[last:a], sub(md[a:b])]
        last = b
    return ''.join(out) + md[last:]


def rename_portraits(md, renames, old_labels, new_labels):
    """Short portrait names in @ lines and speaker tags, for the renamed portrait labels."""
    swaps, tags = {}, {}
    for old, new in renames.items():
        if old not in old_labels:
            continue
        dm.LABELS = old_labels
        a, ta = dm.short_portrait(old), dm.speaker(old)
        dm.LABELS = new_labels
        b, tb = dm.short_portrait(new), dm.speaker(new)
        swaps[a] = b
        # a tag names the label without Portrait/PortraitDialogue: rename it only when no
        # other label has the same tag
        if ta and not [l for l in old_labels if l != old and dm.speaker(l) == ta]:
            tags[ta] = tb
        elif ta:
            tags[ta] = None
    out = []
    for line in md.split('\n'):
        m = re.match(r'(@(?:left|right|swap \w+) )(\S+)$', line)
        if m and m.group(2) in swaps:
            line = m.group(1) + swaps[m.group(2)]
        m = re.match(r'\*\*(\w+):\*\*', line)
        if m and m.group(1) in tags:
            if tags[m.group(1)] is None:
                raise SystemExit(f'speaker tag {m.group(1)} names more than one portrait: rename it by hand')
            line = f'**{tags[m.group(1)]}:**' + line[m.end():]
        out.append(line)
    return '\n'.join(out)


def part_pattern(old):
    lead = '' if old[0].isupper() else r'(?<![A-Za-z0-9])'
    return re.compile(lead + re.escape(old) + r'(?![a-z])')


def read_spec(path, parts):
    renames, notes = {}, {}
    for line in open(path, encoding='utf-8'):
        if not line.strip() or line.lstrip().startswith('#'):
            continue
        spec, _, note = line.partition('|')
        old, new = spec.split()
        renames[old] = new
        if note.strip():
            if parts:
                raise SystemExit(f'{line.strip()}: a comment needs a whole label, not --parts')
            notes[new] = note.strip()
    return renames, notes


def main():
    args = sys.argv[1:]
    parts, dry = '--parts' in args, '--dry-run' in args
    args = [a for a in args if a not in ('--parts', '--dry-run')]
    if len(args) != 1:
        raise SystemExit(__doc__)
    spec, notes = read_spec(args[0], parts)
    os.chdir(ROOT)
    tracked = git('ls-files').split('\n')
    code = {f: open(f, encoding='utf-8').read() for f in tracked if CODE.match(f) and os.path.exists(f)}
    mds = {f: open(f, encoding='utf-8').read() for f in tracked if MD.match(f) and os.path.exists(f)}
    stems = {f: os.path.basename(f).split('.')[0] for f in tracked if f.startswith(MOVABLE)}

    # Every label the files hold, and where.
    where = {}
    for f, t in code.items():
        for i in set(IDENT.findall(t)):
            where.setdefault(i, set()).add(f)
    for f, t in mds.items():
        for a, b in md_label_spans(t):
            for i in IDENT.findall(t[a:b]):
                where.setdefault(i, set()).add(f)
    for f, s in stems.items():
        where.setdefault(s, set()).add(f)

    # The renames, label by label.
    if parts:
        pats = [(part_pattern(o), n) for o, n in spec.items()]
        def conv(i):
            for p, n in pats:
                i = p.sub(n, i)
            return i
        renames = {i: conv(i) for i in where if conv(i) != i}
        unused = [o for o, _ in spec.items() if not any(part_pattern(o).search(i) for i in renames)]
        if unused:
            raise SystemExit(f'not a word in any label: {", ".join(unused)}')
        possessive = sorted(i for i in where for o in spec if re.search(re.escape(o) + r's(?=[A-Z_]|$)', i))
        if possessive:
            print(f'not renamed, a possessive s after the name ({len(possessive)}): ' + ', '.join(possessive))
    else:
        renames = dict(spec)
        unused = [o for o in renames if o not in where]
        if unused:
            raise SystemExit(f'not used anywhere: {", ".join(unused)}')
    news = {}
    for old, new in renames.items():
        news.setdefault(new, []).append(old)
    clash = [f'{" and ".join(olds)} -> {new}' for new, olds in news.items() if len(olds) > 1]
    if clash:
        raise SystemExit('two labels would get one name: ' + '; '.join(clash))
    for old, new in sorted(renames.items()):
        if new in where and new not in renames:
            both = sorted(where[new] & where[old])
            if both:
                raise SystemExit(f'{new} is already used where {old} is ({", ".join(both[:3])}): '
                                 f'they would meet in one scope')
            print(f'note: {new} is already used ({", ".join(sorted(where[new])[:3])}); '
                  f'{old} becomes it in {", ".join(sorted(where[old])[:3])}')

    pat = re.compile(r'\b(' + '|'.join(map(re.escape, sorted(renames, key=len, reverse=True))) + r')\b')
    sub = lambda s: pat.sub(lambda m: renames[m.group(1)], s)
    out = {f: sub(t) for f, t in code.items()}
    old_labels = set(dm.LABELS)
    new_labels = {renames.get(l, l) for l in old_labels}
    for f, t in mds.items():
        dm.LABELS = old_labels
        # a renamed script is compared under its new name; only {commands} change
        want = {sub(k): [sub(x) if x.startswith('{') else x for x in v] for k, v in compiled(f, t).items()}
        new = rename_portraits(md_sub(t, sub), renames, old_labels, new_labels)
        dm.LABELS = new_labels
        got = compiled(f, new)
        bad = [k for k in want if got.get(k) != want[k]] + [k for k in got if k not in want]
        if bad:
            raise SystemExit(f'{f}: {", ".join(bad[:5])} would not compile to the same text with the '
                             f'labels renamed; nothing written')
        out[f] = new
    for f in out:
        for name, note in notes.items():
            m = re.search(r'^      ' + name + r' ;[^\n]*\n(?:(?!^      \w).*\n)*?        \.databank \?\n', out[f], re.M)
            if m and note not in out[f]:
                comment = ''.join(f'        ; {x.strip()}\n' for x in note.split('\\n'))
                out[f] = out[f][:m.end()] + '\n' + comment + out[f][m.end():]
    moves = {f: os.path.join(os.path.dirname(f), renames[s] + os.path.basename(f)[len(s):])
             for f, s in stems.items() if s in renames}
    changed = [f for f in out if out[f] != (code.get(f) if f in code else mds[f])]

    if dry:
        for old, new in sorted(renames.items()):
            print(old, new)
        print(f'{len(renames)} labels; {len(changed)} files would change, {len(moves)} would move')
        return
    for f in changed:
        open(f, 'w', encoding='utf-8').write(out[f])
    for f, to in sorted(moves.items()):
        git('mv', f, to)
    ignored = git('ls-files', '--others', '--ignored', '--exclude-standard', '--', *MOVABLE, '.build').split('\n')
    stale = [f for f in ignored if f and os.path.basename(f).split('.')[0] in renames]
    for f in stale:
        os.remove(f)
    print(f'renamed {len(renames)} labels in {len(changed)} files; moved {len(moves)} files; '
          f'deleted {len(stale)} generated files')
    left = {}
    for f in tracked:
        if LEFTOVERS.match(f) and os.path.exists(f):
            hits = sorted(set(pat.findall(open(f, encoding='utf-8', errors='replace').read())))
            if hits:
                left[f] = hits
    for f, hits in sorted(left.items()):
        print(f'still in {f}: {", ".join(hits[:8])}{" ..." if len(hits) > 8 else ""}')


if __name__ == '__main__':
    main()
