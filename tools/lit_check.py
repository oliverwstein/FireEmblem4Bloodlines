#!/usr/bin/env python3
"""Check the literal translations (<!-- lit: … --> in text/dialogue/*.md) while they are
being rewritten: that nothing but them changed, and that each keeps the format of
context/translation/literal-translation-guide.md.

usage: python3 tools/lit_check.py [--done] [--base REV] [FILE ...]
       python3 tools/lit_check.py --clear [FILE ...]

FILE is a path or a name (Chapter05); default, every file. Each is compared with the same
file at REV (default: where this branch left main).

Errors (exit status 1):
  outside     anything outside the lit comments differs from REV; a lit comment was removed
              or moved; or one was added where the text already has its literal
  missing     a speaker's lines with no literal before someone else speaks or the script
              ends: add <!-- lit: … --> on a line of its own under them
  boxes       the literal has more or fewer ‖ boxes than the Japanese above it
  break       a line after the first that does not start with "‖ ", or a ‖ inside a line
  chars       -- or a backtick, Japanese text, or an empty literal
  bracket     [ … ] that is neither one of the seven tags, a sound's tone ([wry]: SOUNDS) nor
              an inserted name, a name written as { … }, or a bracket with no partner
  name        an inserted name the Japanese has and the literal lacks, or the reverse:
              {unit1_name} is [Unit1], {child_name Tine} is [Tine/Linda] (NAMES, CHILDREN)
Warnings:
  note        a { … } note of more than six words (idiom: and = notes are not counted)
  sound       a laugh, groan or the like in the Japanese whose tone is not in the literal, or
              the reverse (ふふっ is [amused])

A literal still to be written is <!-- lit: TODO -->, or <!-- lit: TODO: old text --> where
there is an older one to revise. They are counted, and are errors with --done. --clear writes TODO into every literal of the files (the old ones stay in git).

Where the Japanese does not settle the number of boxes (text that turns to the other side's
box or waits for a press without a ‖, or literals that stand one after another), the check
allows the range that fits.
"""
import argparse, glob, os, re, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LIT = re.compile(r'<!--[ \t]*lit:(.*?)-->', re.S)
COMMENT = re.compile(r'<!--.*?-->', re.S)
TODO = 'TODO'
OPEN = re.compile(r'TODO(?::|$)')         # a literal not written yet, with or without its old text
TAGS = {'HON', 'POL', 'PLN', 'CAS', 'RUD', 'ARC', 'SAY'}
# The codes that put a name into the line, and how a literal writes each
NAMES = {'unit1_name': 'Unit1', 'unit2_name': 'Unit2', 'child_sibling_name': 'sibling',
         'item_name': 'Item', 'class_name': 'Class', 'number1': 'number1', 'number2': 'number2',
         'asmc rlASMCLoverHomeCastleUnit1Name': 'Lover', 'asmc rlASMCLoverHomeCastleUnit2Name': 'Lover',
         'asmc rlASMCChapterFinalEddaSeizedClaudeChildrenStart': "Claude's children"}
# {child_name X}: the child, or the substitute who comes if the child was never born
CHILDREN = dict(x.split('/') for x in (
    'Scathach/Dalvin Larcei/Creidne Lester/Deimne Lana/Muirne Diarmuid/Tristan Nanna/Jeanne '
    'Arthur/Amid Tine/Linda Ced/Hawk Fee/Hermina Febal/Asaello Patty/Daisy Lene/Laylea '
    'Coirpre/Charlot').split())
ALL_NAMES = set(NAMES.values()) | {f'{a}/{b}' for a, b in CHILDREN.items()}
# The sounds a literal gives as a tone in brackets; each stands alone, before a pause or a stop
SOUNDS = [(tone, re.compile('(?<![ぁ-んァ-ヴー一-龥])(?:' + p + r')[ー～]?(?=[･､！？\s‖｡♥]|$)')) for tone, p in (
    ('wry', '[ふフ][っッ]'), ('amused', '[ふフ]{2}[っッ]?'),
    ('smug', '[ふフ]{3,}[っッ]?|(?:[ふフ][っッ]){2,}[ふフ]'), ('sinister', '[くク]{2,}[っッ]?'),
    ('gloating', '[ほホ]{2,}[っッ]?|(?:ふぉ)+|(?:[ほホ][っッ]){2,}[ほホ][ーっ]?'), ('cheeky', '[へヘ]{2,}[っッ]?'),
    ('leering', '[げゲ][へヘ]+[っッ]?'), ('gritted', '[くク][っッぅ]'),
    ('groan', '[うウ]+[っッぅ]+|[うウ]{2,}|[ぐグ]+[っッ]?[ふフ]?[っッ]?'), ('annoyed', '[ちチ](?:[っッ]|ぇ[っッ]?|(?=､ここ))'),
    ('scornful', 'ふん|フン'), ('dismayed', '[げゲ][っッ]'), ('sigh', '[はハ][ぁァ]|ふぅ|ふう'),
    ('torn', 'うむむ|ううむ'))]
