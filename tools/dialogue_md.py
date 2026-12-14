#!/usr/bin/env python3
r"""The dialogue scripts' source format: Markdown, compiled to the .txt encode_dialogue.py reads.

usage: tools/dialogue_md.py expand [--quiet]     write the .txt of every script (build.py runs it)
       tools/dialogue_md.py to-md FILE.txt       print one .txt script as Markdown
       tools/dialogue_md.py where SCRIPT         the .md file and line that define a script
       tools/dialogue_md.py --self-test          check the conversion on every script

The scripts live in text/dialogue/*.md and, for a language, locales/LANG/text/dialogue/*.md.
`expand` (run by build.py) writes each script to .build/dialogue/LANG/FOLDER/NAME.txt,
for encode_dialogue.py; build.py compiles that to .build/gen/text/dialogue/compiled/FOLDER/
NAME.dialogue.txt, the file build.asm includes as text/dialogue/compiled/FOLDER/NAME.dialogue.txt
(for a language, to .build/LANG.gen/). The .txt files are
build output: edit the .md. `expand` writes a file only when its text changes and removes
the files of scripts that are gone. A language's .md holds only the scripts it translates;
the others build from the Japanese.

A chapter's Japanese file can also carry its translation apparatus, which the build
ignores (headings without a backticked name are layout; comments are dropped): scenes as
`## Title` and sub-scenes as `### Title`, unnumbered (their order numbers them, so a scene
can be added without renumbering the rest), each followed by <!-- trigger: … --> (when it
plays) and <!-- setting: … --> (where). A chapter runs in expected play order, then the
scenes that can play at any time (Talks, Events, Villages and Civilians, Battle Quotes,
Deaths); <!-- act: Title --> as the first line under a scene's heading opens an act there,
and <!-- act: Byplay --> opens the any-time scenes. In the scripts,
<!-- lit: … --> under the lines it gives a literal translation of, <!-- direction: … -->
(a stage direction: someone arriving, a world-map pan) before the lines it comes with,
and <!-- speaker: … --> where the speaker is not who the portrait tag names. Sections
titled Appendix or Unused hold scripts no event plays.

A file holds many scripts. Each starts at a heading naming it in backticks,
### `Opening1`, and runs to the next. A bare name is in the file's folder: the file's name
(ChapterPrologue.md -> ChapterPrologue/), or the folder a <!-- folder: Epilogue --> line
names; a name with a / is a path under text/dialogue (`DeathQuote/Gen1EnemyNPC/Daire`).
Other headings are layout. A <!-- --> comment is left out wherever it is: on its own
lines, across several, or after text on a line (with the blanks before it), so notes on
the Japanese can sit beside the lines they are about; a <!-- with no --> is an error. A script of one line with no newline can be a
list item: - `Armorslayer`: {font_0}Armorslayer

Inside a script, each line is the code stream of encode_dialogue.py, written so it reads
like a script:

  @left Midir            {DIALOGUE_LEFT}{DIALOGUE_OPEN_BOX}{DIALOGUE_LOAD_PORTRAIT PortraitMidir}
  @swap right Alec       {DIALOGUE_UNLOAD_PORTRAIT}{DIALOGUE_CLOSE_BOX}, then as @right Alec;
                         led by {DIALOGUE_RIGHT} when the right box is not the current one
  **Midir:** text        {DIALOGUE_LEFT} (or _RIGHT): the side Midir's portrait is on
  end of a line          {DIALOGUE_NL}, unless the line ends in \ or in a code that ends a
                         line anyway (a box break, scroll, box, side or portrait code);
                         {nl} writes one there
  ‖                      {DIALOGUE_WAIT_PRESS}{DIALOGUE_SCROLL}
  ‖‖                     {DIALOGUE_WAIT_PRESS}{DIALOGUE_SCROLL_ALL}
  {pause 16}             {DIALOGUE_PAUSE 16}: any code, lower case, without DIALOGUE_
  {.byte $12}            any other code, verbatim
  blank lines            layout only
  end of the script      {DIALOGUE_EOF}, unless its last line is {no_eof}

A portrait is written by the shortest name that maps back to one label in
data/character/PortraitDataIDs.csv (YoungOifey for PortraitDialogueYoungOifey); a speaker
tag is the label without Portrait or PortraitDialogue. tools/dialogue_lint.py checks the
scripts; tools/mesen_dialogue.py shows one in game.

--self-test converts every script to Markdown and back and checks that
encode_dialogue.py makes the same output from both.
"""
import csv
import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOKEN = re.compile(r'\{[^}]*\}|[^{]+')
INLINE = {'UNIT1_NAME', 'UNIT2_NAME', 'CHILD_NAME', 'CHILD_SIBLING_NAME', 'ITEM_NAME', 'CLASS_NAME'}
SIDES = ('LEFT', 'RIGHT')
LABELS = {r[0] for r in csv.reader(open(os.path.join(ROOT, 'data/character/PortraitDataIDs.csv')))
          if r and r[0].startswith('Portrait')}
