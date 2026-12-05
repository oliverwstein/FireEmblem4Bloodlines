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

    # Same-bank .word literals that match a label but are not pointers: (file, value) -> why.
    RAW_POINTER_ALLOWED = {
        ('engine/events/event_scripts.asm', 0xA107): 'aEventSimpleMapMenuFrameTiles: tilemap entry',
        ('engine/save/jugdral_history.asm', 0xD9F2): 'save menu tilemap entry',
        ('engine/save/jugdral_history.asm', 0xD9FA): 'save menu tilemap entry',
        ('engine/save/jugdral_history.asm', 0xD9C5): 'save menu tilemap entry',
        ('engine/menus/status_screen.asm', 0xE512): 'status screen COLDATA gradient',
        ('engine/demo/opening.asm', 0x8008): 'aDemoScene08Sprites: map sprite + flags',
    }

    def test_same_bank_raw_pointers_in_data_tables(self):
        """A `.word $XXXX` equal to a label in the same bank is a raw pointer that breaks when code moves."""
        labels_path = os.path.join(ROOT, 'labels.txt')
        if not os.path.exists(labels_path):
            self.skipTest('labels.txt not present')
        # A raw pointer holds either a label's address in this build or (copied from the
        # disassembly) its original address, as in the `rlFoo ; BB/AAAA` comments.
        by_addr = {}
        for name, addr in load_labels(labels_path).items():
            if ':' not in name and 0x800000 <= addr <= 0xBFFFFF:
                by_addr.setdefault(addr, []).append(name)
        addr_comment = re.compile(r';\s*([0-9A-Fa-f]{2})/[0-9A-Fa-f]{4}\b')
        label_comment = re.compile(r'^\s*((?:rl|rs|a|proc)\w+)\s*;\s*([0-9A-Fa-f]{2})/([0-9A-Fa-f]{4})\b', re.M)
        engine_files = sorted(glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True))
        for path in engine_files:
            with open(path, encoding='utf-8', errors='replace') as f:
                for lm in label_comment.finditer(f.read()):
                    addr = ((int(lm.group(2), 16) | 0x80) << 16) | int(lm.group(3), 16)
                    by_addr.setdefault(addr, []).append(lm.group(1))

        word_line = re.compile(r'^\s*\.(?:word|addr)\s+(.+)$')
        literal = re.compile(r'\$([89A-Fa-f][0-9A-Fa-f]{3})')
        suspicious = []
        for path in engine_files:
            rel = os.path.relpath(path, ROOT).replace(os.sep, '/')
            bank = None
            with open(path, encoding='utf-8', errors='replace') as f:
                for lineno, line in enumerate(f, 1):
                    cm = addr_comment.search(line)
                    if cm:
                        bank = int(cm.group(1), 16) | 0x80
                    m = word_line.match(line.split(';', 1)[0])
                    if not m or bank is None:
                        continue
                    for tok in m.group(1).split(','):
                        lm = literal.fullmatch(tok.strip())
                        if not lm:
                            continue
                        val = int(lm.group(1), 16)
                        # $8000 is every bank's first byte (and a common bit/sentinel).
                        if val == 0x8000 or (rel, val) in self.RAW_POINTER_ALLOWED:
                            continue
                        names = by_addr.get((bank << 16) | val)
                        if names:
                            suspicious.append(f'{rel}:{lineno}: ${val:04X} = {bank:02X}/{val:04X} {names[0]}')
        self.assertEqual(suspicious, [], msg='Raw same-bank pointer literal(s); use <>Label instead:\n' + '\n'.join(suspicious))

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

    def test_vwf_slot_disjointness_and_coresident_procs(self):
        # 1. Parse engine/localization/vwf_slots.asm -> {slot_name: (width, [base_tiles])}
        slots_path = os.path.join(ROOT, 'engine', 'localization', 'vwf_slots.asm')
        with open(slots_path, encoding='utf-8') as f:
            slots_asm = f.read()
        slot_defs = {}
        for m in re.finditer(r'(aVWF\w+)\s*;\s*\d+\s+slots?\s+of\s+(\d+)\s+tiles?\s+by\s+2\s*\n\s*\.word\s+([^\n]+)', slots_asm):
            slot_defs[m.group(1)] = (int(m.group(2)), [int(x.strip()) for x in m.group(3).split(',') if x.strip().isdigit()])

        def _slot_tiles(name, indices=None):
            w, bases = slot_defs[name]
            out = set()
            for idx, b in enumerate(bases):
                if indices is None or idx in indices:
                    out.update(range(b, b + 2 * w))
            return out

        # 2. Check intra-screen disjointness and RESERVE_FROM disjointness in tools/vwf_slots.py
        import importlib.util
        spec = importlib.util.spec_from_file_location('vwf_slots_tool', os.path.join(ROOT, 'tools', 'vwf_slots.py'))
        vwf_mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(vwf_mod)

        for screen_name, info in vwf_mod.SCREENS.items():
            screen_slots = info[4]
            used = {}
            for entry in screen_slots:
                sname = entry[0]
                if sname not in slot_defs:
                    continue
                for t in _slot_tiles(sname):
                    if t in used:
                        self.fail(f'{screen_name}: VWF tile {t} shared between {used[t]} and {sname}')
                    used[t] = sname

        for grp, reserves in vwf_mod.RESERVE_FROM.items():
            grp_slots = [entry[0] for entry in vwf_mod.SCREENS[grp][4] if entry[0] in slot_defs]
            grp_tiles = set().union(*(_slot_tiles(s) for s in grp_slots)) if grp_slots else set()
            for other_grp, other_slots in reserves:
                for osname in other_slots:
                    if osname not in slot_defs:
                        continue
                    ov = grp_tiles & _slot_tiles(osname)
                    self.assertEqual(ov, set(), f'RESERVE_FROM {grp} vs {other_grp}.{osname} overlaps on tiles {sorted(ov)[:8]}')

        # 3. Parse vwf_menu_text.asm wrappers and proc call graph for co-resident parent->child overlaps
        vwf_text_path = os.path.join(ROOT, 'engine', 'localization', 'vwf_menu_text.asm')
        with open(vwf_text_path, encoding='utf-8') as f:
            vwf_asm = f.read()
        vwf_fn_slots = {}
        item_use_override = None
        for block in re.split(r'(?=^\s{6}rlVWF\w+\b)', vwf_asm, flags=re.M):
            m = re.match(r'^\s{6}(rlVWF\w+)\b', block)
            if not m:
                continue
            fn = m.group(1)
            if fn == 'rlVWFDrawMapMenuOption' and 'cmp #<>procItemUseMenu' in block and '_ItemUseMenu' in block:
                head, tail = block.split('_ItemUseMenu', 1)
                head_refs = [(rm.group(1), int(rm.group(2)) if rm.group(2) else None)
                             for rm in re.finditer(r'\b(aVWF\w+)(?:\s*\+\s*(\d+))?', head) if rm.group(1) in slot_defs]
                tail_refs = [(rm.group(1), int(rm.group(2)) if rm.group(2) else None)
                             for rm in re.finditer(r'\b(aVWF\w+)(?:\s*\+\s*(\d+))?', tail) if rm.group(1) in slot_defs]
                if head_refs:
                    vwf_fn_slots[fn] = head_refs
                if tail_refs:
                    item_use_override = tail_refs
            else:
                refs = [(rm.group(1), int(rm.group(2)) if rm.group(2) else None)
                        for rm in re.finditer(r'\b(aVWF\w+)(?:\s*\+\s*(\d+))?', block) if rm.group(1) in slot_defs]
                if refs:
                    vwf_fn_slots[fn] = refs

        routines, procs = {}, {}
        for path in sorted(glob.glob(os.path.join(ROOT, 'engine', '**', '*.asm'), recursive=True)):
            rel = os.path.relpath(path, ROOT).replace(os.sep, '/')
            if rel.startswith('engine/localization/'):
                continue
            with open(path, encoding='utf-8', errors='replace') as f:
                text = f.read()
            for pm in re.finditer(r'^\s{6}(proc\w+)\b.*?\n\s*\.structProcInfo\s+"[^"]+",\s*(\w+),\s*(\w+),\s*(\w+)', text, flags=re.M):
                procs[pm.group(1)] = (rel, pm.group(2), pm.group(3), pm.group(4))
            for part in re.split(r'(?=^\s{6}(?:rl|rs|aProc)\w+\b)', text, flags=re.M):
                rm = re.match(r'^\s{6}((?:rl|rs|aProc)\w+)\b', part)
                if rm:
                    routines[rm.group(1)] = (rel, part)

        def _proc_reach(proc_name):
            if proc_name not in procs:
                return set(), set()
            pfile, init, oncycle, code = procs[proc_name]
            allowed_files = {pfile, 'engine/menus/map_menu.asm'}
            seen, queue, vwfs, spawns = set(), [init, oncycle, code], set(), set()
            while queue:
                cur = queue.pop()
                if cur in seen or cur not in routines:
                    continue
                seen.add(cur)
                rfile, body = routines[cur]
                if rfile not in allowed_files:
                    continue
                callees = set(re.findall(r'\b(?:jsl|jsr|jml|PROC_CALL|PROC_SET_ONCYCLE)\s+(\w+)', body))
                for hm in re.finditer(r'#<>(\w+)\s*\n\s*sta\s+aProcSystem\.aHeaderOnCycle', body):
                    callees.add(hm.group(1))
                vwfs |= {c for c in callees if c in vwf_fn_slots}
                for sm in re.finditer(r'#<>(proc\w+)', body):
                    before = body[max(0, sm.start() - 200):sm.start()]
                    after = body[sm.start():sm.start() + 200]
                    if 'rlProcEngineCreateProc' in after and not any(
                        k in before for k in ('rlProcEngineFreeProc', 'rlCloseMapMenuFromProc', 'PROC_END')
                    ):
                        spawns.add(sm.group(1))
                for c in callees:
                    if c not in seen and c in routines and routines[c][0] in allowed_files:
                        cm = re.search(rf'\b(?:jsl|jsr|jml)\s+{re.escape(c)}\b', body)
                        if cm:
                            bef = body[max(0, cm.start() - 160):cm.start()]
                            if any(k in bef for k in ('rlProcEngineFreeProc', 'rlCloseMapMenuFromProc')):
                                continue
                        queue.append(c)
            return vwfs, spawns

        def _tiles_for(proc_name, vwf_fns):
            out = set()
            for fn in vwf_fns:
                refs = item_use_override if (proc_name == 'procItemUseMenu' and fn == 'rlVWFDrawMapMenuOption' and item_use_override) else vwf_fn_slots.get(fn, [])
                for sname, off in refs:
                    if fn == 'rlVWFDrawMapSubmenuLine':
                        idxs = {0, 1, 2, 3}
                    elif fn == 'rlVWFDrawMapSubmenuLine2':
                        idxs = {4, 5, 6, 7}
                    elif off is not None and off % 2 == 0:
                        idxs = {off // 2}
                    else:
                        idxs = None
                    out |= _slot_tiles(sname, idxs)
            return out

        overlaps = []
        for pname in sorted(procs):
            pv, ps = _proc_reach(pname)
            if not pv or not ps:
                continue
            pt = _tiles_for(pname, pv)
            for cname in sorted(ps):
                if cname == pname:
                    continue
                cv, _ = _proc_reach(cname)
                if not cv:
                    continue
                ov = pt & _tiles_for(cname, cv)
                if ov:
                    overlaps.append(f'{pname} -> {cname}: {len(ov)} tiles ({sorted(ov)[:6]})')
        self.assertEqual(overlaps, [], msg=f'Co-resident proc VWF slot overlaps: {overlaps}')


if __name__ == '__main__':
    unittest.main()