TONES = {tone for tone, _ in SOUNDS} | {'embarrassed'}       # that, for a groan of someone caught out
JAPANESE = re.compile(r'[ぁ-ヺー-ヿ㐀-鿿ｦ-ﾟ]')
MAX_NOTE = 6
WARNINGS = ('note', 'sound')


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
    if any(map(OPEN.match, bodies)) or not all(bodies):
        return
    n = sum(1 + len(re.findall('‖+', b)) for b in bodies)
    low, high = max(low, len(group)), max(high, len(group))
    if not low <= n <= high:
        want = str(low) if low == high else f'{low} to {high}'
        yield group[0], f'{n} box(es) in the literal{"s" * (len(group) > 1)}, {want} in the Japanese'


def names_in(span):
    """The names the game puts into a script text, as its literal writes them."""
    out = set()
    for c in re.findall(r'\{([^}]*)\}', COMMENT.sub('', span)):
        m = re.fullmatch(r'child_name (?:Portrait)?(\w+)', c)
        if m:
            out.add(f'{m.group(1)}/{CHILDREN[m.group(1)]}')
        elif c in NAMES:
            out.add(NAMES[c])
    return out


def check_names(text, lits):
    """Yield (match, problem) for literals whose inserted names are not the Japanese's."""
    prev = 0
    for m in lits:
        want = names_in(text[script_start(text, prev, m.start()):m.start()])
        prev, b = m.end(), m.group(1).strip()
        if not b or OPEN.match(b):
            continue
        have = set(re.findall(r'\[([^\[\]]*)\]', b)) & ALL_NAMES
        for t in sorted(want - have):
            yield m, f'[{t}] is in the Japanese and not in the literal'
        for t in sorted(have - want):
            yield m, f'[{t}] is in the literal and not in the Japanese'


def check_sounds(text, lits):
    """Yield (match, problem) for literals whose tones are not the sounds of the Japanese."""
    prev = 0
    for m in lits:
        span = COMMENT.sub('', text[script_start(text, prev, m.start()):m.start()])
        prev, b = m.end(), m.group(1).strip()
        if not b or OPEN.match(b):
            continue
        jp = re.sub(r'\{[^}]*\}|[⅛½]', '', re.sub(r'^\*\*[^*:\n]+:\*\*|^- `[^`]*`:|^@.*$', '', span, flags=re.M))
        have = ['groan' if t == 'embarrassed' else t for t in re.findall(r'\[([a-z]+)\]', b) if t in TONES]
        for tone, p in SOUNDS:
            found = [x.group(0) for x in p.finditer(jp)]
            if len(found) > have.count(tone):
                yield m, f'{found[0]} in the Japanese: [{tone}] is not in the literal'
            elif len(found) < have.count(tone):
                yield m, f'[{tone}] is in the literal, and no such sound in the Japanese'


# ---- one literal's format --------------------------------------------------------------

def check_format(b):
    """Yield (kind, problem) for one literal's text."""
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
        if t not in TAGS and t not in TONES and t not in ALL_NAMES:
            yield 'bracket', f'[{t}] is neither a tag ({" ".join(sorted(TAGS))}) nor an inserted name'
    for t in re.findall(r'\{([^{}]*)\}', b):
        if t.startswith('child_name') or t in NAMES or t in ALL_NAMES:
            yield 'bracket', f'{{{t}}}: an inserted name is written in square brackets'
            continue
        words = [w for part in t.split(';') if not re.match(r'\s*(=|idiom\b)', part) for w in part.split()]
        if len(words) > MAX_NOTE:
            yield 'note', f'a note of {len(words)} words: {{{t}}}'


# ---- files ------------------------------------------------------------------------------

OWN_LINE = re.compile(r'^<!--[ \t]*lit:.*?-->[ \t]*(?:\n|\Z)', re.S | re.M)
SKIP_LINE = re.compile(r'^<!--[ \t]*(?:lit|box):.*?-->[ \t]*(?:\n|\Z)', re.S | re.M)


def without(text):
    """(the text with no literals/box tags, [(where each lit stood, match)], [(where any skipped line stood, match)])."""
    out, at, size, places, skipped = [], 0, 0, [], []
    for m in SKIP_LINE.finditer(text):
        out.append(text[at:m.start()])
        size += m.start() - at
        skipped.append((size, m))
        if LIT.match(m.group(0)):
            places.append((size, m))
        at = m.end()
    out.append(text[at:])
    return ''.join(out), places, skipped