HEAD = re.compile(r'#{1,6} `([\w/]+)`\s*$')
ITEM = re.compile(r'- `([\w/]+)`: (.*)$')
FOLDER = re.compile(r'<!--\s*folder:\s*([\w/]+)\s*-->\s*$')
OUT = os.path.join(ROOT, '.build', 'dialogue')
OLD_MANIFEST = os.path.join(ROOT, '.build', 'dialogue_md.manifest')


# ---------------------------------------------------------------- tokens

def tokens(txt):
    """The code stream: text runs and {CODE args}, physical newlines dropped."""
    out = []
    for t in TOKEN.findall(txt.replace('\n', '')):
        if out and not t.startswith('{') and not out[-1].startswith('{'):
            out[-1] += t
        else:
            out.append(t)
    return out


def code(t):
    """'{DIALOGUE_PAUSE 16}' or '{pause 16}' -> ('PAUSE', '16'); text and other codes -> (None, None)."""
    m = re.fullmatch(r'\{DIALOGUE_([A-Z0-9_]+)(?: (.*))?\}', t) or re.fullmatch(r'\{([a-z][a-z0-9_]*)(?: (.*))?\}', t)
    return (m.group(1).upper(), m.group(2)) if m else (None, None)


# A line that ends in one of these has no DIALOGUE_NL unless it says {nl}; any other
# line has one unless it ends in a backslash.
BREAKS = {'WAIT_PRESS', 'SCROLL', 'SCROLL_ALL', 'CLEAR', 'OPEN_BOX', 'CLOSE_BOX', 'UNLOAD_PORTRAIT',
          'LOAD_PORTRAIT', 'LEFT', 'RIGHT', 'SIDE', 'SET_TEXT', 'EOF', 'STACK_EOF', 'NL', 'STACK_NL'}


def implies_nl(t):
    """Whether a Markdown line ending in token t (long or short form, or a mark) has an implied newline."""
    if t in ('‖', '‖‖') or t.startswith('**'):
        return False
    return code(t)[0] not in BREAKS


def is_text(t):
    return not t.startswith('{') or code(t)[0] in INLINE


def short(t):
    name, arg = code(t)
    return t if name is None else '{' + name.lower() + (' ' + arg if arg is not None else '') + '}'


def long(t):
    name, arg = code(t)
    return t if name is None else '{DIALOGUE_' + name + (' ' + arg if arg is not None else '') + '}'


# ---------------------------------------------------------------- portraits

def speaker(label):
    for pre in ('PortraitDialogue', 'Portrait'):
        if label.startswith(pre):
            return label[len(pre):]
    return None   # raw IDs ($0019) give no speaker name


def portrait_label(name):
    if name.startswith('$') or name in LABELS:
        return name
    hits = [p for p in ('Portrait' + name, 'PortraitDialogue' + name) if p in LABELS]
    return hits[0] if len(hits) == 1 else 'Portrait' + name


def short_portrait(label):
    for cand in (speaker(label), label[len('Portrait'):] if label.startswith('Portrait') else None):
        if cand and portrait_label(cand) == label:
            return cand
    return label


def nameable(label):
    return bool(re.fullmatch(r'Portrait\w+|\$[0-9A-F]{4}', label or ''))


