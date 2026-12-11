#!/usr/bin/env python3
"""The test layers in tests/, run by python3 build.py test after its own checks
(project.toml: test_hook), with --lang, --rom and the arguments below.

  Layers 0 and 1 (tests/static, tests/data) always run.
  --unit       Mesen boot smoke + Layer 2 mechanical unit tests (tests/mechanics)
  --ui         Layer 4 UI PPU invariant and visual checks (tests/ui)
  --scenarios  Layer 3 gameplay scenarios (tests/scenarios)
  --all        every layer
  --only PAT   filter unittest cases (and UI screens) by pattern

See tests/README.md.
"""
import argparse
import glob
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--lang', required=True)
    ap.add_argument('--rom', required=True, help='the ROM build.py test built or would build for --lang')
    ap.add_argument('--unit', action='store_true', help='Run Mesen boot smoke + Layer 2 mechanical unit tests')
    ap.add_argument('--ui', action='store_true', help='Run Layer 4 UI PPU invariant & visual checks')
    ap.add_argument('--scenarios', action='store_true', help='Run Layer 3 gameplay scenario tests')
    ap.add_argument('--all', dest='run_all', action='store_true', help='Run all layers (0-4 + save round-trip)')
    ap.add_argument('--only', help='Filter unittest cases (and UI screens) by pattern')
    args = ap.parse_args()
    lang, rom_target, only = args.lang, args.rom, args.only
    unit, ui, scenarios, run_all = args.unit, args.ui, args.scenarios, args.run_all
    failures = []

    def check_tool(label, rel_tool, *tool_args):
        print(f'==> {label} ...', flush=True)
        res = subprocess.run([sys.executable, os.path.join(ROOT, rel_tool), *tool_args], cwd=ROOT,
                             capture_output=True, text=True)
        if res.returncode == 0:
            print(f'PASS: {label}')
        else:
            print(f'FAIL: {label}', file=sys.stderr)
            if res.stdout.strip():
                print(res.stdout.strip(), file=sys.stderr)
            if res.stderr.strip():
                print(res.stderr.strip(), file=sys.stderr)
            failures.append(label)

    def check_unittest(label, suite_dir, env_extra=None, filter_tests=True):
        print(f'==> {label} ...', flush=True)
        cmd = [sys.executable, '-m', 'unittest', 'discover', '-s', suite_dir, '-t', ROOT, '-v']
        if only and filter_tests:
            cmd.extend(['-k', only])
        env = os.environ.copy()
        env['FE4_TEST_ROM'] = rom_target
        if env_extra:
            env.update(env_extra)
        res = subprocess.run(cmd, cwd=ROOT, env=env, capture_output=True, text=True)
        if res.returncode == 0 or (only and res.returncode == 5):
            status = 'SKIP (no match)' if res.returncode == 5 else 'PASS'
            print(f'{status}: {label}')
        else:
            print(f'FAIL: {label}', file=sys.stderr)
            if res.stdout.strip():
                print(res.stdout.strip(), file=sys.stderr)
            if res.stderr.strip():
                print(res.stderr.strip(), file=sys.stderr)
            failures.append(label)

    # Layer 0 & Layer 1: fast Python static guards and data integrity tests.
    check_unittest('Layer 0 static guards (tests/static)', os.path.join(ROOT, 'tests', 'static'))
    check_unittest('Layer 1 data integrity (tests/data)', os.path.join(ROOT, 'tests', 'data'))

    if (unit or ui or scenarios or run_all) and lang == 'jpn':
        # Other languages were just rebuilt by build.py test; the jpn ROM is not built by `test`.
        newest = max(
            (os.path.getmtime(p) for d in ('engine', 'include', 'data', 'events', 'text', 'mod')
             for p in glob.glob(os.path.join(ROOT, d, '**', '*'), recursive=True) if os.path.isfile(p)),
            default=0,
        )
        if not os.path.isfile(rom_target) or os.path.getmtime(rom_target) < newest:
            sys.exit(f'\n{os.path.basename(rom_target)} is older than the sources; build it first '
                     f'(python3 build.py), or test another language with --lang')

    if unit or ui or scenarios or run_all:
        check_tool(f'mesen_boot ({lang})', 'tools/mesen_boot.py', rom_target, '--frames', '600')
    if unit or run_all:
        check_unittest('Layer 2 mechanical unit tests (tests/mechanics)', os.path.join(ROOT, 'tests', 'mechanics'))
    if ui or run_all:
        # --only naming a screen captures just those screens and runs every check on
        # them; otherwise it selects test methods, as for the other layers.
        sys.path.insert(0, ROOT)
        from tests.ui.screens import screens_matching
        ui_screens = bool(only) and bool(screens_matching(only))
        env_ui = {'FE4_UI_ONLY': only} if ui_screens else None
        check_unittest('Layer 4 UI PPU checks (tests/ui)', os.path.join(ROOT, 'tests', 'ui'), env_extra=env_ui,
                       filter_tests=not ui_screens)
    if scenarios or run_all:
        env_sc = {'FE4_TEST_ALL': '1'} if run_all else None
        check_unittest('Layer 3 gameplay scenarios (tests/scenarios)', os.path.join(ROOT, 'tests', 'scenarios'),
                       env_extra=env_sc)

    if failures:
        sys.exit(f'\n{len(failures)} test layer check(s) failed: {", ".join(failures)}')


if __name__ == '__main__':
    main()
