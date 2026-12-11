#!/usr/bin/env python3
r"""Build the name table, docs/reference/names.md: every name in the game with its Japanese,
its English, the labels the source uses for it, its address in the original ROM, and the
names other translations give it.

usage: tools/names.py [--check]        write docs/reference/names.md (--check: exit 1 if stale)
       tools/names.py addresses        rewrite docs/names/VanillaAddresses.csv from labels.txt

The page is built from tracked files only, so it reads the same in any clone:

  text/menutext/*.asm, locales/eng/text/menutext/*.asm
      the menu names (characters, classes, items, item descriptions, castles, factions,
      terrain) and the skill names in strings/StatusScreen.asm, Japanese and English
  text/dialogue/*Names.md, locales/eng/text/dialogue/*Names.md
      the names dialogue splices in ({unit_name}, {item_name}, ...), kept apart from the
      menu names; where the two disagree the page says so
  locales/eng/text/ChapterTitles.txt
      the English chapter titles (the Japanese ones are graphics, so they come from the aliases)
  docs/names/VanillaAddresses.csv
      the original ROM address of every name entry
  docs/names/NameAliases.csv (written by hand)
      other names for a thing, joined on its kind and Japanese: the romaji, Nintendo of
      Japan's romanization (Official), a direct translation (Literal), the Project Naga fan
      translation, the Li'l Nordion relocalization, and free notes (Other). A row with a Label
      and English describes a name no table holds (crusaders, chapters, people named only in
      dialogue, places that are not castles). Most rows come from the Li'l Nordion
      relocalization's name-change chart.

`addresses` reads labels.txt, which only `python3 build.py` (the Japanese build) writes, and
refuses unless FE4Disassembly.sfc matches the original ROM: the addresses are the original
game's, so a modified build must not rewrite them.
"""
import csv, hashlib, os, re, sys
from collections import OrderedDict, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import asmlib  # noqa: E402
import dialogue_md as dm

OUT = 'docs/reference/names.md'
ALIASES = 'docs/names/NameAliases.csv'
ADDRESSES = 'docs/names/VanillaAddresses.csv'
ENG = 'locales/eng'

# kind -> (menu text file, labels.txt table, dialogue name file, dialogue label prefix)
TABLES = OrderedDict([
    ('character', ('CharacterNames.asm', 'aCharacterNames', 'CharacterNames.md', 'dialogueCharacterName')),
    ('class',     ('ClassNames.asm', 'aClassNames', 'ClassNames.md', 'dialogueClassName')),
    ('item',      ('ItemNames.asm', 'aItemNames', 'ItemNames.md', 'dialogueItemName')),
    ('castle',    ('CastleNames.asm', 'aCastleNames', 'CastleNames.md', 'dialogueCastleName')),
    ('faction',   ('FactionNames.asm', 'aFactionNames', None, None)),
    ('terrain',   ('TerrainNames.asm', 'aTerrainNames', None, None)),
    ('itemdesc',  ('ItemDescriptions.asm', 'aItemDescriptions', None, None)),
])
SOURCES = [('Official', 'Nintendo of Japan'), ('ProjectNaga', 'Project Naga'),
           ('LilNordion', 'Li’l Nordion'), ('Literal', 'literal')]
DASH = '\u2014'
TEXT = re.compile(r'\s*([A-Za-z_]\w*)\s+\.text\s+"(.*)"')
SKILL = re.compile(r'(strSkillName\w+)\s*=\s*"(.*)"')


def path(*p):
    return os.path.join(ROOT, *p)


def clean(s):
    """A name as the game shows it: no codes, no kerning marks, no padding."""
    s = s.replace('\\n', ' ')
    s = re.sub(r'\{[^}]*\}', '', s).replace('⅛', '').replace('½', '').replace('\\', '')
    s = re.sub('　+', '　', s).strip(' 　')
    return s


