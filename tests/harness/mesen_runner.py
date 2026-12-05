"""Headless Mesen 2 batch runner for FE4 unit, scenario, and UI tests."""
from contextlib import contextmanager
from dataclasses import dataclass, field
import hashlib
import os
import re
import shutil
import subprocess
import tempfile
from typing import Any, Dict, List, Optional, Set

try:
    import fcntl
except ImportError:  # Windows: runs of the same ROM are not serialized
    fcntl = None

from .labels import cpu_to_wram, load_labels, rom_under_test

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
MESEN_CANDIDATES = [
    '/Applications/Mesen.app/Contents/MacOS/Mesen',
    'Mesen',
    'Mesen.exe',
]
WORK_DIR = os.path.join(ROOT, '.build', 'tests')
RPC_LUA_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'rpc.lua')


def find_mesen(given: Optional[str] = None) -> Optional[str]:
    for c in ([given] if given else MESEN_CANDIDATES):
        p = c if os.path.isfile(c) else shutil.which(c)
        if p:
            return p
    return None


@dataclass
class CallResult:
    name: str
    a: int
    x: int
    y: int
    sp: int
    ps: int
    dbr: int
    d: int
    sp_delta: int
    stopped_at: bool
    timed_out: bool
    pc: str = ''
    watch_hits: List[str] = field(default_factory=list)

    @property
    def carry(self) -> bool:
        return bool(self.ps & 0x01)

    @property
    def zero(self) -> bool:
        return bool(self.ps & 0x02)


@dataclass
class JobResult:
    job_id: str
    calls: Dict[str, CallResult] = field(default_factory=dict)
    reads: Dict[str, bytes] = field(default_factory=dict)
    regs: Dict[str, Dict[str, int]] = field(default_factory=dict)
    shots: Dict[str, bytes] = field(default_factory=dict)
    vwf_collisions: List[str] = field(default_factory=list)
    aborted: str = ''  # the call that timed out; the job's later steps did not run


def _load_vwf_allocated_tiles() -> Set[int]:
    """Parse allocated BG3 VWF tile indices from engine/localization/vwf_slots.asm."""
    allocated: Set[int] = set()
    path = os.path.join(ROOT, 'engine', 'localization', 'vwf_slots.asm')
    if not os.path.isfile(path):
        return allocated
    with open(path, encoding='utf-8') as f:
        text = f.read()
    for m in re.finditer(r';\s*\d+\s+slots?\s+of\s+(\d+)\s+tiles?\s+by\s+2\s*\n\s*\.word\s+([^\n]+)', text):
        width = int(m.group(1))
        for tok in m.group(2).split(','):
            tok = tok.strip()
            if tok.isdigit():
                base = int(tok)
                allocated.update(range(base, base + 2 * width))
    return allocated


def _lua_str(s: str) -> str:
    return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def _lua_val(v: Any) -> str:
    if v is None:
        return 'nil'
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if isinstance(v, int):
        return str(v)
    if isinstance(v, str):
        return _lua_str(v)
    if isinstance(v, (list, tuple)):
        return '{' + ', '.join(_lua_val(x) for x in v) + '}'
    if isinstance(v, dict):
        items = [f'{k} = {_lua_val(val)}' for k, val in v.items() if val is not None]
        return '{' + ', '.join(items) + '}'
    raise TypeError(f'Unsupported Lua value: {type(v)}')


