"""Label parser and SNES address mapping helpers for FE4Disassembly / Bloodlines."""
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def default_rom_path(lang='eng'):
    if lang == 'jpn':
        return os.path.join(ROOT, 'FE4Disassembly.sfc')
    return os.path.join(ROOT, f'FE4Disassembly_{lang}.sfc')


def rom_under_test():
    """The ROM the Mesen and ROM-reading tests run against: $FE4_TEST_ROM (set by
    `build.py test --lang LANG`), else the eng build."""
    return os.environ.get('FE4_TEST_ROM') or default_rom_path('eng')


def rom_is_localized(rom_path):
    """True for a FE4Disassembly_<lang>.sfc build (VWF English menus), False for jpn."""
    return re.match(r'FE4Disassembly_\w+\.sfc$', os.path.basename(rom_path)) is not None


def labels_path_for_rom(rom_path):
    base = os.path.basename(rom_path)
    m = re.match(r'FE4Disassembly_(\w+)\.sfc$', base)
    if m:
        return os.path.join(ROOT, '.build', m.group(1), 'labels.txt')
    return os.path.join(ROOT, 'labels.txt')


def load_labels(path_or_rom=None):
    """Return {label_name: cpu_address} from a VICE labels.txt file."""
    if path_or_rom is None:
        path = os.path.join(ROOT, '.build', 'eng', 'labels.txt')
        if not os.path.exists(path):
            path = os.path.join(ROOT, 'labels.txt')
    elif path_or_rom.endswith('.sfc'):
        path = labels_path_for_rom(path_or_rom)
    else:
        path = path_or_rom
    if not os.path.exists(path):
        raise FileNotFoundError(f'Missing labels file: {path}')
    labels = {}
    with open(path, encoding='utf-8') as f:
        for line in f:
            parts = line.split()
            if len(parts) == 3 and parts[0] == 'al':
                name = parts[2].lstrip('.')
                labels.setdefault(name, int(parts[1], 16))
    return labels


def cpu_to_wram(addr):
    """Map a 24-bit CPU address ($0000-$1FFF or $7E0000-$7FFFFF) to a 0x00000-0x1FFFF WRAM offset."""
    if 0x7E0000 <= addr <= 0x7FFFFF:
        return addr - 0x7E0000
    if 0x0000 <= addr <= 0x1FFF:
        return addr
    if 0x800000 <= addr <= 0xBF1FFF and (addr & 0xFFFF) < 0x2000:
        return addr & 0x1FFF
    raise ValueError(f'Address ${addr:06X} is not in WRAM')


def cpu_to_rom_offset(addr, rom_size=0x800000):
    """Map a 24-bit CPU address to a ROM file offset (HiROM / ExHiROM)."""
    bank = (addr >> 16) & 0xFF
    off = addr & 0xFFFF
    if 0xC0 <= bank <= 0xFF:
        return addr & 0x3FFFFF
    if 0x80 <= bank <= 0xBF and off >= 0x8000:
        return addr & 0x3FFFFF
    if rom_size > 0x400000:
        if 0x40 <= bank <= 0x7D:
            return 0x400000 + (addr & 0x3FFFFF)
        if 0x00 <= bank <= 0x3F and off >= 0x8000:
            return 0x400000 + (addr & 0x3FFFFF)
    raise ValueError(f'Address ${addr:06X} is not mapped to ROM (size={rom_size:#x})')
