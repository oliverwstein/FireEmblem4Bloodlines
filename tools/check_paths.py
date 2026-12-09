#!/usr/bin/env python3
"""Check that every file the assembly includes exists with exactly that spelling.

macOS and Windows ignore case in file names, so a wrong-case include builds
there but fails on Linux. 64tass resolves an include relative to the file that
contains it, then in the -I folders: .build/gen/, where build.py writes the
generated sources (.csv.asm, .dialogue.txt). Those are included by their path
from the repository root, so they are found there from any file; one in the
source tree is stale (build.py removes them) and is reported. Run from the
repository root.
"""
import functools, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from asmlib import GEN_DIR  # noqa: E402

GENERATED = ('.dialogue.txt', '.csv.asm')

INCLUDE = re.compile(r'''(?:\.b?include|\.binary|binary\()\s*"([^"]+)"''')

@functools.lru_cache(maxsize=None)
def listdir(path):
    return frozenset(os.listdir(path))

def exists_exact(path):
    path = os.path.normpath(path)
    parts = path.split(os.sep)
    cur = '.'
    for p in parts:
        if p in ('', '.'):
            continue
        if p == '..':
            cur = os.path.join(cur, '..'); continue
        try:
            if p not in listdir(cur):
                return False
        except (FileNotFoundError, NotADirectoryError):
            return False
        cur = os.path.join(cur, p)
    return True

def main():
    seen, todo, bad = set(), ['build.asm'], []
    while todo:
        f = todo.pop()
        if f in seen:
            continue
        seen.add(f)
        try:
            text = open(f, encoding='utf-8', errors='replace').read()
        except FileNotFoundError:
            continue
        for n, line in enumerate(text.split('\n'), 1):
            code = line.split(';', 1)[0]
            for m in INCLUDE.finditer(code):
                inc = m.group(1)
                target = os.path.normpath(os.path.join(os.path.dirname(f), inc))
                if inc.endswith(GENERATED):
                    if inc.startswith(('../', './', '/')):
                        bad.append(f'{f}:{n}: "{inc}" (a generated file: write its path from the '
                                   f'repository root, which 64tass finds in {GEN_DIR}/)')
                        continue
                    if os.path.exists(inc) or os.path.exists(target):
                        bad.append(f'{f}:{n}: "{inc}" (a generated file in the source tree: '
                                   f'build.py writes it to {GEN_DIR}/; delete this copy)')
                        continue
                    target = os.path.normpath(os.path.join(GEN_DIR, inc))
                    if not os.path.exists(target):
                        continue          # not generated yet (before a build)
                if not exists_exact(target):
                    bad.append(f'{f}:{n}: "{inc}"')
                elif not target.endswith(('.comp', '.bin', '.sfc')):
                    todo.append(target)
    for b in bad:
        print('wrong case or missing:', b, file=sys.stderr)
    return 1 if bad else 0

if __name__ == '__main__':
    sys.exit(main())
