"""BG3 VWF menu text slots of the localized builds, from engine/localization/vwf_slots.asm."""
import functools
import os
import re
from typing import Dict, FrozenSet, List, Tuple

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
VWF_SLOTS_ASM = os.path.join(ROOT, 'engine', 'localization', 'vwf_slots.asm')

# aVWFFooSlots ; 3 slots of 6 tiles by 2
#   .word 208, 80, 656
_SLOT_TABLE = re.compile(r'(aVWF\w+)\s*;\s*\d+\s+slots?\s+of\s+(\d+)\s+tiles?\s+by\s+2\s*\n\s*\.word\s+([^\n]+)')


@functools.lru_cache(maxsize=None)
def slot_defs() -> Dict[str, Tuple[int, List[int]]]:
    """{slot table: (width in tiles, [first BG3 tile of each slot])}; {} without vwf_slots.asm."""
    if not os.path.isfile(VWF_SLOTS_ASM):
        return {}
    with open(VWF_SLOTS_ASM, encoding='utf-8') as f:
        text = f.read()
    return {
        m.group(1): (int(m.group(2)), [int(t.strip()) for t in m.group(3).split(',') if t.strip().isdigit()])
        for m in _SLOT_TABLE.finditer(text)
    }


def slot_tiles(width: int, base: int) -> range:
    """A slot's tiles: W top tiles, then W bottom tiles."""
    return range(base, base + 2 * width)


@functools.lru_cache(maxsize=None)
def allocated_tiles() -> FrozenSet[int]:
    """Every BG3 tile some VWF slot uses."""
    return frozenset(t for width, bases in slot_defs().values() for b in bases for t in slot_tiles(width, b))
