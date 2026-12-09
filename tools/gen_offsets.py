#!/usr/bin/env python3
"""Auto-generate the ID tables ({Character,Class,Item}IDs.csv.asm) and the 1-to-1
offset tables (data/offset/*.csv.asm) from their source files, under .build/gen/
(where build.py keeps generated sources; 64tass finds them through -I)."""
import csv
import datetime
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GEN = os.path.join(ROOT, '.build', 'gen')


def read_csv_names(rel_path, multi_name_cols=1):
    path = os.path.join(ROOT, rel_path)
    with open(path, encoding='utf-8') as f:
        rows = list(csv.reader(f))[1:]
    names = []
    for row in rows:
        name = next((c.strip() for c in row[:multi_name_cols] if c.strip()), '')
        if name:
            names.append(name)
    return names


def read_menutext_labels(rel_path):
    path = os.path.join(ROOT, rel_path)
    text = open(path, encoding='utf-8').read()
    return re.findall(r'^\s*([A-Za-z0-9_]+)\s+\.text\b', text, re.M)


def read_sprite_assignment_labels(rel_path):
    path = os.path.join(ROOT, rel_path)
    text = open(path, encoding='utf-8').read()
    return re.findall(r'^\s*(a([A-Za-z0-9_]+)MapSpriteAssignment)\b', text, re.M)


def write_ids(out_rel, source_desc, what, names, start):
    """Write the ID constants of a table's rows (Sigurd = 1): the IDs the code uses."""
    width = max(len(n) for n in names)
    text = (f'; Made by tools/gen_offsets.py from {source_desc} on {datetime.date.today().isoformat()}; do not edit.\n'
            f'; The {what} IDs: each row of {source_desc} in order, numbered from {start}.\n'
            + ''.join(f'{n.ljust(width)} = {start + i}\n' for i, n in enumerate(names)))
    out_path = os.path.join(GEN, out_rel)
    if os.path.exists(out_path) and open(out_path, encoding='utf-8').read().split('\n', 1)[1:] == text.split('\n', 1)[1:]:
        return
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    open(out_path, 'w', encoding='utf-8').write(text)


def write_offset_asm(out_rel, source_desc, entries, start=0, field='Offset', ids=True):
    """Write a 64tass offset table matching tools/csv_asm.py's symbol conventions.

    Each row is NAME = its index (unless ids is False: the IDs are written apart by
    write_ids), with NAME+field = its offset. A table in its own scope
    (.binclude) whose rows are named like another table's (the classes, the characters)
    takes its own field, so the offsets do not shadow the other table's."""
    tablename = os.path.basename(out_rel).removesuffix('.csv.asm')  # e.g. ClassDataOffsets
    namewidth = max(len(name) for name, _ in entries)
    reserved = 2 + namewidth + len(field)

    lines = [f'; Made by tools/gen_offsets.py from {source_desc} on {datetime.date.today().isoformat()}; do not edit.\n']
    table = []
    for idx, (name, expr) in enumerate(entries):
        if ids:
            lines.append(f'{name.ljust(reserved)} = {start + idx}\n')
        lines.append(f'{("  " + name + field).ljust(reserved)} = {expr}\n\n')
        table.append(f'{name}{tablename}Entry .word {name}{field}\n')

    out_path = os.path.join(GEN, out_rel)
    new_content = ''.join(lines) + ''.join(table)
    if os.path.exists(out_path):
        old_content = open(out_path, encoding='utf-8').read()
        # Compare ignoring the date stamp on line 1.
        if old_content.split('\n', 1)[1:] == new_content.split('\n', 1)[1:]:
            return
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, 'w', encoding='utf-8') as f:
        f.write(new_content)