def menu(name, lang):
    """{label: text} from a menu text file, in file order; a language falls back to jpn."""
    p = path(ENG, 'text', 'menutext', name) if lang == 'eng' else path('text', 'menutext', name)
    if not os.path.exists(p):
        p = path('text', 'menutext', name)
    out = OrderedDict()
    for line in open(p, encoding='utf-8'):
        m = TEXT.match(line)
        if m and m.group(1) not in out:
            out[m.group(1)] = clean(m.group(2))
    return out


def skills(lang):
    p = path(ENG if lang == 'eng' else '', 'text', 'menutext', 'strings', 'StatusScreen.asm')
    out = OrderedDict()
    for line in open(p, encoding='utf-8'):
        m = SKILL.match(line)
        if m:
            out[m.group(1)[len('strSkillName'):]] = clean(m.group(2))
    return out


def dialogue(name, lang):
    """{label: text} from a dialogue name file (list items or ### headings)."""
    p = path(ENG, 'text', 'dialogue', name) if lang == 'eng' else path('text', 'dialogue', name)
    if not os.path.exists(p):
        return OrderedDict()
    md = open(p, encoding='utf-8').read()
    out = OrderedDict()
    for rel, (_, lines) in dm.sections(md, os.path.splitext(name)[0]).items():
        out[rel.split('/')[-1]] = clean(' '.join(l for l in lines if l.strip()))
    return out


def chapter_titles():
    out = OrderedDict()
    for line in open(path(ENG, 'text', 'ChapterTitles.txt'), encoding='utf-8'):
        if '|' in line and not line.startswith('#'):
            k, v = (x.strip() for x in line.split('|', 1))
            out[k] = v
    return out


def addresses():
    out = {}
    if os.path.exists(path(ADDRESSES)):
        for r in csv.DictReader(open(path(ADDRESSES), encoding='utf-8')):
            out[r['Label']] = r['Address']
    return out


def aliases():
    return list(csv.DictReader(open(path(ALIASES), encoding='utf-8')))


def md_escape(s):
    return s.replace('|', '\\|')


def fmt_alias(row, english):
    """'Holyn (Nintendo of Japan, Project Naga); Chulainn ...' without the names that equal ours."""
    names = OrderedDict()
    for col, src in SOURCES:
        v = (row or {}).get(col, '').strip()
        if v and v.lower() != (english or '').lower():
            names.setdefault(v, []).append(src)
    parts = [f'{n} ({", ".join(s)})' for n, s in names.items()]
    other = (row or {}).get('Other', '').strip()
    if other:
        parts.append(other)
    return md_escape('; '.join(parts))


def shortened(short, full):
    """True if each word of short abbreviates the matching word of full (same first letter,
    its letters in order): "Lance Knt" for "Lance Knight", not "Bolt Sword" for "Thunder Sword"."""
    if short.replace(' ', '').lower() == full.replace(' ', '').lower():
        return True
    a, b = short.replace('.', '').lower().split(), full.lower().split()
    if len(a) != len(b):
        return False
    for x, y in zip(a, b):
        it = iter(y)
        if not x or x[0] != y[0] or not all(c in it for c in x):
            return False
    return True


def code(label, addr):
    a = addr.get(label, '')
    return f'`{label.split(":")[-1]}` {a}'.strip()