class JobBuilder:
    """Fluent builder for one isolated test job inside a Mesen batch."""

    def __init__(self, job_id: str, labels: Dict[str, int]):
        self.job_id = job_id
        self.labels = labels
        self.steps: List[Dict[str, Any]] = []

    def _addr(self, addr_or_label, mem='wram'):
        addr = self.labels[addr_or_label] if isinstance(addr_or_label, str) else addr_or_label
        if mem == 'wram' and addr >= 0x7E0000:
            return cpu_to_wram(addr)
        return addr

    def poke_byte(self, addr_or_label, val: int, mem: str = 'wram'):
        self.steps.append({'op': 'poke_byte', 'addr': self._addr(addr_or_label, mem), 'val': val & 0xFF, 'mem': mem})
        return self

    def poke_word(self, addr_or_label, val: int, mem: str = 'wram'):
        self.steps.append({'op': 'poke_word', 'addr': self._addr(addr_or_label, mem), 'val': val & 0xFFFF, 'mem': mem})
        return self

    def poke_bytes(self, addr_or_label, data: bytes, mem: str = 'wram'):
        self.steps.append({'op': 'poke_bytes', 'addr': self._addr(addr_or_label, mem), 'hex': data.hex(), 'mem': mem})
        return self

    def set_rns(self, rns: List[int]):
        self.steps.append({'op': 'set_rns', 'rns': [r & 0xFF for r in rns]})
        return self

    def call(
        self,
        name: str,
        target,
        *,
        a: Optional[int] = None,
        x: Optional[int] = None,
        y: Optional[int] = None,
        ps: Optional[int] = None,
        dbr: Optional[int] = None,
        d: Optional[int] = None,
        stop_at=None,
        max_frames: int = 60,
        watch_writes=None,
    ):
        t_addr = self.labels[target] if isinstance(target, str) else target
        s_addr = self.labels[stop_at] if isinstance(stop_at, str) else stop_at
        # watch_writes = (first, last): labels or addresses of WRAM bytes. The watch is on
        # the physical WRAM offset, so it sees writes through every bus mirror ($00:,
        # $80:, $88: low RAM via `,b`, $7E:/$7F:), not one CPU address. Hits are "BUSADDR:VAL".
        w_start = w_end = None
        if watch_writes is not None:
            w_start, w_end = (self._addr(a, 'wram') for a in watch_writes)
        self.steps.append({
            'op': 'call',
            'name': name,
            'target': t_addr,
            'a': a,
            'x': x,
            'y': y,
            'ps': ps,
            'dbr': dbr,
            'd': d,
            'stop_at': s_addr,
            'max_frames': max_frames,
            'watch_start': w_start,
            'watch_end': w_end,
        })
        return self

    def read(self, name: str, addr_or_label, length: int, mem: str = 'wram'):
        self.steps.append({'op': 'read', 'name': name, 'addr': self._addr(addr_or_label, mem), 'len': length, 'mem': mem})
        return self

    def read_regs(self, name: str = 'regs'):
        self.steps.append({'op': 'regs', 'name': name})
        return self

    def shot(self, name: str = 'shot'):
        self.steps.append({'op': 'shot', 'name': name})
        return self

    def run_frames(self, frames: int, inputs=None, until_wram=None):
        step: Dict[str, Any] = {'op': 'run_frames', 'frames': frames, 'inputs': inputs or []}
        if until_wram is not None:
            addr_or_label, mask, eq, is_word = until_wram
            step['until_wram'] = {
                'addr': self._addr(addr_or_label, 'wram'),
                'mask': mask,
                'eq': eq,
                'word': is_word,
            }
        self.steps.append(step)
        return self

    def to_lua(self) -> Dict[str, Any]:
        return {'id': self.job_id, 'steps': self.steps}