class Stage:
    """Which portrait is on which side, and which side is current: both directions keep one."""

    def __init__(self):
        self.side, self.cur = {}, None

    def feed(self, tok):
        name, arg = code(tok)
        if name in SIDES:
            self.cur = name
        elif name == 'LOAD_PORTRAIT' and self.cur:
            self.side[self.cur] = arg
        elif name == 'UNLOAD_PORTRAIT' and self.cur:
            self.side.pop(self.cur, None)

    def tag(self, s):
        """Speaker name for side s, if it names that side alone."""
        n = {k: speaker(v) for k, v in self.side.items()}
        other = 'RIGHT' if s == 'LEFT' else 'LEFT'
        return n[s] if n.get(s) and n.get(s) != n.get(other) else None

    def side_of(self, tag):
        hits = [s for s in SIDES if self.tag(s) == tag]
        if len(hits) != 1:
            raise ValueError(f'speaker {tag!r} is on no single side ({self.side})')
        return hits[0]


# ---------------------------------------------------------------- one script

def script_to_md(txt):
    """One script's .txt -> list of Markdown lines."""
    toks = tokens(txt)
    eof = bool(toks) and toks[-1] == '{DIALOGUE_EOF}'
    if eof:
        toks = toks[:-1]
    st = Stage()
    lines, line = [], []

    def end(nl):
        if not line:
            if nl:
                lines.append('{nl}')
            return
        ends_text = implies_nl(line[-1])
        s = ''.join(line)
        if nl and not ends_text:
            s += '{nl}'
        elif not nl and ends_text:
            s += '\\'
        lines.append(s)
        line.clear()

    def seq(i, *want):
        return [code(t)[0] for t in toks[i:i + len(want)]] == list(want)

    def arg(i):
        return code(toks[i])[1] if i < len(toks) else None

    def directive(text, n, i):
        end(False)
        for k in range(n):
            st.feed(toks[i + k])
        lines.append(text)
        return i + n

    i = 0
    while i < len(toks):
        t = toks[i]
        name, _ = code(t)
        # @swap led by a switch to a side that is not the current one
        if (name in SIDES and st.cur != name
                and seq(i + 1, 'UNLOAD_PORTRAIT', 'CLOSE_BOX', name, 'OPEN_BOX', 'LOAD_PORTRAIT') and nameable(arg(i + 5))):
            i = directive(f'@swap {name.lower()} {short_portrait(arg(i + 5))}', 6, i)
            continue
        # @swap on the current side
        if (st.cur and seq(i, 'UNLOAD_PORTRAIT', 'CLOSE_BOX', st.cur, 'OPEN_BOX', 'LOAD_PORTRAIT')
                and nameable(arg(i + 4))):
            i = directive(f'@swap {st.cur.lower()} {short_portrait(arg(i + 4))}', 5, i)
            continue
        if name in SIDES and seq(i + 1, 'OPEN_BOX', 'LOAD_PORTRAIT') and nameable(arg(i + 2)):
            i = directive(f'@{name.lower()} {short_portrait(arg(i + 2))}', 3, i)
            continue
        if name in SIDES:
            # no tag when this side's portrait changes before it speaks
            j = i + 1
            while (j < len(toks) and not is_text(toks[j])
                   and code(toks[j])[0] not in SIDES + ('LOAD_PORTRAIT', 'UNLOAD_PORTRAIT')):
                j += 1
            changes = j < len(toks) and code(toks[j])[0] in ('LOAD_PORTRAIT', 'UNLOAD_PORTRAIT')
            st.feed(t)
            tag = None if changes else st.tag(name)
            if tag:
                end(False)
                line.append(f'**{tag}:** ')
            else:
                line.append(short(t))
            i += 1
            continue
        st.feed(t)
        if name == 'NL':
            end(True)
            i += 1
            continue
        if name == 'WAIT_PRESS' and i + 1 < len(toks) and code(toks[i + 1])[0] in ('SCROLL', 'SCROLL_ALL'):
            line.append('‖‖' if code(toks[i + 1])[0] == 'SCROLL_ALL' else '‖')
            end(False)
            lines.append('')
            i += 2
            continue
        line.append(short(t))
        i += 1
        if name in ('SCROLL', 'SCROLL_ALL', 'CLEAR'):
            only_tag = len(line) == 2 and line[0].startswith('**')
            end(False)
            if not only_tag:
                lines.append('')
    end(False)
    if not eof:
        lines.append('{no_eof}')
    while lines and lines[-1] == '':
        lines.pop()
    while lines and lines[0] == '':
        lines.pop(0)
    return lines