def build():
    addr = addresses()
    al = aliases()
    by_jp = defaultdict(dict)
    extra = defaultdict(list)
    for r in al:
        if r['Japanese']:
            by_jp[r['Kind']][r['Japanese']] = r
        if r['Label'] or r['English']:
            extra[r['Kind']].append(r)
    used = set()
    lines = ['# Names', '',
             'Generated by `tools/names.py`; do not edit. Every name in the game: its English in this '
             'translation, its Japanese, the labels the source gives it, with the address of each entry '
             'in the original ROM (bank/offset; `dialogue` marks the copy dialogue splices in), and the '
             'names other translations use. Search this page for a name you know to find the label.', '',
             'Other names come from `docs/names/NameAliases.csv`: Nintendo of Japan’s romanization, '
             'the Project Naga fan translation, the Li’l Nordion relocalization (whose name-change '
             'chart supplied most of them), and a literal translation. A name equal to this '
             'translation’s is left out. Edit that file, then run `tools/names.py`.', '']
    disagree = []

    def section(title, intro=None):
        lines.extend([f'## {title}', ''])
        if intro:
            lines.extend([intro, ''])

    # Chapters
    section('Chapter titles', 'The Japanese titles are drawn in the title-card graphics; those not '
            'in the aliases are blank.')
    ch_alias = {r['Label']: r for r in al if r['Kind'] == 'chapter'}
    lines += ['| Chapter | English | Japanese | Romaji | Other names |', '|---|---|---|---|---|']
    for k, v in chapter_titles().items():
        r = ch_alias.get(k, {})
        if r:
            used.add(id(r))
        lines.append(f'| {k} | {md_escape(v)} | {r.get("Japanese", "")} | {r.get("Romaji", "")} | {fmt_alias(r, v)} |')
    lines.append('')

    # Crusaders
    section('Crusaders and holy blood', 'Holy blood has no name table: the label is the blood’s '
            '(`include/Characters.h`, `Major…Blood` / `Minor…Blood`), named for the line’s god or relic.')
    lines += ['| English | Japanese | Romaji | Blood label | Other names |', '|---|---|---|---|---|']
    for r in [r for r in al if r['Kind'] == 'crusader']:
        lines.append(f'| {r["English"]} | {r["Japanese"]} | {r["Romaji"]} | `{r["Label"]}` | {fmt_alias(r, r["English"])} |')
    lines.append('')

    # Kinds with name tables
    titles = {'character': 'Characters', 'class': 'Classes', 'item': 'Items', 'castle': 'Castles',
              'faction': 'Factions', 'terrain': 'Terrain', 'itemdesc': 'Item descriptions'}
    for kind, (menu_file, table, dlg_file, dlg_prefix) in TABLES.items():
        jp, en = menu(menu_file, 'jpn'), menu(menu_file, 'eng')
        djp = dialogue(dlg_file, 'jpn') if dlg_file else {}
        den = dialogue(dlg_file, 'eng') if dlg_file else {}
        # Dialogue entries join their menu entry by label, else by Japanese.
        menu_by_jp = defaultdict(list)
        for lab, t in jp.items():
            menu_by_jp[t].append(lab)
        dlg_for = defaultdict(list)
        for lab, t in djp.items():
            if lab in jp:
                dlg_for[lab].append(lab)
            elif menu_by_jp.get(t):
                dlg_for[menu_by_jp[t][0]].append(lab)
            else:
                dlg_for[None].append(lab)
        groups = OrderedDict()
        for lab, t in jp.items():
            groups.setdefault((t, en.get(lab, '')), []).append(lab)
        section(titles[kind])
        if kind == 'itemdesc':
            lines += ['| English | Japanese | Labels |', '|---|---|---|']
        else:
            lines += ['| English | Japanese | Romaji | Labels | Other names |', '|---|---|---|---|---|']
        for (t, e), labs in groups.items():
            cells = [code(f'{table}:{l}', addr) for l in labs]
            notes = []
            for l in labs:
                for d in dlg_for.get(l, []):
                    cells.append(code(f'{dlg_prefix}{d}', addr))
                    if djp.get(d) not in (t, t.removesuffix('城')):
                        notes.append(f'dialogue Japanese {djp[d]}')
                    if den.get(d, e) != e:
                        notes.append(f'dialogue English {den[d]}')
                        disagree.append((titles[kind], l, e, den[d]))
            notes = list(OrderedDict.fromkeys(notes))
            if kind == 'itemdesc':
                lines.append(f'| {md_escape(e)} | {t} | {"; ".join(cells)} |')
                continue
            r = by_jp[kind].get(t)
            if r:
                used.add(id(r))
            other = '; '.join(x for x in [fmt_alias(r, e)] + notes if x)
            lines.append(f'| {md_escape(e) or "—"} | {t} | {(r or {}).get("Romaji", "")} | {"; ".join(cells)} | {other} |')
        lines.append('')
        if kind in extra:
            rows = [r for r in extra[kind] if id(r) not in used]
            if rows:
                lines += [f'Named only in dialogue (no {titles[kind].lower()} table entry):', '',
                          '| English | Japanese | Romaji | Other names |', '|---|---|---|---|']
                for r in rows:
                    used.add(id(r))
                    lines.append(f'| {r["English"] or "—"} | {r["Japanese"]} | {r["Romaji"]} | {fmt_alias(r, r["English"])} |')
                lines.append('')

    # Skills
    section('Skills', 'Skill names are strings (`strSkillName…` in `text/menutext/strings/StatusScreen.asm`), '
            'built into the status screen, so they have no table address.')
    sj, se = skills('jpn'), skills('eng')
    lines += ['| English | Japanese | Romaji | Label | Other names |', '|---|---|---|---|---|']
    for lab, t in sj.items():
        r = by_jp['skill'].get(t)
        if r:
            used.add(id(r))
        e = se.get(lab, '')
        lines.append(f'| {e} | {t} | {(r or {}).get("Romaji", "")} | `strSkillName{lab}` | {fmt_alias(r, e)} |')
    lines.append('')

    # Leftover aliases: places with no table, rows whose Japanese matched nothing
    rest = [r for r in al if id(r) not in used and r['Kind'] not in ('chapter', 'crusader')]
    if rest:
        section('Other names', 'Names with no table entry: places that are not castles, and terms.')
        lines += ['| Kind | English | Japanese | Romaji | Other names |', '|---|---|---|---|---|']
        for r in rest:
            lines.append(f'| {r["Kind"]} | {r["English"] or "—"} | {r["Japanese"]} | {r["Romaji"]} | {fmt_alias(r, r["English"])} |')
        lines.append('')

    section('Menu and dialogue disagree', 'Entries whose English in the dialogue name table differs '
            'from the menu’s. A shortened menu name was cut to fit its window; a **different** one '
            'names the thing otherwise, and one of the two should change.')
    if disagree:
        lines += ['| Table | Label | Menu | Dialogue | |', '|---|---|---|---|---|']
        lines += [f'| {k} | `{l}` | {md_escape(a)} | {md_escape(b)} | {"shortened" if shortened(a, b) else "**different**"} |'
                  for k, l, a, b in disagree]
    else:
        lines.append('None.')
    lines.append('')
    return '\n'.join(lines)


