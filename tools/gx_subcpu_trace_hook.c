/*
 * Genesis Plus GX diagnostic hook for the Shadowrun Sub-CPU trace.
 *
 * HOOK_M68K_SUB_E is emitted by the patched s68kcpu.c loop before decode.
 * The low-base addresses belong to the bootstrap; the high-base addresses
 * are the observed SRUN_S Program-RAM mapping. Both sets are recorded so the
 * receipt can distinguish them rather than credit the bootstrap as SRUN_S.
 */
#include <stdint.h>

#define SUB_EXEC_HOOK 0x4000u
#define PC_WINDOW 512u
#define INITIAL_WINDOW 1024u

static uint32_t entry_seen;
static uint32_t entry_count;
static uint32_t entry_pcs[PC_WINDOW];
static uint32_t initial_count;
static uint32_t initial_pcs[INITIAL_WINDOW];
static uint32_t hits[11];
static uint32_t total;

static int watched(unsigned address)
{
    switch (address)
    {
        case 0x000000: return 0;  /* low bootstrap entry */
        case 0x000314: return 1;  /* low bootstrap routine, not SRUN_S */
        case 0x0012d2: return 2;
        case 0x0013a6: return 3;  /* low bootstrap hot routine */
        case 0x010000: return 4;  /* observed SRUN_S entry */
        case 0x010314: return 5;  /* SRUN_S table init */
        case 0x0112d2: return 6;  /* SRUN_S record expand */
        case 0x0113a6: return 7;  /* SRUN_S cold-path tile expand */
        case 0x01138a: return 8;  /* SRUN_S cold path */
        case 0x011394: return 9;  /* first cold-path call site */
        case 0x01139c: return 10; /* second cold-path call site */
        default: return -1;
    }
}

__declspec(dllexport) void hook(int type, int width, unsigned address, unsigned value)
{
    int index;

    (void)width;
    (void)value;

    if ((unsigned)type != SUB_EXEC_HOOK)
        return;

    total++;

    if (initial_count < INITIAL_WINDOW)
        initial_pcs[initial_count++] = address;

    index = watched(address);
    if (index >= 0)
        hits[index]++;

    if (address == 0 && !entry_seen)
        entry_seen = 1;

    if (entry_seen && entry_count < PC_WINDOW)
        entry_pcs[entry_count++] = address;
}

__declspec(dllexport) unsigned sub_entry_seen(void) { return entry_seen; }
__declspec(dllexport) unsigned sub_entry_count(void) { return entry_count; }
__declspec(dllexport) unsigned sub_entry_pc(unsigned index) { return index < entry_count ? entry_pcs[index] : 0; }
__declspec(dllexport) unsigned sub_initial_count(void) { return initial_count; }
__declspec(dllexport) unsigned sub_initial_pc(unsigned index) { return index < initial_count ? initial_pcs[index] : 0; }
__declspec(dllexport) unsigned sub_hit(unsigned index) { return index < 11 ? hits[index] : 0; }
__declspec(dllexport) unsigned sub_total(void) { return total; }
