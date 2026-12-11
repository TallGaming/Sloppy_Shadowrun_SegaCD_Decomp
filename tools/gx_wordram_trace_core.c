/* Included only in the temporary, pinned GX diagnostic build.
 * All reads below inspect emulator state directly; they do not access guest MMIO.
 */
#include <stdint.h>
#include <string.h>
#include "../shared.h"

#define TRACE_UNKNOWN 0xffffffffu

__declspec(dllexport) unsigned wordram_trace_mode(void)
{
  return scd.regs[0x02 >> 1].byte.l | ((unsigned)scd.dmna << 8);
}

/* Resolve only direct CPU writes. Cell/dot mappings and blocked bus accesses
 * use callbacks and are deliberately left unknown. 2M mode interleaves banks
 * by 16-bit word, as word_ram_switch() does in the pinned core.
 */
static void trace_physical(unsigned cpu, unsigned address, unsigned width,
                           unsigned *bank, unsigned *offset)
{
  cpu_memory_map *page;
  uintptr_t ptr, start;
  unsigned pos;
  *bank = *offset = TRACE_UNKNOWN;
  address &= 0xffffff;
  page = &(cpu ? &s68k : &m68k)->memory_map[address >> 16];
  if ((width == 1 ? page->write8 != NULL : page->write16 != NULL) || !page->base)
    return;
  ptr = (uintptr_t)page->base + (address & 0xffff);
  start = (uintptr_t)scd.word_ram[0];
  if (ptr >= start && ptr < start + sizeof(scd.word_ram[0]))
  {
    *bank = 0; *offset = (unsigned)(ptr - start); return;
  }
  start = (uintptr_t)scd.word_ram[1];
  if (ptr >= start && ptr < start + sizeof(scd.word_ram[1]))
  {
    *bank = 1; *offset = (unsigned)(ptr - start); return;
  }
  start = (uintptr_t)scd.word_ram_2M;
  if (ptr >= start && ptr < start + sizeof(scd.word_ram_2M))
  {
    pos = (unsigned)(ptr - start);
    *bank = (pos >> 1) & 1;
    *offset = ((pos >> 2) << 1) | (pos & 1);
  }
}

/* out: PCs; 16 registers for each CPU; SRs; mode and assignments;
 * two possible physical word writes; eight selected filename bytes.
 */
__declspec(dllexport) void wordram_trace_snapshot(unsigned *out, unsigned cpu,
                                                   unsigned address, unsigned width)
{
  unsigned i, mode = wordram_trace_mode(), a0 = s68k.dar[8] & 0xffffff;
  memset(out, 0, 45 * sizeof(*out));
  out[0] = m68k.pc; out[1] = s68k.pc;
  for (i = 0; i < 16; i++) { out[2 + i] = m68k.dar[i]; out[18 + i] = s68k.dar[i]; }
  out[34] = m68k_get_reg(M68K_REG_SR);
  out[35] = s68k_get_reg(M68K_REG_SR);
  out[36] = mode;
  out[37] = (mode & 4) ? (mode & 1) : TRACE_UNKNOWN;
  out[38] = (mode & 4) ? ((mode & 1) ^ 1) : TRACE_UNKNOWN;
  out[39] = out[40] = out[41] = out[42] = TRACE_UNKNOWN;
  if (cpu <= 1 && width)
  {
    trace_physical(cpu, address, width == 1 ? 1 : 2, &out[39], &out[40]);
    if (width == 4)
      trace_physical(cpu, address + 2, 2, &out[41], &out[42]);
  }
  else if (cpu == 2 || cpu == 3) { out[39] = cpu - 2; out[40] = address; }
  else if (cpu == 4)
  {
    out[39] = (address >> 1) & 1;
    out[40] = ((address >> 2) << 1) | (address & 1);
  }
  /* File table names are eight bytes in the resident SRUN_S Program RAM. */
  if (a0 >= 0x10000 && a0 <= 0x7fff8)
    for (i = 0; i < 8; i++)
      out[43 + i / 4] = (out[43 + i / 4] << 8) | READ_BYTE(scd.prg_ram, a0 + i);
}

__declspec(dllexport) unsigned wordram_trace_copy_main(unsigned char *out, unsigned length)
{
  if (!out || length > 0x10000 || !m68k.memory_map[0xff].base) return 0;
  memcpy(out, m68k.memory_map[0xff].base, length);
  return length;
}
