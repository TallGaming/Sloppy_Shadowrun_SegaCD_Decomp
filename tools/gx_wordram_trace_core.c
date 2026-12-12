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

/* Resolve direct writes and the pinned core's 1M dot/cell callbacks. 2M mode
 * interleaves the two 1M banks by 16-bit word in word_ram_switch(). Unknown
 * callbacks stay unknown: an attempted bus access need not be a RAM write.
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
  if ((wordram_trace_mode() & 4) && cpu && address >= 0x080000 && address < 0x0c0000)
  {
    if (width == 1 && page->write8 == dot_ram_0_write8) *bank = 0;
    if (width == 1 && page->write8 == dot_ram_1_write8) *bank = 1;
    if (width != 1 && page->write16 == dot_ram_0_write16) *bank = 0;
    if (width != 1 && page->write16 == dot_ram_1_write16) *bank = 1;
    if (*bank != TRACE_UNKNOWN) *offset = (address >> 1) & 0x1ffff;
    return;
  }
  if ((wordram_trace_mode() & 4) && !cpu && address >= 0x220000 && address < 0x240000)
  {
    if (width == 1 && page->write8 == cell_ram_0_write8) *bank = 0;
    if (width == 1 && page->write8 == cell_ram_1_write8) *bank = 1;
    if (width != 1 && page->write16 == cell_ram_0_write16) *bank = 0;
    if (width != 1 && page->write16 == cell_ram_1_write16) *bank = 1;
    if (*bank != TRACE_UNKNOWN)
      *offset = gfx.lut_offset[(address >> 2) & 0x7fff] | (address & (width == 1 ? 0x10003 : 0x10002));
    return;
  }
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
  else if (cpu == 4 || cpu == 5)
  {
    out[39] = (address >> 1) & 1;
    out[40] = ((address >> 2) << 1) | (address & 1);
  }
  else if (cpu == 6 && width == 1 &&
           zbank_memory_map[(address & 0xffffff) >> 16].write ==
           m68k.memory_map[(address & 0xffffff) >> 16].write8)
    trace_physical(0, address, 1, &out[39], &out[40]);
  /* Diagnostic snapshots reuse the mapping and filename words. Read only
   * direct RAM pages. Never invoke guest callbacks for a selector. */
  if (cpu == 7)
  {
    unsigned char *ram = m68k.memory_map[0xff].base;
    unsigned rec = address & 0xffff;
    unsigned sel = (m68k.dar[10] + 1) & 0xffffff;
    cpu_memory_map *page = &m68k.memory_map[sel >> 16];
    out[39] = READ_WORD_LONG(ram, 0xc40c);
    out[40] = TRACE_UNKNOWN;
    if ((sel >= 0xff0000 || (sel >= 0x200000 && sel < 0x240000)) &&
        page->base && !page->read8)
      out[40] = READ_BYTE(page->base, sel & 0xffff);
    out[41] = out[42] = out[43] = out[44] = TRACE_UNKNOWN;
    if (address >= 0xffd000 && address < 0xffe000 && !(rec & 127))
    {
      out[41] = READ_WORD_LONG(ram, rec + 2);
      out[42] = READ_WORD_LONG(ram, rec + 0x38);
      out[43] = READ_BYTE(ram, rec + 0x7a);
      out[44] = READ_BYTE(ram, rec + 0x7c);
    }
    return;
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
