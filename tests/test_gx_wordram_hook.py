"""Exercise the real C event hook with controlled emulator-state callbacks."""
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GCC = ROOT / 'dependencies/w64devkit-2.5.0/w64devkit/bin/gcc.exe'

PROGRAM = r'''
import ctypes as c, sys
lib = c.CDLL(sys.argv[1])
SNAP = c.CFUNCTYPE(None, c.POINTER(c.c_uint), c.c_uint, c.c_uint, c.c_uint)
MODE = c.CFUNCTYPE(c.c_uint)
COPY = c.CFUNCTYPE(c.c_uint, c.POINTER(c.c_ubyte), c.c_uint)
mode = [2]
@SNAP
def snapshot(out, cpu, address, width):
    for i in range(45): out[i] = 0
    out[0], out[1], out[2], out[18] = 0x204404, 0x10158, 0x1234, 0x5678
    out[36] = mode[0]
    for i in range(37, 43): out[i] = 0xffffffff
    if width:
        out[39], out[40] = (0, 0x20) if cpu == 0 else (1, 0x42)
    out[43], out[44] = 0x434f4d5f, 0x31302e50
@MODE
def get_mode(): return mode[0]
@COPY
def copy_main(out, length):
    for i in range(length): out[i] = 0
    instruction = bytes.fromhex('23f900ffce8200ffc40c')
    for i, value in enumerate(instruction): out[(0x1592 + i) ^ 1] = value
    return length
lib.wordram_trace_init.argtypes = [c.c_void_p, c.c_void_p, c.c_void_p]
lib.wordram_trace_init(c.cast(snapshot, c.c_void_p), c.cast(get_mode, c.c_void_p), c.cast(copy_main, c.c_void_p))
lib.hook.argtypes = [c.c_int, c.c_int, c.c_uint, c.c_uint]
lib.wordram_trace_frame(99)
lib.hook(0x4000, 0, 0x10124, 0)
lib.hook(0x4000, 0, 0x102a8, 0)
lib.hook(0x4000, 0, 0x6072, 0)
lib.hook(0x4000, 0, 0x10158, 0)
lib.hook(4, 2, 0x200020, 0x1122)
lib.hook(0x8000, 2, 0x0c0042, 0x3344)
lib.hook(0x10000, 1, 0x42, 0x5566)
lib.hook(0x20000, 1, 0x10042, 0x77)
lib.hook(0x40000, 1, 0x210042, 0x88)
mode[0] = 5
lib.hook(1, 0, 0x204404, 0)
lib.hook(1, 0, 0xff1592, 0)
class Event(c.Structure):
    _fields_ = [(x, c.c_uint32) for x in ('kind','frame','sequence','cpu','address','value','width','main_exec_pc','sub_exec_pc')] + [('state', c.c_uint32 * 45)]
lib.wordram_trace_events.restype = c.POINTER(Event)
lib.wordram_trace_count.restype = c.c_uint
events = [lib.wordram_trace_events()[i] for i in range(lib.wordram_trace_count())]
assert lib.wordram_trace_request_seen() == 1
assert lib.wordram_trace_header_seen() == 1
assert lib.wordram_trace_dropped() == 0
assert [e.kind for e in events].count(1) == 1
assert [e.kind for e in events].count(4) == 5
assert [e.kind for e in events].count(5) == 1
assert any(e.kind == 3 and e.state[36] == 5 for e in events)
request = next(e for e in events if e.kind == 1)
assert request.state[2] == 0x1234 and request.state[18] == 0x5678
assert request.state[43] == 0x434f4d5f and request.frame == 99
assert {(e.cpu,e.state[39],e.state[40]) for e in events if e.kind == 4} == {(0,0,0x20),(1,1,0x42),(3,1,0x42),(5,1,0x42),(6,1,0x42)}
assert next(e for e in events if e.cpu == 5).width == 1
assert lib.wordram_trace_header_size() == 48384
'''


@unittest.skipUnless(GCC.is_file(), 'pinned optional GX compiler is unavailable')
class GXWordRamHookTests(unittest.TestCase):
    def test_real_hook_tracks_request_modes_writes_and_header(self):
        scratch = ROOT / 'build/tmp'
        scratch.mkdir(parents=True, exist_ok=True)
        env = os.environ.copy()
        env['PATH'] = str(GCC.parent) + os.pathsep + env.get('PATH', '')
        with tempfile.TemporaryDirectory(prefix='wordram-hook-', dir=scratch) as directory:
            dll = Path(directory) / 'hook.dll'
            build = subprocess.run([str(GCC), '-shared', '-O2', '-o', str(dll),
                                    str(ROOT / 'tools/gx_subcpu_trace_hook.c')],
                                   capture_output=True, text=True, env=env)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run([sys.executable, '-c', PROGRAM, str(dll)],
                                 capture_output=True, text=True, env=env)
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)


if __name__ == '__main__':
    unittest.main()
