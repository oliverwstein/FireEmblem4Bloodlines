#!/usr/bin/env python3
"""Insert or update <!-- box: ... --> metadata comments under dialogue script headings.

usage: tools/tag_dialogue_boxes.py [--check]
"""
import argparse
import collections
import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dialogue_lint as dl
import dialogue_md as dm

ROOT = dm.ROOT

RELEVANT_MACROS = {
    'WM_DIALOGUE',
    'DIALOGUE_WITH_BG',
    'DIALOGUE',
    'macroMapDialogue',
    'SET_BATTLE_OR_DEATH_QUOTE',
    'SET_PRECOMBAT_DIALOGUE',
    'SCRIPTED_BATTLE',
}

SKIP_FILES = {
    'CastleNames.md',
    'CharacterNames.md',
    'ClassNames.md',
    'ItemNames.md',
    'SaveMenu.md',
    'BattleScene.md',
    'General.md',
    'localization_note.md',
}

BOX_COMMENT = re.compile(r'^<!--\s*box:.*?-->\s*$')


def event_macros_by_label():
    """Map dialogue* labels to the set of event macros that invoke them."""
    out = collections.defaultdict(set)
    for f in glob.glob(os.path.join(ROOT, 'events', '**', '*.asm'), recursive=True):
        with open(f, encoding='utf-8', errors='replace') as fp:
            for line in fp:
                code_part = line.split(';', 1)[0].strip()
                if 'dialogue' not in code_part:
                    continue
                toks = code_part.split()
                if not toks or toks[0] not in RELEVANT_MACROS:
                    continue
                macro = toks[0]
                for lbl in re.findall(r'\bdialogue\w+', code_part):
                    out[lbl].add(macro)
    return out


def target_md_files():
    """Return sorted list of dialogue .md files in text/dialogue/ and locales/eng/text/dialogue/."""
    files = []
    for sub in ('text/dialogue', 'locales/eng/text/dialogue'):
        d = os.path.join(ROOT, sub)
        for p in sorted(glob.glob(os.path.join(d, '*.md'))):
            if os.path.basename(p) not in SKIP_FILES:
                files.append(p)
    return files


def has_wm_token(lines):
    """Return True if the script lines contain any {WM_...} or {wm_...} control code."""
    origin = []
    dm.script_to_txt(lines, origin, 1)
    return any(
        (name := dm.code(tok)[0]) and name.startswith('WM')
        for tok, _ in origin
    )


def box_tag(rel, macros, has_wm, map_px=224):
    """Compute the <!-- box: ... --> comment string for a script."""
    if 'WM_DIALOGUE' in macros:
        return '<!-- box: WM_DIALOGUE (240px, 2 rows) -->'
    if has_wm or rel.startswith('EpilogueWorldMap/'):
        return '<!-- box: world-map (240px, 2 rows) -->'
    if 'DIALOGUE_WITH_BG' in macros and ('DIALOGUE' in macros or 'macroMapDialogue' in macros):
        return f'<!-- box: DIALOGUE / DIALOGUE_WITH_BG ({map_px}px, 3 rows) -->'
    if 'DIALOGUE_WITH_BG' in macros:
        return '<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->'
    if 'SCRIPTED_BATTLE' in macros:
        return '<!-- box: SCRIPTED_BATTLE (160px, 3 rows) -->'
    if 'SET_PRECOMBAT_DIALOGUE' in macros:
        return '<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->'
    if 'SET_BATTLE_OR_DEATH_QUOTE' in macros:
        return '<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->'
    if 'DIALOGUE' in macros:
        return f'<!-- box: DIALOGUE ({map_px}px, 3 rows) -->'
    if 'macroMapDialogue' in macros:
        return f'<!-- box: macroMapDialogue ({map_px}px, 3 rows) -->'
    if (
        rel.startswith('DeathQuote/')
        or 'BattleQuote' in os.path.basename(rel)
        or rel.startswith('DemoBattles/')
    ):
        return '<!-- box: battle/death quote (160px, 3 rows) -->'
    return f'<!-- box: map/default ({map_px}px, 3 rows) -->'


def process_file(path, label_of, macros_of, check_only=False):
    """Tag all heading scripts in path. Return (changed, counts)."""
    with open(path, encoding='utf-8') as fp:
        content = fp.read()

    folder = dm.default_folder(path, content)
    secs = dm.sections(content, folder)
    wm_by_rel = {rel: has_wm_token(lines) for rel, (_, lines) in secs.items()}

    is_jpn = os.path.relpath(path, ROOT).startswith('text' + os.sep)
    map_px = 224 if is_jpn else 232

    raw_lines = content.splitlines(keepends=True)
    new_lines = []
    counts = collections.Counter()
    i = 0
    while i < len(raw_lines):
        line = raw_lines[i]
        stripped = line.rstrip('\r\n')
        m = dm.HEAD.match(stripped)
        if not m:
            new_lines.append(line)
            i += 1
            continue

        name = m.group(1)
        rel = name if '/' in name else f'{folder}/{name}'
        lbl = label_of.get(rel)
        macros = macros_of.get(lbl, set()) if lbl else set()
        tag = box_tag(rel, macros, wm_by_rel.get(rel, False), map_px=map_px)
        counts[tag] += 1

        # Preserve line ending style of the heading line.
        nl = line[len(stripped):] or '\n'
        new_lines.append(line)
        if i + 1 < len(raw_lines) and BOX_COMMENT.match(raw_lines[i + 1].rstrip('\r\n')):
            existing_nl = raw_lines[i + 1][len(raw_lines[i + 1].rstrip('\r\n')):] or nl
            new_lines.append(tag + existing_nl)
            i += 2
        else:
            new_lines.append(tag + nl)
            i += 1

    updated = ''.join(new_lines)
    changed = updated != content
    if changed and not check_only:
        with open(path, 'w', encoding='utf-8') as fp:
            fp.write(updated)
    return changed, counts


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--check', action='store_true', help='Dry-run: report files that would change')
    args = ap.parse_args()

    label_of = dl.labels_by_path()
    macros_of = event_macros_by_label()
    files = target_md_files()

    changed_files = []
    total_counts = collections.Counter()
    for p in files:
        changed, counts = process_file(p, label_of, macros_of, check_only=args.check)
        total_counts.update(counts)
        if changed:
            changed_files.append(os.path.relpath(p, ROOT))

    mode = 'Would update' if args.check else 'Updated'
    print(f'{mode} {len(changed_files)}/{len(files)} file(s).')
    for tag, n in sorted(total_counts.items()):
        print(f'  {n:4d}  {tag}')
    if args.check and changed_files:
        sys.exit(1)


if __name__ == '__main__':
    main()