def main():
    # 1. The character, class and item IDs (build.asm includes them globally), and
    #    CSV-backed 1-to-1 data tables
    characters = read_csv_names('data/character/CharacterData.csv', multi_name_cols=3)
    write_ids('data/character/CharacterIDs.csv.asm', 'data/character/CharacterData.csv', 'character', characters, 1)
    write_ids('data/class/ClassIDs.csv.asm', 'data/class/ClassData.csv', 'class',
              read_csv_names('data/class/ClassData.csv'), 0)
    write_ids('data/item/ItemIDs.csv.asm', 'data/item/ItemData.csv', 'item',
              read_csv_names('data/item/ItemData.csv', multi_name_cols=2), 0)
    write_offset_asm(
        'data/offset/CharacterDataOffsets.csv.asm',
        'data/character/CharacterData.csv',
        [(n, f'aCharacterData.{n}CharacterDataEntry - aCharacterDataOffsets') for n in characters],
        start=1, ids=False,
    )

    for out_rel, src_rel, name_cols, data_sym, entry_suffix, off_sym, prefix, suffix in [
        ('data/offset/ClassDataOffsets.csv.asm', 'data/class/ClassData.csv', 1, 'aClassData', 'ClassDataEntry', 'aClassDataOffsets', '', ''),
        ('data/offset/ItemDataOffsets.csv.asm', 'data/item/ItemData.csv', 2, 'aItemData', 'ItemDataEntry', 'aItemDataOffsets', '', ''),
        ('data/offset/ChildrenDataOffsets.csv.asm', 'data/character/ChildrenData.csv', 1, 'aChildrenData', 'ChildrenDataEntry', 'aChildrenDataOffsets', '', ''),
        ('data/offset/HolyBloodDataOffsets.csv.asm', 'data/character/HolyBloodData.csv', 1, 'aHolyBloodData', 'HolyBloodDataEntry', 'aHolyBloodGrowthBoostsOffsets', '', ''),
        ('data/offset/MovementCostOffsets.csv.asm', 'data/terrain/MovementCost.csv', 1, 'aMovementCost', 'MovementCostEntry', 'aMovementCostOffsets', '', ''),
        ('data/offset/TerrainAvoidOffsets.csv.asm', 'data/terrain/TerrainAvoid.csv', 1, 'aTerrainAvoid', 'TerrainAvoidEntry', 'aTerrainAvoidOffsets', 'TerrainAvoid', ''),
    ]:
        entries = []
        for n in read_csv_names(src_rel, multi_name_cols=name_cols):
            sym_name = prefix + n + suffix
            entries.append((sym_name, f'{data_sym}.{n}{entry_suffix} - {off_sym}'))
        write_offset_asm(out_rel, src_rel, entries, start=0,
                         field='ChildrenDataOffset' if src_rel == 'data/character/ChildrenData.csv' else 'Offset',
                         ids=src_rel not in ('data/class/ClassData.csv', 'data/item/ItemData.csv'))

    # 2. Gen1 + Gen2 love tables
    for kind, suffix, gen1_csv, gen2_csv, gen1_sym, gen2_sym, off_sym in [
        ('LoveBase', 'LoveBase', 'data/character/Gen1LoveBases.csv', 'data/character/Gen2LoveBases.csv',
         'aGen1LoveBases', 'aGen2LoveBases', 'aLoveBaseOffsets'),
        ('LoveGrowth', 'LoveGrowth', 'data/character/Gen1LoveGrowths.csv', 'data/character/Gen2LoveGrowths.csv',
         'aGen1LoveGrowths', 'aGen2LoveGrowths', 'aLoveGrowthOffsets'),
    ]:
        g1 = [(f'{n}{suffix}', f'{gen1_sym}.{n}Gen1{kind}sEntry - {off_sym}') for n in read_csv_names(gen1_csv)]
        g2 = [(f'{n}{suffix}', f'{gen2_sym}.{n}Gen2{kind}sEntry - size(structGen1LoveEntry) - {off_sym}') for n in read_csv_names(gen2_csv)]
        write_offset_asm(f'data/offset/{kind}Offsets.csv.asm', f'{gen1_csv} + {gen2_csv}', g1 + g2, start=0)

    # 3. ClassMapSpriteAssignmentOffsets
    sprite_labels = read_sprite_assignment_labels('data/class/ClassMapSpriteAssignment.asm')
    write_offset_asm(
        'data/offset/ClassMapSpriteAssignmentOffsets.csv.asm',
        'data/class/ClassMapSpriteAssignment.asm',
        [(cls_name, f'{full_label} - aClassMapSpriteAssignmentOffsets') for full_label, cls_name in sprite_labels],
        start=0, field='MapSpriteOffset',
    )

    # 4. 1-to-1 menutext tables
    for out_rel, txt_rel, data_sym, off_sym, sym_suffix in [
        ('data/offset/CastleNameOffsets.csv.asm', 'text/menutext/CastleNames.asm', 'aCastleNames', 'aCastleNameOffsets', 'Name'),
        ('data/offset/FactionNameOffsets.csv.asm', 'text/menutext/FactionNames.asm', 'aFactionNames', 'aFactionNameOffsets', ''),
        ('data/offset/TerrainNameOffsets.csv.asm', 'text/menutext/TerrainNames.asm', 'aTerrainNames', 'aTerrainNameOffsets', 'Name'),
    ]:
        labels = read_menutext_labels(txt_rel)
        write_offset_asm(
            out_rel,
            txt_rel,
            [(f'{lbl}{sym_suffix}', f'{data_sym}.{lbl} - {off_sym}') for lbl in labels],
            start=0,
        )


if __name__ == '__main__':
    main()
