#!/usr/bin/env python3
"""Check the literal translations (<!-- lit: … --> in text/dialogue/*.md) while they are
being rewritten: that nothing but them changed, and that each keeps the format of
context/translation/literal-translation-guide.md.

usage: python3 tools/lit_check.py [--done] [--base REV] [FILE ...]
       python3 tools/lit_check.py --clear [FILE ...]

FILE is a path or a name (Chapter05); default, every file. Each is compared with the same
file at REV (default: where this branch left main).

Errors (exit status 1):
  outside     anything outside the lit comments differs from REV, or a lit comment was
              added, removed or moved
  boxes       the literal has more or fewer ‖ boxes than the Japanese above it
  break       a line after the first that does not start with "‖ ", or a ‖ inside a line
  chars       -- or a backtick, Japanese text, or an empty literal
  bracket     [ … ] that is neither one of the six tags nor an inserted name ([Unit1],
              [Lover], [Tine/Linda] …), or a bracket with no partner
Warnings:
  note        a { … } note of more than six words (idiom: and = notes are not counted)

A literal still to be written is <!-- lit: TODO -->. They are counted, and are errors with
--done. --clear writes TODO into every literal of the files (the old ones stay in git).

Where the Japanese does not settle the number of boxes (text that turns to the other side's
box or waits for a press without a ‖, or literals that stand one after another), the check
allows the range that fits.
"""
import argparse, glob, os, re, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LIT = re.compile(r'<!--[ \t]*lit:(.*?)-->', re.S)
COMMENT = re.compile(r'<!--.*?-->', re.S)
TODO = 'TODO'
TAGS = {'HON', 'POL', 'CAS', 'RUD', 'ARC', 'SAY'}
# Names the game puts in, as a literal writes them, and codes it may copy as they are
NAMES = {'Unit', 'Unit1', 'Unit2', 'Lover', 'sibling', 'name', 'name₁', 'name₂', 'Father',
         'Mother', 'Item', 'Class', 'the child / the children'}
CODE = re.compile(r'(child_name|child_sibling_name|unit[12]_name|item_name|class_name|number[12])\b')
NOT_NAMES = {'I', 'You', 'He', 'She', 'It', 'We', 'They', 'The', 'A', 'This', 'That', 'Yes', 'No'}
JAPANESE = re.compile(r'[ぁ-ヺー-ヿ㐀-鿿ｦ-ﾟ]')
MAX_NOTE = 6


def git(*args):
    return subprocess.run(['git', *args], cwd=ROOT, capture_output=True, text=True, check=True).stdout


def line_of(text, pos):
    return text.count('\n', 0, pos) + 1


# ---- the text boxes of the Japanese ---------------------------------------------------

NAME_CODE = re.compile(r'\{(?:unit\d_name|child_name|child_sibling_name|item_name|class_name|number\d)[^}]*\}')
SWITCH = r'\{left\}|\{right\}|\{wait_press\}|\{scroll_all\}|\{nl\}|\\'


def count_boxes(text, seps, names):
    """The pieces of text between seps that show something; names: count a piece that is
    only an inserted name, or only a call that may play one."""
    n = 0
    for piece in re.split(seps, text):
        if names:
            piece = re.sub(r'\{asmc [^}]*\}', 'X', NAME_CODE.sub('X', piece))
        n += bool(re.sub(r'\{[^}]*\}|\s|⅛|½', '', piece))
    return n


def box_range(span):
    """(fewest, most) text boxes in the script text a literal covers."""
    t = COMMENT.sub('', span)
    t = re.sub(r'^@.*$', '\x00', t, flags=re.M)               # a portrait change: a new box, or not
    t = re.sub(r'^- `[^`]*`:', '', t, flags=re.M)
    t = re.sub(r'^\*\*[^*:\n]+:\*\*', '\x00', t, flags=re.M)  # so is a speaker label
    low = count_boxes(t.replace('\x00', ''), '‖+', False)
    return low, max(low, count_boxes(t, '‖+|\x00|' + SWITCH, True))


def script_start(text, start, end):
    """Where the script text in text[start:end] begins: after its last heading, or at its
    last list item (a one-line script)."""
    at = start
    for m in re.finditer(r'^(?:#.*\n?|(?=- `[^`]*`:))', text[start:end], re.M):
        at = start + m.end()
    return at


def check_boxes(text, lits):
    """Yield (match, problem) for literals whose ‖ count does not fit the Japanese. Literals
    with no Japanese between them are taken together, with the text before them; one before
    its script's first text is taken with the next."""
    group, low, high, prev = [], 0, 0, 0
    for m in lits:
        begin = script_start(text, prev, m.start())
        lo, hi = box_range(text[begin:m.start()])
        new_script = re.search(r'^(?:#|- `)', text[prev:m.start()], re.M)
        if group and low + high and (hi or new_script):   # new text: the group before it is complete
            yield from judge(group, low, high)
            group, low, high = [], 0, 0
        low, high = low + lo, high + hi
        group.append(m)
        prev = m.end()
    if group:
        yield from judge(group, low, high)


def judge(group, low, high):
    bodies = [m.group(1).strip() for m in group]
    if TODO in bodies or not all(bodies):
        return
    n = sum(1 + len(re.findall('‖+', b)) for b in bodies)
    low, high = max(low, len(group)), max(high, len(group))
    if not low <= n <= high:
        want = str(low) if low == high else f'{low} to {high}'
        yield group[0], f'{n} box(es) in the literal{"s" * (len(group) > 1)}, {want} in the Japanese'


# ---- one literal's format --------------------------------------------------------------

