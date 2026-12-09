"""Layer 0 static guards: bank headroom, WRAM layout and VWF slot widths. (The raw
pointer checks moved to tools/check_raw_pointers.py, which build.py test runs.)"""
import glob
import os
import re
import subprocess
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tests.harness import vwf  # noqa: E402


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
            with open(too_wide, encoding='utf-8') as f:
                content = f.read().strip()
            self.assertEqual(content, '', msg=f'VWF strings exceed field width:\n{content}')

    def test_vwf_string_slots_fit(self):
        eng_strings_dir = os.path.join(ROOT, '.build', 'eng', 'text', 'menutext', 'strings')
        if not os.path.isdir(eng_strings_dir):
            self.skipTest('English build artifacts not present (.build/eng/)')

        slot_widths = {name: width for name, (width, _) in vwf.slot_defs().items()}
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
            # A renamed string or slot table would otherwise skip its check silently.
            self.assertIn(str_name, str_widths, f'{str_name} not found in .build/eng strings')
            self.assertIn(slot_name, slot_widths, f'{slot_name} not found in vwf_slots.asm')
            self.assertLessEqual(
                str_widths[str_name],
                slot_widths[slot_name],
                msg=f'{str_name} ({str_widths[str_name]} tiles) exceeds {slot_name} ({slot_widths[slot_name]} tiles)',
            )

    # The raw same-bank pointer checks are tools/check_raw_pointers.py (build.py test).

    def test_vwf_slot_disjointness_and_coresident_procs(self):
        # 1. Parse engine/localization/vwf_slots.asm -> {slot_name: (width, [base_tiles])}
        slot_defs = vwf.slot_defs()

        def _slot_tiles(name, indices=None):
            w, bases = slot_defs[name]
            out = set()
            for idx, b in enumerate(bases):
                if indices is None or idx in indices:
                    out.update(vwf.slot_tiles(w, b))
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
            # The proc's own file and the map menu framework (engine/menus/map_menu/).
            allowed = lambda f: f == pfile or f.startswith('engine/menus/map_menu/')
            seen, queue, vwfs, spawns = set(), [init, oncycle, code], set(), set()
            while queue:
                cur = queue.pop()
                if cur in seen or cur not in routines:
                    continue
                seen.add(cur)
                rfile, body = routines[cur]
                if not allowed(rfile):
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
                    if c not in seen and c in routines and allowed(routines[c][0]):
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