def check_outside(old, new):
    """Yield (line of new, problem) for what differs from old besides the literals' text."""
    a, was, _ = without(old)
    b, now, skipped_now = without(new)
    if a != b:
        al, bl = a.split('\n'), b.split('\n')
        k = next((i for i, (x, y) in enumerate(zip(al, bl)) if x != y), min(len(al), len(bl)))
        at = len('\n'.join(bl[:k]))
        shift = sum(m.group(0).count('\n') for p, m in skipped_now if p <= at)
        x = al[k] if k < len(al) else '(end of file)'
        y = bl[k] if k < len(bl) else '(end of file)'
        yield k + 1 + shift, f'was {x[:70]!r}, now {y[:70]!r}'
        return
    places, mine = [p for p, _ in was], list(now)
    for p in places:
        hit = next((x for x in mine if x[0] == p), None)
        if hit:
            mine.remove(hit)
        else:
            near = next((m for q, m in now if q > p), None)
            yield (line_of(new, near.start()) if near else line_of(new, len(new)),
                   'a literal that stood before this line was removed or moved')
    # what is left was added: each must fill a gap that old had
    open_gaps = gaps(old)
    for p, m in mine:
        line = a.count('\n', 0, p)          # the lines of text above it
        old_line = line + sum(x.group(0).count('\n') for q, x in was if q < p)
        gap = next((g for g in open_gaps if g[1] <= old_line < g[2]), None)
        if gap:
            open_gaps.remove(gap)
        else:
            yield line_of(new, m.start()), 'a literal added where the text already has one'


def same_speaker(a, b):
    """Whether two sets of names for a speaker (portrait tag, speaker note) share one."""
    def plain(names):
        return {re.sub(r'(Ch(Prologue|Final|\d+)|\d+)$', '', re.sub(r'\(.*|[^\w(]', '', n)).lower() for n in names}
    return bool(plain(a) & plain(b))


def gaps(text):
    """[(first line, last line, line of what follows)] of each speaker's lines that have no
    literal before another speaker's text, or the end of the script."""
    out, first, last = [], None, None          # the lines waiting for a literal
    who, note, tag = set(), None, None
    script, n = False, 0

    def close(line):
        nonlocal first
        if first:
            out.append((first, last, line))
        first = None

    flat = COMMENT.sub(lambda m: m.group(0).replace('\n', '\x01'), text)
    for l in flat.split('\n'):
        n += 1
        here, n = n, n + l.count('\x01')
        item = re.match(r'- `[^`]*`:', l)
        if item or re.match(r'#+ `', l):
            close(here)
            who, tag, script = set(), None, True
            if not item:
                note = None
                continue
        if l.startswith('#') or not script:
            continue
        if l.startswith('<!-- lit:'):
            first = None
            continue
        m = re.match(r'<!-- speaker: (.*?) -->', l)
        if m:
            note = m.group(1).split(', then ')[0]
            continue
        m = re.match(r'@(?:swap )?(?:left|right) (\S+)', l)
        if m:
            tag = m.group(1)
            continue
        m = re.match(r'\*\*([^*]+):\*\*', l)
        if m:
            tag = m.group(1)
        body = re.sub(r'^\*\*[^*]+:\*\*|^- `[^`]*`:', '', COMMENT.sub('', l))
        if not count_boxes(body, r'‖+|\\', False):
            continue
        names = {x for x in (tag, note) if x}
        if names:
            if who and not same_speaker(who, names):
                close(here)
            who = names
        tag = note = None
        first, last = first or here, n
    close(n + 1)
    return out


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
        found += [(line, 'outside', msg) for line, msg in check_outside(git('show', f'{base}:{rel}'), text)]
        found += [(g[0], 'missing', f'no literal for line{"s" * (g[0] != g[1])} {g[0]}'
                   + (f' to {g[1]}' if g[0] != g[1] else '')) for g in gaps(text)]
        left = 0
        for m in lits:
            b = m.group(1).strip()
            if OPEN.match(b):
                left += 1
                if a.done:
                    found.append((line_of(text, m.start()), 'todo', 'not written yet'))
                continue
            found += [(line_of(text, m.start()), k, msg) for k, msg in check_format(b)]
        found += [(line_of(text, m.start()), 'boxes', msg) for m, msg in check_boxes(text, lits)]
        found += [(line_of(text, m.start()), 'name', msg) for m, msg in check_names(text, lits)]
        found += [(line_of(text, m.start()), 'sound', msg) for m, msg in check_sounds(text, lits)]
        for line, kind, msg in sorted(found):
            print(f'{rel}:{line}: {"warning: " if kind in WARNINGS else ""}{kind}: {msg}')
        warnings += sum(k in WARNINGS for _, k, _ in found)
        errors += sum(k not in WARNINGS for _, k, _ in found)
        todo, total = todo + left, total + len(lits)
        if left and len(lits) > left or len(paths) <= 3:
            print(f'{rel}: {len(lits) - left} of {len(lits)} written')
    print(f'{total - todo} of {total} literals written, {todo} to do; {errors} error(s), {warnings} warning(s)')
    return 1 if errors else 0


if __name__ == '__main__':
    sys.exit(main())
