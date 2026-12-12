"""Check physical-bank mapping in the actual diagnostic core source."""
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GCC = ROOT / 'dependencies/w64devkit-2.5.0/w64devkit/bin/gcc.exe'

SHARED = r'''
#include <stdint.h>
typedef struct { unsigned char *base; unsigned (*read8)(unsigned); void (*write8)(unsigned,unsigned); void (*write16)(unsigned,unsigned); } cpu_memory_map;
typedef struct { cpu_memory_map memory_map[256]; unsigned dar[16], pc; } cpu_core;
typedef struct { struct { unsigned char l; } byte; } reg_t;
typedef struct { unsigned short lut_offset[0x8000]; } gfx_t;
typedef struct { unsigned char word_ram[2][0x20000], word_ram_2M[0x40000], prg_ram[0x80000]; reg_t regs[256]; unsigned char dmna; gfx_t gfx_hw; } cd_hw_t;
static cpu_core m68k, s68k;
static struct { void (*write)(unsigned,unsigned); } zbank_memory_map[256];
static cd_hw_t fixture_cd;
#define scd fixture_cd
#define gfx scd.gfx_hw
#define CALLBACK(name) static void name(unsigned a, unsigned v) { (void)a; (void)v; }
CALLBACK(dot_ram_0_write8) CALLBACK(dot_ram_1_write8)
CALLBACK(dot_ram_0_write16) CALLBACK(dot_ram_1_write16)
CALLBACK(cell_ram_0_write8) CALLBACK(cell_ram_1_write8)
CALLBACK(cell_ram_0_write16) CALLBACK(cell_ram_1_write16)
#define READ_BYTE(buf, n) ((buf)[n])
#define READ_WORD_LONG(b,n) (((unsigned)(b)[n]<<24) | ((unsigned)(b)[(n)+1]<<16) | ((b)[(n)+2]<<8) | (b)[(n)+3])
#define M68K_REG_SR 0
static unsigned m68k_get_reg(int n) { (void)n; return 0x2700; }
static unsigned s68k_get_reg(int n) { (void)n; return 0x2000; }
'''

HARNESS = r'''
#include "core/m68k/gx_wordram_trace_core.c"
static unsigned char main_ram[0x10000];
static void blocked(unsigned address, unsigned value) { (void)address; (void)value; }
__declspec(dllexport) void fixture_init(void) {
  memset(&m68k, 0, sizeof(m68k)); memset(&s68k, 0, sizeof(s68k));
  memset(&scd, 0, sizeof(scd));
  m68k.memory_map[0x20].base = scd.word_ram_2M;
  m68k.memory_map[0x21].base = scd.word_ram_2M + 0x10000;
  s68k.memory_map[0x09].base = scd.word_ram_2M + 0x10000;
  m68k.memory_map[0xff].base = main_ram;
  s68k.memory_map[0x0c].base = scd.word_ram[0];
  m68k.dar[10] = 0x210028;
  scd.word_ram_2M[0x10029] = 5;
  main_ram[0xc40d] = 0x21; main_ram[0xc40f] = 0x28;
  main_ram[0xd005] = 2; main_ram[0xd03b] = 3;
  main_ram[0xd07a] = 4; main_ram[0xd07c] = 1;
  s68k.dar[8] = 0x11b38;
  memcpy(scd.prg_ram + 0x11b38, "COM_10.P", 8);
}
__declspec(dllexport) void fixture_1m(void) {
  scd.regs[1].byte.l = 5;
  s68k.memory_map[0x08].write8 = dot_ram_0_write8;
  s68k.memory_map[0x08].write16 = dot_ram_0_write16;
  m68k.memory_map[0x22].write8 = cell_ram_1_write8;
  m68k.memory_map[0x22].write16 = cell_ram_1_write16;
  gfx.lut_offset[0x1234 >> 2] = 0x4560;
}
__declspec(dllexport) void fixture_block(void) { s68k.memory_map[0x0c].write16 = blocked; }
'''

PROGRAM = r'''
import ctypes as c, sys
lib = c.CDLL(sys.argv[1]); lib.fixture_init()
lib.wordram_trace_snapshot.argtypes = [c.POINTER(c.c_uint), c.c_uint, c.c_uint, c.c_uint]
state = (c.c_uint * 45)()
lib.wordram_trace_snapshot(state, 0, 0x200040, 4)
assert list(state[39:43]) == [0,0x20,1,0x20]
assert list(state[37:39]) == [0xffffffff,0xffffffff]
assert [state[43],state[44]] == [0x434f4d5f,0x31302e50]
lib.wordram_trace_snapshot(state, 0, 0x210000, 2)
assert list(state[39:41]) == [0,0x8000]
lib.wordram_trace_snapshot(state, 1, 0x090000, 2)
assert list(state[39:41]) == [0,0x8000]
lib.wordram_trace_snapshot(state, 6, 0x210001, 1)
assert list(state[39:41]) == [0,0x8001]
lib.wordram_trace_snapshot(state, 7, 0xffd000, 0)
assert list(state[39:45]) == [0x210028, 5, 2, 3, 4, 1]
lib.fixture_1m()
lib.wordram_trace_snapshot(state, 1, 0x0c1234, 2)
assert list(state[37:41]) == [1,0,0,0x1234]
lib.wordram_trace_snapshot(state, 1, 0x080046, 2)
assert list(state[39:41]) == [0,0x23]
lib.wordram_trace_snapshot(state, 0, 0x221234, 2)
assert list(state[39:41]) == [1,0x4560]
lib.fixture_block()
lib.wordram_trace_snapshot(state, 1, 0x0c1234, 2)
assert list(state[39:41]) == [0xffffffff,0xffffffff]
lib.wordram_trace_snapshot(state, 4, 0x42, 2)
assert list(state[39:41]) == [1,0x20]
lib.wordram_trace_snapshot(state, 5, 0x10003, 1)
assert list(state[39:41]) == [1,0x8001]
'''


@unittest.skipUnless(GCC.is_file(), 'pinned optional GX compiler is unavailable')
class GXWordRamCoreTests(unittest.TestCase):
    def test_real_core_maps_2m_1m_dma_and_blocked_writes(self):
        scratch = ROOT / 'build/tmp'
        scratch.mkdir(parents=True, exist_ok=True)
        env = os.environ.copy()
        env['PATH'] = str(GCC.parent) + os.pathsep + env.get('PATH', '')
        with tempfile.TemporaryDirectory(prefix='wordram-core-', dir=scratch) as directory:
            temp = Path(directory)
            core = temp / 'core/m68k'
            core.mkdir(parents=True)
            (temp / 'core/shared.h').write_text(SHARED, encoding='utf-8')
            shutil.copyfile(ROOT / 'tools/gx_wordram_trace_core.c', core / 'gx_wordram_trace_core.c')
            (temp / 'probe.c').write_text(HARNESS, encoding='utf-8')
            dll = temp / 'probe.dll'
            build = subprocess.run([str(GCC), '-shared', '-O2', '-o', str(dll), str(temp / 'probe.c')],
                                   capture_output=True, text=True, env=env)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run([sys.executable, '-c', PROGRAM, str(dll)],
                                 capture_output=True, text=True, env=env)
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)


if __name__ == '__main__':
    unittest.main()