def script_to_txt(lines, origin=None, first=1):
    """Markdown lines of one script -> its .txt (every physical line ends on a code).

    origin, if given, gets (token, Markdown line number) for every token, numbered from first."""
    st = Stage()
    out, buf, eof = [], '', True
    n = first

    def emit(toks):
        nonlocal buf
        for t in toks:
            st.feed(t)
            buf += t
            if origin is not None:
                origin.append((t, n))
        if buf.endswith('}'):
            out.append(buf)
            buf = ''

    for n, raw in enumerate(lines, first):
        if raw == '':
            continue
        if raw == '{no_eof}':
            eof = False
            continue
        m = re.fullmatch(r'@(swap )?(left|right) (\S+)', raw)
        if m:
            s = m.group(2).upper()
            toks = []
            if m.group(1):
                if st.cur != s:
                    toks.append('{DIALOGUE_' + s + '}')
                toks += ['{DIALOGUE_UNLOAD_PORTRAIT}', '{DIALOGUE_CLOSE_BOX}']
            emit(toks + ['{DIALOGUE_' + s + '}', '{DIALOGUE_OPEN_BOX}',
                         '{DIALOGUE_LOAD_PORTRAIT ' + portrait_label(m.group(3)) + '}'])
            continue
        nl = True
        if raw.endswith('\\'):
            raw, nl = raw[:-1], False
        toks = []
        m = re.match(r'\*\*(.+?):\*\* ', raw)
        if m:
            toks.append('{DIALOGUE_' + st.side_of(m.group(1)) + '}')
            raw = raw[m.end():]
        raw = raw.replace('‖‖', '{DIALOGUE_WAIT_PRESS}{DIALOGUE_SCROLL_ALL}')
        raw = raw.replace('‖', '{DIALOGUE_WAIT_PRESS}{DIALOGUE_SCROLL}')
        toks += [long(t) for t in TOKEN.findall(raw)]
        if nl and toks and implies_nl(toks[-1]):
            toks.append('{DIALOGUE_NL}')
        emit(toks)
    if eof:
        buf += '{DIALOGUE_EOF}'
        if origin is not None:
            origin.append(('{DIALOGUE_EOF}', n))
    if buf:
        out.append(buf)
    return '\n'.join(out) + '\n'


# ---------------------------------------------------------------- files

def resolve(name, folder):
    """Script name in a file -> path under text/dialogue/, without .txt."""
    return name if '/' in name else f'{folder}/{name}'


def default_folder(path, md):
    m = next((FOLDER.match(l) for l in md.split('\n') if FOLDER.match(l)), None)
    return m.group(1) if m else os.path.splitext(os.path.basename(path))[0]


COMMENT = re.compile(r'[ \t]*<!--.*?-->', re.S)


def strip_comments(md):
    """Remove every <!-- --> comment (whole lines, several lines, or part of a line, with the
    blanks before it), keeping its newlines so the line numbers stay those of the file."""
    out = COMMENT.sub(lambda m: '\n' * m.group().count('\n'), md)
    if '<!--' in out:
        n = out[:out.index('<!--')].count('\n') + 1
        raise ValueError(f'line {n}: <!-- with no --> to close it')
    return out


def sections(md, folder):
    """A file's text -> {script path: (line number of its first line, [lines])}."""
    scripts, cur = {}, None
    for n, line in enumerate(strip_comments(md).split('\n'), 1):
        m = HEAD.match(line)
        it = ITEM.match(line)
        if m or it:
            path = resolve((m or it).group(1), folder)
            if path in scripts:
                raise ValueError(f'line {n}: {path} is already defined')
            scripts[path] = (n, [it.group(2) + '\\']) if it else (n + 1, [])
            cur = None if it else path
            continue
        if line.startswith('#'):
            if cur:
                scripts[cur][1].append('')   # keeps the line numbers
            continue
        if cur is None:
            if line.strip():
                raise ValueError(f'line {n}: text outside a script: {line!r}')
            continue
        scripts[cur][1].append(line)
    return scripts


def md_files(base):
    """The .md sources directly in a dialogue folder (text/dialogue or a language's)."""
    return sorted(p for p in glob.glob(os.path.join(base, '*.md')) if os.path.basename(p) not in ('README.md', 'localization_note.md'))


