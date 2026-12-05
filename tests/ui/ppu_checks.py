"""Automated PPU hardware invariant checks on captured VRAM, CGRAM, OAM, and registers."""
import collections
import os
import re
import struct
from typing import Iterable, Optional, Set, Tuple

from tests.harness.labels import cpu_to_rom_offset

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


_HDMA_MODE_UNIT_SIZES = {0: 1, 1: 2, 2: 2, 3: 4, 4: 4, 5: 4, 6: 2, 7: 4}


def _is_wram(bank: int, offset: int) -> bool:
    return bank in (0x7E, 0x7F) or ((bank <= 0x3F or 0x80 <= bank <= 0xBF) and offset < 0x2000)


def parse_active_hdma_channels(hdma_wram: bytes) -> list:
    """Parse active channels from `aHDMASystem` WRAM dump ($0015E7, 0xA8 bytes)."""
    channels = []
    if len(hdma_wram) < 0xA8:
        return channels
    for ch in range(8):
        type_off = struct.unpack_from('<H', hdma_wram, 0x08 + ch * 2)[0]
        if type_off == 0:
            continue
        type_bank = struct.unpack_from('<H', hdma_wram, 0x18 + ch * 2)[0]
        table_off = struct.unpack_from('<H', hdma_wram, 0x78 + ch * 2)[0]
        table_bank = hdma_wram[0x88 + ch * 2]
        bbad = hdma_wram[0x89 + ch * 2]
        dmap = hdma_wram[0x98 + ch * 2]
        ibank = hdma_wram[0x99 + ch * 2]
        channels.append({
            'ch': ch,
            'type_bank': type_bank,
            'type_off': type_off,
            'table_bank': table_bank,
            'table_off': table_off,
            'bbad': bbad,
            'dmap': dmap,
            'ibank': ibank,
        })
    return channels


def check_hdma_channels_valid(hdma_wram: bytes, rom_bytes: bytes) -> Optional[str]:
    """Validate all active ROM-backed HDMA channel tables in `aHDMASystem`."""
    for info in parse_active_hdma_channels(hdma_wram):
        ch = info['ch']
        bank = info['table_bank']
        offset = info['table_off']
        bbad = info['bbad']
        dmap = info['dmap']
        if _is_wram(bank, offset):
            continue  # built at run time; nothing in the ROM to check

        try:
            pos = cpu_to_rom_offset((bank << 16) | offset, len(rom_bytes))
        except ValueError:
            pos = None
        if pos is None or pos >= len(rom_bytes):
            return f'CH{ch} ($21{bbad:02X}): invalid ROM table address ${bank:02X}/{offset:04X}'

        is_indirect = bool(dmap & 0x40)
        unit_size = 2 if is_indirect else _HDMA_MODE_UNIT_SIZES[dmap & 0x07]
        total_lines = 0

        while True:
            if pos >= len(rom_bytes):
                return f'CH{ch} ($21{bbad:02X}): HDMA table ${bank:02X}/{offset:04X} ran past EOF'
            count = rom_bytes[pos]
            if count == 0:
                break
            if count == 0x80:
                return f'CH{ch} ($21{bbad:02X}): invalid repeat-0 byte $80 in ${bank:02X}/{offset:04X}'
            is_repeat = bool(count & 0x80)
            lines = count & 0x7F
            if bbad in (0x07, 0x08, 0x23) and is_repeat:
                return (
                    f'CH{ch} ($21{bbad:02X}): unexpected repeat-mode count ${count:02X} '
                    f'in ${bank:02X}/{offset:04X} (misaligned table pointer?)'
                )
            total_lines += lines
            if total_lines > 262:
                return (
                    f'CH{ch} ($21{bbad:02X}): HDMA table ${bank:02X}/{offset:04X} '
                    f'exceeded 262 scanlines ({total_lines})'
                )
            pos += 1 + (2 if is_indirect else unit_size * (lines if is_repeat else 1))

        if total_lines == 0:
            return f'CH{ch} ($21{bbad:02X}): empty HDMA table at ${bank:02X}/{offset:04X}'
    return None


def check_no_duplicate_vwf_tiles(vram: bytes, regs: dict) -> Optional[str]:
    """Detect non-blank VWF tiles appearing at multiple BG3 positions (slot collision)."""
    vwf = vwf_allocated_tiles()
    chr_base = (regs['BG34NBA'] & 0x0F) * 0x2000
    ents = bg3_tilemap_entries(vram, regs)
    positions = collections.defaultdict(list)
    for idx, e in enumerate(ents):
        t = e & 0x3FF
        if t in vwf:
            pix = vram[chr_base + t * 16:chr_base + (t + 1) * 16]
            if any(pix):
                positions[t].append((idx % 32, idx // 32))
    dups = {t: pos for t, pos in positions.items() if len(pos) > 1}
    if dups:
        sample = list(dups.items())[:8]
        return f'Duplicate non-blank VWF tile(s) on BG3 (slot collision): {sample}'
    return None
