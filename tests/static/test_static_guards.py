"""Layer 0 static guards: bank headroom, WRAM layout, VWF slot widths, and raw pointers."""
import glob
import os
import re
import subprocess
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tests.harness.labels import load_labels  # noqa: E402


def _parse_slot_widths():
    """Return {slot_table_name: width_in_tiles} from engine/localization/vwf_slots.asm."""
    widths = {}
    path = os.path.join(ROOT, 'engine', 'localization', 'vwf_slots.asm')
    with open(path, encoding='utf-8') as f:
        for line in f:
            m = re.match(r'^\s*(aVWF\w+)Width\s*=\s*(\d+)', line)
            if m:
                widths[m.group(1)] = int(m.group(2))
    return widths


def _parse_eng_string_widths():
    """Return {constant_name: tile_width} from .build/eng/text/menutext/strings/*.asm."""
    out = {}
    pattern = os.path.join(ROOT, '.build', 'eng', 'text', 'menutext', 'strings', '*.asm')
    for path in sorted(glob.glob(pattern)):
        with open(path, encoding='utf-8') as f:
            for line in f:
                m = re.match(r'^\s*(str\w+)\s*=\s*x"([0-9A-Fa-f]{4})[0-9A-Fa-f]*"', line)
                if m:
                    name = m.group(1)
                    hdr = int(m.group(2), 16)
                    # Big-endian in hex string: byte 0 = $F0..$FF, byte 1 = width in tiles.
                    width = hdr & 0xFF
                    out[name] = width
    return out


