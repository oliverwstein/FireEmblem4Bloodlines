#!/usr/bin/env python3
"""Rename labels everywhere in the source.

usage: tools/rename.py FILE

FILE has one rename per line: OLD NEW, optionally followed by | and a comment to
add below the routine's .databank ? line (# starts a comment line in FILE).
Whole words are replaced in engine/, include/, events/, data/, audio/, the menu text
(text/menutext/, locales/*/text/menutext/), the dialogue Markdown (text/dialogue/*.md,
locales/*/text/dialogue/*.md) and build.asm. A renamed portrait label also renames its
short names in the Markdown (@left Midir, **Midir:**); the scripts are checked to
compile to the renamed code (a renamed script under its new name) before any file is
written. A NEW name that is already used anywhere is refused. Not covered: gfx/ (its
.streams manifests and the files named after labels), tools/ and docs/. Run ./build.sh
afterwards.
"""
import glob, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dialogue_md as dm


def md_texts():
    return sorted(glob.glob('text/dialogue/*.md') + glob.glob('locales/*/text/dialogue/*.md'))


def compiled(path, md):
    """A Markdown file's scripts -> {script: token list}."""
    return {rel: dm.tokens(dm.script_to_txt(lines))
            for rel, (_, lines) in dm.sections(md, dm.default_folder(path, md)).items()}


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


def main():
    if len(sys.argv) != 2:
        raise SystemExit(__doc__)
    renames, notes = {}, {}
    for line in open(sys.argv[1], encoding='utf-8'):
        if not line.strip() or line.lstrip().startswith('#'):
            continue
        spec, _, note = line.partition('|')
        old, new = spec.split()
        renames[old] = new
        if note.strip():
            notes[new] = note.strip()
    files = (glob.glob('engine/**/*.asm', recursive=True) + glob.glob('include/**/*.h', recursive=True)
             + glob.glob('events/**/*.asm', recursive=True) + glob.glob('data/**/*.asm', recursive=True)
             + glob.glob('data/**/*.csv', recursive=True) + glob.glob('audio/**/*.asm', recursive=True)
             + glob.glob('text/menutext/**/*.asm', recursive=True)
             + glob.glob('locales/*/text/menutext/**/*.asm', recursive=True)
             + md_texts() + ['build.asm'])
    text = {f: open(f, encoding='utf-8').read() for f in files}
    everything = '\n'.join(text.values())
    for old, new in renames.items():
        if re.search(r'\b' + re.escape(new) + r'\b', everything):
            raise SystemExit(f'{new} is already used')
        if not re.search(r'\b' + re.escape(old) + r'\b', everything):
            raise SystemExit(f'{old} is not used anywhere')
    pat = re.compile(r'\b(' + '|'.join(map(re.escape, renames)) + r')\b')
    old_labels = set(dm.LABELS)
    new_labels = {renames.get(l, l) for l in old_labels}
    out = {}
    for f, t in text.items():
        new = pat.sub(lambda m: renames[m.group(1)], t)
        if f.endswith('.md'):
            dm.LABELS = old_labels
            # a renamed script is compared under its new name
            want = {pat.sub(lambda m: renames[m.group(1)], k): [pat.sub(lambda m: renames[m.group(1)], x) for x in v]
                    for k, v in compiled(f, t).items()}
            new = rename_portraits(new, renames, old_labels, new_labels)
            dm.LABELS = new_labels
            got = compiled(f, new)
            bad = [k for k in want if got.get(k) != want[k]]
            if bad:
                raise SystemExit(f'{f}: {", ".join(bad[:5])} would not compile to the renamed code; nothing written')
        for name, note in notes.items():
            m = re.search(r'^      ' + name + r' ;[^\n]*\n(?:(?!^      \w).*\n)*?        \.databank \?\n', new, re.M)
            if m and note not in new:
                comment = ''.join(f'        ; {x.strip()}\n' for x in note.split('\\n'))
                new = new[:m.end()] + '\n' + comment + new[m.end():]
        out[f] = new
    for f, new in out.items():
        if new != text[f]:
            open(f, 'w', encoding='utf-8').write(new)
    print(f'renamed {len(renames)} labels')


if __name__ == '__main__':
    main()