def bases():
    """(language, dialogue folder) for jpn and every locale with Markdown dialogue."""
    out = [('jpn', os.path.join(ROOT, 'text', 'dialogue'))]
    for d in sorted(glob.glob(os.path.join(ROOT, 'locales', '*', 'text', 'dialogue'))):
        if md_files(d):
            out.append((d.split(os.sep)[-3], d))
    return out


def scripts_of(base):
    """{script path: (md file, first line, [lines])} for one dialogue folder."""
    out = {}
    for p in md_files(base):
        md = open(p, encoding='utf-8').read()
        try:
            secs = sections(md, default_folder(p, md))
        except ValueError as e:
            raise SystemExit(f'{os.path.relpath(p, ROOT)}: {e}')
        for rel, (first, lines) in secs.items():
            if rel in out:
                raise SystemExit(f'{os.path.relpath(p, ROOT)}:{first}: {rel} is also in '
                                 f'{os.path.relpath(out[rel][0], ROOT)}')
            out[rel] = (p, first, lines)
    return out


def txt_dir(lang):
    """Where expand writes a language's .txt scripts."""
    return os.path.join(OUT, lang)


def lang_scripts(lang):
    """{script path: (md file, first line, [lines])} for a language: jpn, or a locale's own scripts."""
    base = dict(bases()).get(lang)
    return scripts_of(base) if base else {}


def expand(quiet=False):
    """Write every script's .txt under .build/dialogue/LANG/; remove the ones no script makes now.

    Returns {lang: {script path: .txt path}}."""
    made, written, gone = {}, 0, 0
    for lang, base in bases():
        made[lang] = {}
        for rel, (p, first, lines) in scripts_of(base).items():
            try:
                txt = script_to_txt(lines)
            except ValueError as e:
                raise SystemExit(f'{os.path.relpath(p, ROOT)}: {rel}: {e}')
            out = os.path.join(txt_dir(lang), rel + '.txt')
            made[lang][rel] = out
            if os.path.exists(out) and open(out, encoding='utf-8').read() == txt:
                continue
            os.makedirs(os.path.dirname(out), exist_ok=True)
            open(out, 'w', encoding='utf-8').write(txt)
            written += 1
    # A script removed from the Markdown: its .txt, and its jpn .dialogue.txt in
    # .build/gen/text/dialogue/compiled/, which build.asm would no longer include.
    keep = {os.path.normpath(o) for m in made.values() for o in m.values()}
    for f in glob.glob(os.path.join(OUT, '**', '*.txt'), recursive=True):
        if os.path.normpath(f) not in keep:
            os.remove(f)
            gone += 1
    jpn = set(made.get('jpn', {}))
    compiled = os.path.join(ROOT, '.build', 'gen', 'text', 'dialogue', 'compiled')
    for f in glob.glob(os.path.join(compiled, '**', '*.dialogue.txt'), recursive=True):
        if os.path.relpath(f, compiled)[:-len('.dialogue.txt')].replace(os.sep, '/') not in jpn:
            os.remove(f)
    # Older layouts: .dialogue.txt files in the source tree (in text/dialogue/compiled/,
    # or beside the Markdown), and the folders they leave empty.
    for f in glob.glob(os.path.join(ROOT, 'text', 'dialogue', '*', '**', '*.dialogue.txt'), recursive=True):
        os.remove(f)
    for d in sorted(glob.glob(os.path.join(ROOT, 'text', 'dialogue', '*', '**', ''), recursive=True), reverse=True):
        if os.path.isdir(d) and not os.listdir(d):
            os.rmdir(d)
    # The layout before .build/dialogue/: .txt files written beside the Markdown.
    if os.path.exists(OLD_MANIFEST):
        for rel in open(OLD_MANIFEST, encoding='utf-8').read().split():
            if os.path.isfile(os.path.join(ROOT, rel)):
                os.remove(os.path.join(ROOT, rel))
        os.remove(OLD_MANIFEST)
    if not quiet and (written or gone):
        print(f'dialogue: {written} script(s) written from Markdown to .build/dialogue/'
              + (f', {gone} removed' if gone else ''))
    return made


