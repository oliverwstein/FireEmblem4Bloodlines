"""FE4 struct constants, battle round decoder, and unit RAM helpers."""
from dataclasses import dataclass
import os
import re
from typing import List, Optional

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def parse_header_constants(*rel_paths):
    """Parse `Name = value` constants (including `bits($XXXX)` and `$XX`) from include/*.h."""
    consts = {}
    for rel in rel_paths:
        path = os.path.join(ROOT, rel)
        if not os.path.exists(path):
            continue
        with open(path, encoding='utf-8') as f:
            for line in f:
                code = line.split(';', 1)[0].strip()
                m = re.match(r'^([A-Za-z_]\w*)\s*=\s*(.+)$', code)
                if not m:
                    continue
                name, expr = m.group(1), m.group(2).strip()
                if expr.startswith('bits(') and expr.endswith(')'):
                    expr = expr[5:-1].strip()
                if expr.startswith('$'):
                    try:
                        consts[name] = int(expr[1:], 16)
                    except ValueError:
                        pass
                elif expr.isdigit():
                    consts[name] = int(expr)
                elif expr in consts:
                    consts[name] = consts[expr]
    return consts


SKILLS = parse_header_constants('include/Skills.h')
BATTLE = parse_header_constants('include/Battle.h')
ITEMS = parse_header_constants('include/Items.h')
CHARACTERS = parse_header_constants('include/Characters.h')
CLASSES = parse_header_constants('include/Classes.h')


@dataclass
class BattleRoundEntry:
    kind: str  # 'strike', 'pavise', 'skill', 'arena_end', 'battle_end'
    raw: int
    attacker_side: Optional[int] = None  # 0 = Unit1 (player/ally), 1 = Unit2 (enemy/neutral)
    damage: int = 0
    is_miss: bool = False
    is_crit: bool = False
    is_fatal: bool = False
    is_staff_or_dance: bool = False
    skill_id: Optional[int] = None


def decode_battle_rounds(raw_bytes: bytes) -> List[BattleRoundEntry]:
    """Decode `aBattleRoundsData` ($7E/4F81: 4-byte header + 2-byte entries)."""
    if len(raw_bytes) < 4:
        return []
    count = raw_bytes[0]
    entries = []
    for i in range(count):
        off = 4 + i * 2
        if off + 2 > len(raw_bytes):
            break
        lo = raw_bytes[off]
        hi = raw_bytes[off + 1]
        word = lo | (hi << 8)
        if word == 0xFFFF:
            entries.append(BattleRoundEntry(kind='battle_end', raw=word))
            break
        if word == 0xFEFF:
            entries.append(BattleRoundEntry(kind='arena_end', raw=word))
            continue
        if word == 0x02FE:
            entries.append(BattleRoundEntry(kind='pavise', raw=word, skill_id=SKILLS.get('SkillIDPavise', 2)))
            continue
        if lo == 0xFE:
            entries.append(BattleRoundEntry(kind='skill', raw=word, skill_id=hi))
            continue
        entries.append(BattleRoundEntry(
            kind='strike',
            raw=word,
            attacker_side=(lo & 0x01),
            is_staff_or_dance=bool(lo & 0x02),
            is_crit=bool(lo & 0x04),
            is_miss=bool(lo & 0x08),
            is_fatal=bool(lo & 0x10),
            damage=hi,
        ))
    return entries


# structCharacterDataRAM field offsets (include/Characters.h):
#   $00: Type (byte)
#   $01: PersonalData (long)
#   $04: ExtendedPersonalData (long)
#   $07: ConstantData (long)
#   $0A: EnemyROMData (long)
#   $0D: InventoryData (long)
#   $10: LoverData (long)
CHAR_RAM_TYPE = 0x00
CHAR_RAM_PERSONAL = 0x01
CHAR_RAM_EXTENDED = 0x04
CHAR_RAM_CONSTANT = 0x07
CHAR_RAM_ENEMY_ROM = 0x0A
CHAR_RAM_INVENTORY = 0x0D
CHAR_RAM_LOVER = 0x10

# structPersonalCharacterDataRAM field offsets:
PERS_UNIT_STATES = 0x00
PERS_LOVE_DATA_ID = 0x02
PERS_LOVER_GEN_ID = 0x03
PERS_DEPLOYMENT_OFFSET = 0x04
PERS_RESIDING_CASTLE = 0x05
PERS_FACTION_SLOT = 0x06
PERS_AI = 0x07
PERS_STATUS = 0x08
PERS_CANTO_MOV = 0x09
PERS_RING_BONUS = 0x0A
PERS_WEAPON_BONUS = 0x0B
PERS_STATUS_DUR = 0x0C
PERS_CURRENT_HP = 0x0D
PERS_CLASS_MONEY = 0x0E

# structExtendedCharacterDataRAM field offsets:
EXT_HP = 0x00
EXT_STR = 0x01
EXT_MAG = 0x02
EXT_SKL = 0x03
EXT_SPD = 0x04
EXT_DEF = 0x05
EXT_RES = 0x06
EXT_LUK = 0x07
EXT_CLASS = 0x08
EXT_LEVEL = 0x09
EXT_EXP = 0x0A
EXT_LEADERSHIP = 0x0B
EXT_MONEY = 0x0C  # word
EXT_TALK_TARGET = 0x0E

# structCharacterConstantData field offsets:
CONST_CHAR_ID = 0x00
CONST_SKILLS1 = 0x0F
CONST_SKILLS2 = 0x10
CONST_SKILLS3 = 0x11
CONST_HOLY_BLOOD1 = 0x12
CONST_HOLY_BLOOD2 = 0x14