def check_format(b, known):
    """Yield (kind, problem) for one literal's text; known: names its file's Japanese uses."""
    if not b:
        yield 'chars', f'empty (a literal still to be written is {TODO})'
        return
    if '--' in b:
        yield 'chars', '-- in the literal: use —'
    if '`' in b:
        yield 'chars', 'a backtick in the literal'
    m = JAPANESE.search(b)
    if m:
        yield 'chars', f'Japanese text ({m.group(0)}) in the literal'
    if re.search(r'\bTODO\b', b):
        yield 'chars', 'TODO left beside the text'
    for k, l in enumerate(b.split('\n')):
        if k and not re.match(r'‖ \S', l):
            yield 'break', f'line {k + 1} does not start with "‖ ": {l[:40]!r}'
        if '‖' in (l[1:] if k else l):
            yield 'break', f'‖ inside line {k + 1}: start a new line with it'
    flat = re.sub(r'\[[^\[\]]*\]|\{[^{}]*\}', '', b)
    if re.search(r'[\[\]{}]', flat):
        yield 'bracket', 'a bracket with no partner, or one inside another'
    for t in re.findall(r'\[([^\[\]]*)\]', b):
        if t in TAGS or t in NAMES:
            continue
        parts = [p.strip() for p in t.split('/')]
        if all(re.fullmatch(r"[A-Z][a-z]+", p) and p in known and p not in NOT_NAMES for p in parts):
            continue
        yield 'bracket', f'[{t}] is neither a tag ({" ".join(sorted(TAGS))}) nor an inserted name'
    for t in re.findall(r'\{([^{}]*)\}', b):
        if CODE.match(t):
            continue
        words = [w for part in t.split(';') if not re.match(r'\s*(=|idiom\b)', part) for w in part.split()]
        if len(words) > MAX_NOTE:
            yield 'note', f'a note of {len(words)} words: {{{t}}}'


# ---- files ------------------------------------------------------------------------------

def blank(text):
    """The text with every literal emptied to one line: what must not change."""
    return LIT.sub('<!-- lit: -->', text)


def check_outside(old, new):
    """The first place the two differ outside the literals, as (line of new, problem), or None."""
    a, b = blank(old), blank(new)
    if a == b:
        return None
    al, bl = a.split('\n'), b.split('\n')
    k = next((i for i, (x, y) in enumerate(zip(al, bl)) if x != y), min(len(al), len(bl)))
    # line k of the blanked text -> its line in the file (a literal may take several)
    line, at = k + 1, len('\n'.join(bl[:k]))
    shift = 0
    for m in LIT.finditer(new):
        if len(blank(new[:m.start()])) >= at:
            break
        shift += m.group(0).count('\n')
    was = al[k] if k < len(al) else '(end of file)'
    now = bl[k] if k < len(bl) else '(end of file)'
    return line + shift, f'was {was[:70]!r}, now {now[:70]!r}'


def resolve(args):
    folder = os.path.join(ROOT, 'text', 'dialogue')
    if not args:
        return sorted(p for p in glob.glob(os.path.join(folder, '*.md')) if LIT.search(read(p)))
    out = []
    for a in args:
        p = a if os.path.exists(a) else os.path.join(folder, a if a.endswith('.md') else a + '.md')
        if not os.path.exists(p):
            sys.exit(f'no such file: {a}')
        out.append(os.path.abspath(p))
    return out


def read(path):
    with open(path, encoding='utf-8', newline='') as f:
        return f.read()


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('files', nargs='*')
    ap.add_argument('--base', help='the revision to compare with (default: where the branch left main)')
    ap.add_argument('--done', action='store_true', help='a literal still TODO is an error')
    ap.add_argument('--clear', action='store_true', help='write TODO into every literal')
    a = ap.parse_args()
    paths = resolve(a.files)
    if a.clear:
        for p in paths:
            new, n = LIT.subn(f'<!-- lit: {TODO} -->', read(p))
            with open(p, 'w', encoding='utf-8', newline='') as f:
                f.write(new)
            print(f'{os.path.basename(p)}: {n} cleared')
        return 0
    base = a.base or git('merge-base', 'main', 'HEAD').strip()
    errors = warnings = todo = total = 0
    for p in paths:
        rel, text = os.path.relpath(p, ROOT), read(p)
        lits = list(LIT.finditer(text))
        found = []
        diff = check_outside(git('show', f'{base}:{rel}'), text)
        if diff:
            found.append((diff[0], 'outside', diff[1]))
        known = set(re.findall(r'[A-Z][a-z]+', LIT.sub('', text)))
        left = 0
        for m in lits:
            b = m.group(1).strip()
            if b == TODO:
                left += 1
                if a.done:
                    found.append((line_of(text, m.start()), 'todo', 'not written yet'))
                continue
            found += [(line_of(text, m.start()), k, msg) for k, msg in check_format(b, known)]
        found += [(line_of(text, m.start()), 'boxes', msg) for m, msg in check_boxes(text, lits)]
        for line, kind, msg in sorted(found):
            print(f'{rel}:{line}: {"warning: " if kind == "note" else ""}{kind}: {msg}')
        warnings += sum(k == 'note' for _, k, _ in found)
        errors += sum(k != 'note' for _, k, _ in found)
        todo, total = todo + left, total + len(lits)
        if left and len(lits) > left or len(paths) <= 3:
            print(f'{rel}: {len(lits) - left} of {len(lits)} written')
    print(f'{total - todo} of {total} literals written, {todo} to do; {errors} error(s), {warnings} warning(s)')
    return 1 if errors else 0


if __name__ == '__main__':
    sys.exit(main())
