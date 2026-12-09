"""Layer 1 data integrity suite: cross-table references, ranges, and ROM spot checks."""
import csv
import glob
import os
import re
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tests.harness.labels import cpu_to_rom_offset, rom_under_test, load_labels  # noqa: E402


def _read_csv_rows(rel_path):
    path = os.path.join(ROOT, rel_path)
    with open(path, encoding='utf-8') as f:
        reader = csv.reader(f)
        header = next(reader)
        rows = [r for r in reader if r and any(c.strip() for c in r)]
    return header, rows


def _parse_int(val: str) -> int:
    s = val.strip()
    if s.startswith('$'):
        return int(s[1:], 16)
    return int(s)


def _asm_labels(rel_path):
    path = os.path.join(ROOT, rel_path)
    labels = set()
    with open(path, encoding='utf-8') as f:
        for line in f:
            code = line.split(';', 1)[0].strip()
            if not code or code.startswith('.'):
                continue
            m = re.match(r'^([A-Za-z_]\w*)\b', code)
            if m:
                labels.add(m.group(1))
    return labels


class TestDataIntegrity(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.char_hdr, cls.char_rows = _read_csv_rows('data/character/CharacterData.csv')
        cls.char_names = {(r[0] or r[1] or r[2]).strip() for r in cls.char_rows}

        cls.class_hdr, cls.class_rows = _read_csv_rows('data/class/ClassData.csv')
        cls.class_names = {r[0].strip() for r in cls.class_rows}

        cls.item_hdr, cls.item_rows = _read_csv_rows('data/item/ItemData.csv')
        cls.item_names = {(r[0] or r[1]).strip() for r in cls.item_rows}

        _, cls.player_item_rows = _read_csv_rows('data/item/PlayerItemTable.csv')
        cls.player_items = {r[0].strip(): r[1].strip() for r in cls.player_item_rows}

    def test_character_data_references_and_bounds(self):
        idx = {name: i for i, name in enumerate(self.char_hdr)}
        char_name_labels = _asm_labels('text/menutext/CharacterNames.asm')
        eng_char_name_labels = _asm_labels('locales/eng/text/menutext/CharacterNames.asm')
        self.assertEqual(char_name_labels, eng_char_name_labels, 'CharacterNames label mismatch between jpn and eng')

        _, name_offset_rows = _read_csv_rows('data/character/CharacterNameOffsets.csv')
        valid_name_offsets = {r[0].strip() for r in name_offset_rows} | {f'{n}Name' for n in char_name_labels}

        for r in self.char_rows:
            cid = (r[0] or r[1] or r[2]).strip()
            utype = r[idx['Type']].strip()
            self.assertIn(utype, {'UnitTypeStatic', 'UnitTypeDynamic', 'UnitTypeHoly', 'UnitTypeEnemy'}, cid)

            cls_name = r[idx['Class']].strip()
            self.assertIn(cls_name, self.class_names, f'{cid}: unknown Class {cls_name!r}')

            cname = r[idx['CharacterName']].strip()
            self.assertIn(cname, valid_name_offsets, f'{cid}: unknown Name {cname!r}')

            for eq_col in ('Equipment1', 'Equipment2', 'UniqueEquipment', 'Drops'):
                eq = r[idx[eq_col]].strip()
                if not eq or eq in ('NoItem', 'None'):
                    continue
                if utype in ('UnitTypeEnemy', 'UnitTypeHoly'):
                    self.assertIn(eq, self.item_names | set(self.player_items), f'{cid}.{eq_col}: unknown {eq!r}')
                else:
                    self.assertIn(eq, self.player_items, f'{cid}.{eq_col}: unknown PlayerItem {eq!r}')

            if utype == 'UnitTypeStatic':
                hp = _parse_int(r[idx['HP']])
                if cid != 'AdultFinn':
                    self.assertTrue(0 < hp <= 80, f'{cid}: invalid static HP {hp}')
                else:
                    self.assertTrue(0 <= hp <= 80, f'{cid}: invalid static HP {hp}')
                for col in ('Strength', 'Magic', 'Skill', 'Speed', 'Defense', 'Resistance', 'Luck'):
                    val = _parse_int(r[idx[col]])
                    self.assertTrue(0 <= val <= 30, f'{cid}.{col}={val} out of range')

    def test_class_data_references_and_bounds(self):
        idx = {name: i for i, name in enumerate(self.class_hdr)}
        valid_ranks = {'WeaponRankA', 'WeaponRankB', 'WeaponRankC', 'WeaponRankNone'}
        rank_cols = [c for c in self.class_hdr if c.endswith('Rank')]

        with open(os.path.join(ROOT, 'data', 'class', 'ClassMapSpriteAssignment.asm'), encoding='utf-8') as f:
            sprite_asm_lower = f.read().lower()
        for r in self.class_rows:
            cls_name = r[0].strip()
            for col in rank_cols:
                self.assertIn(r[idx[col]].strip(), valid_ranks, f'{cls_name}.{col}')
            mov = _parse_int(r[idx['Movement']])
            self.assertTrue(0 <= mov <= 15, f'{cls_name}.Movement={mov}')
            if cls_name not in ('None', 'Dummy'):
                self.assertIn(cls_name.lower(), sprite_asm_lower, f'{cls_name} missing from ClassMapSpriteAssignment.asm')

    def test_item_data_references_and_bounds(self):
        idx = {name: i for i, name in enumerate(self.item_hdr)}
        for r in self.item_rows:
            iname = (r[0] or r[1]).strip()
            eq_type = r[idx['EquipmentType']].strip()
            self.assertIn(eq_type, {'EquipTypeWeapon', 'EquipTypeStaff', 'EquipTypeRing'}, iname)
            dur = _parse_int(r[idx['Durability']])
            self.assertTrue(0 <= dur <= 255, f'{iname}.Durability={dur}')
            if eq_type == 'EquipTypeWeapon':
                mn = _parse_int(r[idx['MinRange']])
                mx = _parse_int(r[idx['MaxRange']])
                min_lo = 0 if iname.startswith('Broken') else 1
                self.assertTrue(min_lo <= mn <= mx <= 15, f'{iname} range {mn}-{mx}')

        for pi, item_name in self.player_items.items():
            self.assertIn(item_name, self.item_names, f'PlayerItem {pi} -> unknown item {item_name!r}')

        _, broken_rows = _read_csv_rows('data/item/BrokenWeaponData.csv')
        for r in broken_rows:
            for col in r[1:]:
                self.assertIn(col.strip(), self.item_names, f'BrokenWeaponData unknown item {col!r}')

    def test_promotion_table(self):
        path = os.path.join(ROOT, 'data', 'character', 'PromotionTable.asm')
        with open(path, encoding='utf-8') as f:
            for line in f:
                code = line.split(';', 1)[0].strip()
                if not code:
                    continue
                m = re.match(r'^([A-Za-z_]\w*)\s+\.byte\s+(\S+)$', code)
                if m:
                    char_name, target = m.group(1), m.group(2)
                    self.assertIn(char_name, self.char_names, f'PromotionTable unknown character {char_name!r}')
                    if target != '$FF':
                        self.assertIn(target, self.class_names, f'PromotionTable {char_name} -> unknown class {target!r}')

    def test_love_and_children_tables(self):
        _, children = _read_csv_rows('data/character/ChildrenData.csv')
        for r in children:
            mother, son, daughter = r[0].strip(), r[1].strip(), r[2].strip()
            self.assertIn(mother, self.char_names)
            if son != 'None':
                self.assertIn(son, self.char_names)
            if daughter != 'None':
                self.assertIn(daughter, self.char_names)

        _, male_love = _read_csv_rows('data/character/MaleLoveDataIDs.csv')
        _, female_love = _read_csv_rows('data/character/FemaleLoveDataIDs.csv')
        for r in male_love + female_love:
            self.assertIn(r[1].strip(), self.char_names)

    def test_event_units(self):
        for path in sorted(glob.glob(os.path.join(ROOT, 'data', 'eventunit', '*.csv'))):
            rel = os.path.relpath(path, ROOT)
            hdr, rows = _read_csv_rows(rel)
            idx = {name: i for i, name in enumerate(hdr)}
            if 'CharacterID' not in idx:
                continue
            for r in rows:
                cid = r[idx['CharacterID']].strip()
                if cid == 'UNITEntryEnd':
                    continue
                self.assertIn(cid, self.char_names, f'{rel}: unknown CharacterID {cid!r}')
                x = _parse_int(r[idx['DestinationX']])
                y = _parse_int(r[idx['DestinationY']])
                self.assertTrue(0 <= x <= 63 and 0 <= y <= 63, f'{rel} {cid}: coords ({x},{y}) out of bounds')

    def test_compiled_rom_spot_checks(self):
        rom_path = rom_under_test()
        if not os.path.isfile(rom_path):
            self.skipTest(f'{os.path.basename(rom_path)} not built')
        labels = load_labels(rom_path)
        with open(rom_path, 'rb') as f:
            rom = f.read()

        # Verify Sigurd's compiled structStaticCharacterROMEntry matches CharacterData.csv:
        # $00 Type=0, $01 HP=35, $02 Str=4, $03 Mag=0, $04 Skl=4, $05 Spd=5, $06 Def=2, $07 Res=0, $08 Luk=7
        sigurd_off = cpu_to_rom_offset(labels['aCharacterData:SigurdCharacterDataEntry'], len(rom))
        self.assertEqual(rom[sigurd_off:sigurd_off + 9], bytes([0, 35, 4, 0, 4, 5, 2, 0, 7]))


if __name__ == '__main__':
    unittest.main()