def join(groups, folder, title, read, declare=False):
    """groups: [(heading or None, [path, ...])]; read(path) -> .txt. Returns a file's Markdown."""
    out = [f'# {title}', '']
    if declare:
        out += [f'<!-- folder: {folder} -->', '']
    for heading, paths in groups:
        if not paths:
            continue
        if heading:
            if out[-1] != '':
                out.append('')
            out += [f'## {heading}', '']
        for p in paths:
            name = p[len(folder) + 1:] if p.startswith(folder + '/') else p
            lines = script_to_md(read(p))
            if len(lines) == 1 and lines[0].endswith('\\') and not lines[0].startswith(('@', '**')):
                out.append(f'- `{name}`: {lines[0][:-1]}')
                continue
            if out[-1] != '':
                out.append('')
            out += [f'### `{name}`', ''] + lines + ['']
    return '\n'.join(out).rstrip('\n') + '\n'


# ---------------------------------------------------------------- self-test

def self_test():
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import encode_dialogue

    def encode(txt, font):
        return encode_dialogue.encode(txt, encode_dialogue.read_font(font))

    cases = [  # (Markdown, the script's tokens)
        ("### `A`\n\nHello\n<!-- note -->\nWorld\n", ['Hello', '{DIALOGUE_NL}', 'World', '{DIALOGUE_NL}', '{DIALOGUE_EOF}']),
        ("### `A`\n\nHello\n<!--\nnote\n-->\nWorld\n", ['Hello', '{DIALOGUE_NL}', 'World', '{DIALOGUE_NL}', '{DIALOGUE_EOF}']),
        ("### `A`\n\nHello <!-- note --> there\\\n", ['Hello there', '{DIALOGUE_EOF}']),
        ("<!--\nnote\n-->\n### `A` <!-- n -->\n\nHello\\\n", ['Hello', '{DIALOGUE_EOF}']),
        ("- `A`: Hello <!-- n -->\n", ['Hello', '{DIALOGUE_EOF}']),
    ]
    for md, want in cases:
        got = tokens(script_to_txt(sections(md, 'X')['X/A'][1]))
        if got != want:
            print(f'comment case {md!r}: {got}, not {want}')
            return 1
    try:
        sections("### `A`\n\nHello\n<!-- note\n", 'X')
        print('an unclosed <!-- was not refused')
        return 1
    except ValueError:
        pass
    first, lines = sections("### `A`\n\nx\n<!--\n\n-->\nWorld\n", 'X')['X/A']
    if first + lines.index('World') != 7:
        print('comments moved the line numbers')
        return 1

    bad = n = 0
    for lang, base in bases():
        font = os.path.join(base, 'DialogueFont.txt')
        if not os.path.exists(font):
            font = os.path.join(ROOT, 'text', 'dialogue', 'DialogueFont.txt')
        for rel, (p, first, lines) in scripts_of(base).items():
            n += 1
            txt = script_to_txt(lines)
            back = script_to_txt(script_to_md(txt))
            same = tokens(back) == tokens(txt)
            if same:
                try:
                    same = encode(back, font) == encode(txt, font)
                except SystemExit:
                    same = True   # a glyph the font lacks: dialogue_lint.py reports it
            if not same:
                bad += 1
                print(f'{os.path.relpath(p, ROOT)}:{first}: {rel} does not round-trip')
    print(f'dialogue_md: {n - bad}/{n} scripts round-trip')
    return 1 if bad else 0


def main():
    args = sys.argv[1:]
    if args == ['--self-test']:
        return self_test()
    if args[:1] == ['expand']:
        expand(quiet='--quiet' in args)
        return 0
    if args[:1] == ['to-md'] and len(args) == 2:
        print('\n'.join(script_to_md(open(args[1], encoding='utf-8').read())))
        return 0
    if args[:1] == ['where'] and len(args) == 2:
        name = args[1][len('dialogue'):] if args[1].startswith('dialogue') else args[1]
        for _lang, base in bases():
            for rel, (p, first, _) in scripts_of(base).items():
                if rel == name or rel.replace('/', '') == name:
                    print(f'{os.path.relpath(p, ROOT)}:{first - 1}: {rel}')
        return 0
    sys.exit(__doc__)


if __name__ == '__main__':
    sys.exit(main())