def write_addresses():
    sha = open(path('build.py'), encoding='utf-8').read()
    want = re.search(r"EXPECTED_SHA1 = '([0-9a-f]+)'", sha).group(1)
    rom = path(asmlib.rom_name())
    if not os.path.exists(rom) or hashlib.sha1(open(rom, 'rb').read()).hexdigest() != want:
        sys.exit(f'{asmlib.rom_name()} is not the original ROM: run python3 build.py first '
                 '(the addresses must be the original game’s)')
    tables = tuple(t for _, t, _, _ in TABLES.values())
    prefixes = tuple(p for _, _, _, p in TABLES.values() if p)
    rows = []
    for line in open(path('labels.txt'), encoding='utf-8'):
        parts = line.split()
        if len(parts) != 3:
            continue
        a, name = parts[1], parts[2].lstrip('.')
        if (':' in name and name.split(':')[0] in tables) or name.startswith(prefixes):
            rows.append((name, f'{a[:2].upper()}/{a[2:].upper()}'))
    rows.sort()
    with open(path(ADDRESSES), 'w', encoding='utf-8', newline='') as f:
        w = csv.writer(f, lineterminator='\n')
        w.writerow(['Label', 'Address'])
        w.writerows(rows)
    print(f'{ADDRESSES}: {len(rows)} addresses')


def main():
    args = sys.argv[1:]
    if args == ['addresses']:
        return write_addresses()
    text = build()
    p = path(OUT)
    if args == ['--check']:
        if not os.path.exists(p) or open(p, encoding='utf-8').read() != text:
            sys.exit(f'{OUT} is out of date: run tools/names.py')
        print(f'{OUT} is current')
        return
    if args:
        sys.exit(__doc__)
    open(p, 'w', encoding='utf-8').write(text)
    print(f'wrote {OUT}')


if __name__ == '__main__':
    main()