class MesenBatchRunner:
    """Runs a batch of JobBuilders in a single headless Mesen 2 invocation."""

    def __init__(self, rom_path: Optional[str] = None, mesen_path: Optional[str] = None):
        self.rom_path = rom_path or rom_under_test()
        self.labels = load_labels(self.rom_path)
        self.mesen = find_mesen(mesen_path)
        if not self.mesen:
            raise RuntimeError('Mesen 2 not found (expected /Applications/Mesen.app/Contents/MacOS/Mesen)')
        os.makedirs(WORK_DIR, exist_ok=True)
        stem = os.path.splitext(os.path.basename(self.rom_path))[0]
        # One copy, boot state and lock per ROM, so jpn and eng runs do not collide;
        # runs of the same ROM take turns (the lock), sharing its boot state.
        self.rom_copy = os.path.join(WORK_DIR, f'run-{stem}.sfc')
        self.lock_path = os.path.join(WORK_DIR, f'run-{stem}.lock')
        self.state_path = os.path.join(WORK_DIR, f'boot-{stem}.mss')
        self.meta_path = self.state_path + '.meta'

    def _bootstate_sig(self) -> str:
        """What the cached boot state depends on: the ROM, the boot logic in rpc.lua, and Mesen."""
        with open(RPC_LUA_PATH, 'rb') as f:
            rpc = hashlib.sha1(f.read()).hexdigest()[:12]
        return (f'{os.path.getmtime(self.rom_path):.3f}:{self.labels["rlMainLoopWaitForVBlank"]:06X}:'
                f'{rpc}:{os.path.getmtime(self.mesen):.0f}')

    def _bootstate_valid(self) -> bool:
        if not (os.path.isfile(self.state_path) and os.path.isfile(self.meta_path)):
            return False
        with open(self.meta_path, encoding='utf-8') as f:
            return f.read().strip() == self._bootstate_sig()

    def _save_bootstate(self, data: bytes):
        tmp = self.state_path + f'.{os.getpid()}.tmp'
        with open(tmp, 'wb') as f:
            f.write(data)
        os.replace(tmp, self.state_path)
        with open(self.meta_path, 'w', encoding='utf-8') as f:
            f.write(self._bootstate_sig())

    @contextmanager
    def _locked(self):
        with open(self.lock_path, 'w') as lock:
            if fcntl:
                fcntl.flock(lock, fcntl.LOCK_EX)
            yield

    def run(self, jobs: List[JobBuilder], timeout: int = 600) -> Dict[str, JobResult]:
        with self._locked():
            return self._run(jobs, timeout)

    def _run(self, jobs: List[JobBuilder], timeout: int) -> Dict[str, JobResult]:
        boot_hex = None
        save_boot = False
        if self._bootstate_valid():
            with open(self.state_path, 'rb') as f:
                boot_hex = f.read().hex()
        else:
            save_boot = True

        vwf_tiles = sorted(_load_vwf_allocated_tiles())
        vwf_tiles_lua = '{' + ', '.join(f'[{t}]=true' for t in vwf_tiles) + '}'
        with open(RPC_LUA_PATH, encoding='utf-8') as f:
            template = f.read()
        lua_src = template % {
            'bootstate': f'"{boot_hex}"' if boot_hex else 'nil',
            'save_bootstate': 'true' if save_boot else 'false',
            'wait_addr': f'0x{self.labels["rlMainLoopWaitForVBlank"]:06X}',
            'cursor_addr': f'0x{cpu_to_wram(self.labels["wMapCursorState"]):X}',
            'flags_addr': f'0x{cpu_to_wram(self.labels["wMapSystemFlags"]):X}',
            'rn_array_addr': f'0x{cpu_to_wram(self.labels["aRNArray"]):X}',
            'rn_index_addr': f'0x{cpu_to_wram(self.labels["wRNIndex"]):X}',
            'vwf_upload_addr': f'0x{self.labels.get("rlDrawVWFMenuTextLine:_DoUpload", 0):06X}',
            'vwf_tiles_lua': vwf_tiles_lua,
            'inidisp_addr': f'0x{self.labels.get("bBufferINIDISP", 0x70) & 0x1FFFF:X}',
            'tm_addr': f'0x{self.labels.get("bBufferTM", 0x96) & 0x1FFFF:X}',
            'bg3sc_addr': f'0x{self.labels.get("bBufferBG3SC", 0x78) & 0x1FFFF:X}',
            'bg34nba_addr': f'0x{self.labels.get("bBufferBG34NBA", 0x7B) & 0x1FFFF:X}',
            'jobs': _lua_val([j.to_lua() for j in jobs]),
        }

        rom_copy = self.rom_copy
        shutil.copyfile(self.rom_path, rom_copy)

        with tempfile.NamedTemporaryFile('w', suffix='.lua', delete=False, encoding='utf-8') as f:
            f.write(lua_src)
            script_path = f.name
        try:
            proc = subprocess.run(
                [self.mesen, '--testrunner', rom_copy, script_path],
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                text=True,
                errors='replace',
                timeout=timeout,
            )
        except subprocess.TimeoutExpired as exc:
            out = exc.stdout.decode('utf-8', 'replace') if isinstance(exc.stdout, bytes) else (exc.stdout or '')
            tail = '\n'.join(out.splitlines()[-30:])
            raise RuntimeError(f'Mesen timed out after {timeout}s:\n{tail}') from exc
        finally:
            os.remove(script_path)

        results = {j.job_id: JobResult(job_id=j.job_id) for j in jobs}
        done = False
        for line in proc.stdout.splitlines():
            parts = line.split(' ')
            tag = parts[0] if parts else ''
            if tag == 'STATE' and len(parts) == 2 and save_boot:
                self._save_bootstate(bytes.fromhex(parts[1]))
            elif tag == 'CALL' and len(parts) >= 12:
                job_id, name = parts[1], parts[2]
                kv = dict(item.split('=', 1) for item in parts[3:] if '=' in item)
                hits = [h for h in kv.get('hits', '').split(',') if h]
                results[job_id].calls[name] = CallResult(
                    name=name,
                    a=int(kv['a'], 16),
                    x=int(kv['x'], 16),
                    y=int(kv['y'], 16),
                    sp=int(kv['sp'], 16),
                    ps=int(kv['ps'], 16),
                    dbr=int(kv['dbr'], 16),
                    d=int(kv['d'], 16),
                    sp_delta=int(kv['sp_delta']),
                    stopped_at=(kv['stopped_at'] == 'true'),
                    timed_out=(kv['timed_out'] == 'true'),
                    pc=kv.get('pc', ''),
                    watch_hits=hits,
                )
            elif tag == 'READ' and len(parts) == 4:
                results[parts[1]].reads[parts[2]] = bytes.fromhex(parts[3])
            elif tag == 'REGS' and len(parts) >= 4:
                kv = {k: int(v, 16) for k, v in (x.split('=', 1) for x in parts[3:] if '=' in x)}
                results[parts[1]].regs[parts[2]] = kv
            elif tag == 'SHOT' and len(parts) == 4:
                results[parts[1]].shots[parts[2]] = bytes.fromhex(parts[3])
            elif tag == 'VWF_COLLISION' and len(parts) >= 3:
                results[parts[1]].vwf_collisions.append(' '.join(parts[2:]))
            elif tag == 'ABORT' and len(parts) == 3:
                results[parts[1]].aborted = parts[2]
            elif tag == 'DONE':
                done = True

        if not done or proc.returncode != 0:
            tail = '\n'.join(proc.stdout.splitlines()[-30:])
            raise RuntimeError(f'Mesen runner failed (rc={proc.returncode}, done={done}):\n{tail}')
        return results