class TestStaticGuards(unittest.TestCase):
    def test_bank_headroom(self):
        res = subprocess.run(
            [sys.executable, os.path.join(ROOT, 'tools', 'check_bank_space.py'), '--lang', 'eng'],
            cwd=ROOT,
            capture_output=True,
            text=True,
        )
        self.assertEqual(res.returncode, 0, msg=res.stdout + res.stderr)

    def test_wram_layout(self):
        res = subprocess.run(
            [sys.executable, os.path.join(ROOT, 'tools', 'check_wram.py')],
            cwd=ROOT,
            capture_output=True,
            text=True,
        )
        self.assertEqual(res.returncode, 0, msg=res.stdout + res.stderr)

    def test_vwf_too_wide(self):
        too_wide = os.path.join(ROOT, '.build', 'eng', 'text', 'menutext', 'too_wide.txt')
        if os.path.exists(too_wide):
            content = open(too_wide, encoding='utf-8').read().strip()
            self.assertEqual(content, '', msg=f'VWF strings exceed field width:\n{content}')

    def test_vwf_string_slots_fit(self):
        eng_strings_dir = os.path.join(ROOT, '.build', 'eng', 'text', 'menutext', 'strings')
        if not os.path.isdir(eng_strings_dir):
            self.skipTest('English build artifacts not present (.build/eng/)')

        slot_widths = _parse_slot_widths()
        str_widths = _parse_eng_string_widths()

        # Critical fixed-slot associations (prevents silent VWFDrawMenuText skips).
        checks = [
            ('strBattleForecastDmgLabel', 'aVWFMapForecastLabelSlots'),
            ('strBattleForecastHitLabel', 'aVWFMapForecastLabelSlots'),
            ('strBattleForecastCritLabel', 'aVWFMapForecastLabelSlots'),
            ('strBattleForecastImmuneText', 'aVWFMapForecastStatusSlot'),
            ('strBattleForecastStatusHitText', 'aVWFMapForecastStatusSlot'),
            ('strStatusScreenAttackLabel', 'aVWFStatusLabelW6Slots'),
            ('strStatusScreenHitLabel', 'aVWFStatusLabelW6Slots'),
            ('strStatusScreenRangeLabel', 'aVWFStatusLabelW6Slots'),
            ('strStatusScreenCritLabel', 'aVWFStatusLabelW6Slots'),
        ]
        for str_name, slot_name in checks:
            if str_name in str_widths and slot_name in slot_widths:
                self.assertLessEqual(
                    str_widths[str_name],
                    slot_widths[slot_name],
                    msg=f'{str_name} ({str_widths[str_name]} tiles) exceeds {slot_name} ({slot_widths[slot_name]} tiles)',
                )

    def test_same_bank_raw_pointers_in_data_tables(self):
        labels_path = os.path.join(ROOT, 'labels.txt')
        if not os.path.exists(labels_path):
            self.skipTest('labels.txt not present')
        labels = load_labels(labels_path)
        by_addr = {}
        for name, addr in labels.items():
            if ':' not in name and 0x800000 <= addr <= 0xBFFFFF:
                by_addr.setdefault(addr & 0xFFFF, []).append(name)

        # Scan .word / .addr lines in engine/ for suspicious 4-digit ROM-range literals ($8000-$FFFF)
        # that are not documented constants (like $FFFF terminators or $E512 COLDATA).
        word_lit_re = re.compile(r'^\s*\.(?:word|addr)\s+\$([89A-Fa-f][0-9A-Fa-f]{3})\b')
        allowed_literals = {0xFFFF, 0xFEFF, 0xFFFE, 0x8000, 0xC000, 0xE512, 0x8001, 0x8002, 0x8004, 0x8008}
        suspicious = []
        for path in sorted(glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True)):
            rel = os.path.relpath(path, ROOT).replace(os.sep, '/')
            with open(path, encoding='utf-8') as f:
                for lineno, line in enumerate(f, 1):
                    code = line.split(';', 1)[0]
                    m = word_lit_re.match(code)
                    if m:
                        val = int(m.group(1), 16)
                        if val in allowed_literals:
                            continue
                        # Flag only if it's inside an HDMA / pointer / sprite table file or matches a routine/data label
                        if any(k.startswith(('rl', 'rs', 'a')) for k in by_addr.get(val, [])):
                            # Only check files we know hold pointer tables (avoid bitmask tables in data/ai).
                            if 'HDMA' in line or 'Pointer' in line or 'Table' in line:
                                suspicious.append(f'{rel}:{lineno}: ${val:04X}')
        self.assertEqual(suspicious, [], msg=f'Suspicious raw 16-bit pointer literals: {suspicious}')

    def test_no_near_pc_literal_hdma_or_oam_pointers(self):
        addr_comment = re.compile(r';\s*([0-9A-Fa-f]{2})/([89A-Fa-f][0-9A-Fa-f]{3})\b')
        imm_pat = re.compile(r'\b(ld[axy])\s+#\$([89A-Fa-f][0-9A-Fa-f]{3})\b')
        wram_setup_pat = re.compile(r'#\$7[EF]00|sta\s+\$CD|lda\s+#\$7[EF]\b')
        skip_vals = {0x8000, 0x8B88}

        hits = []
        for path in sorted(glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True)):
            rel = os.path.relpath(path, ROOT).replace(os.sep, '/')
            with open(path, encoding='utf-8', errors='replace') as f:
                lines = f.read().splitlines()
            cur_addr = None
            for i, line in enumerate(lines):
                cm = addr_comment.search(line)
                if cm:
                    cur_addr = int(cm.group(2), 16)
                code = line.split(';', 1)[0]
                m = imm_pat.search(code)
                if not m or cur_addr is None:
                    continue
                val = int(m.group(2), 16)
                if val >= 0xFC00 or val in skip_vals or (val & 0xFF) == 0:
                    continue
                if abs(val - cur_addr) > 0x200:
                    continue
                window = '\n'.join(lines[i:min(len(lines), i + 16)])
                if wram_setup_pat.search(window):
                    continue
                if 'sta aHDMASystem.aOffset' in window or 'jsl rlPushToOAMBuffer' in window:
                    hits.append(f'{rel}:{i + 1}: {code.strip()}')

        self.assertEqual(hits, [], msg=f'Near-PC literal HDMA/OAM pointer(s): {hits}')


if __name__ == '__main__':
    unittest.main()
