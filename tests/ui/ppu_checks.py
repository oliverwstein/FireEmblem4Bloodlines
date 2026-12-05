"""Automated PPU hardware invariant checks on captured VRAM, CGRAM, OAM, and registers."""
import collections
import os
import re
import struct
from typing import Iterable, Optional, Set, Tuple

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

_TEXT_ONLY_TILES: Optional[Set[int]] = None
_VWF_ALLOCATED_TILES: Optional[Set[int]] = None


def text_only_font_tiles() -> Set[int]:
    """Font tiles that only kana and kanji reach through the Japanese text lookup."""
    global _TEXT_ONLY_TILES
    if _TEXT_ONLY_TILES is not None:
        return _TEXT_ONLY_TILES

    labels = {}
    with open(os.path.join(ROOT, 'labels.txt'), encoding='utf-8') as f:
        for line in f:
            p = line.split()
            if len(p) == 3 and p[0] == 'al':
                labels[p[2].lstrip('.')] = int(p[1], 16)
    with open(os.path.join(ROOT, 'FE4Disassembly.sfc'), 'rb') as f:
        rom = f.read()
    base = labels['aMenuFontBankOffsets'] & 0x3FFFFF
    users = collections.defaultdict(set)
    with open(os.path.join(ROOT, 'include', 'MenuText.h'), encoding='utf-8') as f:
        h = f.read()
    for ch, a, b in re.findall(r'\.edef "((?:[^"]|"")*)",\s*\[\$([0-9A-F]{2}), \$([0-9A-F]{2})\]', h):
        lead, trail = int(a, 16), int(b, 16)
        if not 0x81 <= lead <= 0x83:
            continue
        w0 = struct.unpack_from('<H', rom, base + (lead - 0x81) * 2)[0]
        idx = trail - 0x40
        x = ((idx & ~7) * 2 + (idx & 7)) * 2 + w0
        for e in (struct.unpack_from('<H', rom, base + x)[0], struct.unpack_from('<H', rom, base + x + 16)[0]):
            if e != 0xFF:
                users[e & 0x3FF].add(ch)
    ko = labels['aMenuFontKanjiOverrides'] & 0x3FFFFF
    for i in range(15):
        _, t, b = struct.unpack_from('<HHH', rom, ko + i * 6)
        users[t & 0x3FF].add('kanji')
        users[b & 0x3FF].add('kanji')

    def _kana(c):
        if c == 'kanji':
            return True
        o = ord(c[0])
        return 0x3040 <= o <= 0x30FF or 0x4E00 <= o <= 0x9FFF

    _TEXT_ONLY_TILES = {t for t in range(384) if users[t] and all(_kana(c) for c in users[t])}
    return _TEXT_ONLY_TILES


def vwf_allocated_tiles() -> Set[int]:
    """Return all BG3 tile indices allocated to English VWF slots in vwf_slots.asm."""
    global _VWF_ALLOCATED_TILES
    if _VWF_ALLOCATED_TILES is not None:
        return _VWF_ALLOCATED_TILES
    allocated: Set[int] = set()
    path = os.path.join(ROOT, 'engine', 'localization', 'vwf_slots.asm')
    with open(path, encoding='utf-8') as f:
        text = f.read()
    for m in re.finditer(r';\s*\d+\s+slots?\s+of\s+(\d+)\s+tiles?\s+by\s+2\s*\n\s*\.word\s+([^\n]+)', text):
        width = int(m.group(1))
        for tok in m.group(2).split(','):
            tok = tok.strip()
            if tok.isdigit():
                base = int(tok)
                allocated.update(range(base, base + 2 * width))
    _VWF_ALLOCATED_TILES = allocated
    return _VWF_ALLOCATED_TILES


def bg3_tilemap_entries(vram: bytes, regs: dict) -> list:
    """Return list of 16-bit BG3 tilemap entries for visible page 0 (32x28)."""
    map_base = (regs['BG3SC'] >> 2) * 0x400
    ents = []
    for i in range(28 * 32):
        off = (map_base + i) * 2
        ents.append(vram[off] | (vram[off + 1] << 8))
    return ents


def check_bg_palette0_intact(cgram: bytes, ref_cgram: bytes, indices: Iterable[int] = range(8, 16)) -> Optional[str]:
    """Ensure protected BG palette 0 colors (menu window fill) were not overwritten."""
    diffs = []
    for idx in indices:
        off = idx * 2
        if cgram[off:off + 2] != ref_cgram[off:off + 2]:
            c_got = cgram[off] | (cgram[off + 1] << 8)
            c_ref = ref_cgram[off] | (ref_cgram[off + 1] << 8)
            diffs.append(f'color {idx}: ${c_got:04X} != ${c_ref:04X}')
    if diffs:
        return 'BG palette 0 overwritten: ' + ', '.join(diffs)
    return None


def check_no_japanese_bg3_tiles(vram: bytes, regs: dict, allow_tiles: Optional[Set[int]] = None) -> Optional[str]:
    """Detect unallocated kana/kanji-only font tiles in visible BG3 tilemap cells."""
    free = text_only_font_tiles() - vwf_allocated_tiles() - {0}
    if allow_tiles:
        free = free - allow_tiles
    ents = bg3_tilemap_entries(vram, regs)
    bad = sorted({e & 0x3FF for e in ents if (e & 0x3FF) in free})
    if bad:
        return f'Leftover Japanese-only BG3 font tile(s): {bad[:16]}'
    return None


def check_region_blanked(
    vram: bytes,
    regs: dict,
    col_start: int,
    col_end: int,
    row_start: int,
    row_end: int,
    blank_tiles: Set[int],
) -> Optional[str]:
    """Verify a rectangular BG3 tilemap region contains only blank/background tiles."""
    ents = bg3_tilemap_entries(vram, regs)
    dirty = []
    for r in range(row_start, row_end + 1):
        for c in range(col_start, col_end + 1):
            t = ents[r * 32 + c] & 0x3FF
            if t not in blank_tiles:
                dirty.append((c, r, t))
    if dirty:
        return f'Dirty BG3 cells in ({col_start}..{col_end}, {row_start}..{row_end}): {dirty[:12]}'
    return None


def check_oam_sprites_valid(oam: bytes, vram: bytes, min_visible: int = 1) -> Tuple[int, Optional[str]]:
    """Verify at least min_visible sprites are on-screen."""
    visible = 0
    for i in range(128):
        y = oam[i * 4 + 1]
        if y < 224:
            visible += 1
    if visible < min_visible:
        return visible, f'Expected >= {min_visible} visible OAM sprites, got {visible}'
    return visible, None
