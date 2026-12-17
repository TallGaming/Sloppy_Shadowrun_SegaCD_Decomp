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
#define SUB_WRITE_HOOK 0x8000u
#define DMA_WRITE_HOOK 0x10000u
#define GFX_WRITE_HOOK 0x20000u
#define Z80_WRITE_HOOK 0x40000u
#define MAIN_EXEC_HOOK 1u
#define MAIN_WRITE_HOOK 4u
#define PC_WINDOW 512u
#define INITIAL_WINDOW 1024u
#define TRACE_EVENTS 3145728u
#ifdef TRACE_COM10
#define COM_SUFFIX 0x31302e50u
#define BTL_SUFFIX 0x31302e44u
#else
#define COM_SUFFIX 0x31312e50u
#define BTL_SUFFIX 0x31312e44u
#endif
#define TRACE_WORDS 45u
#define UNKNOWN 0xffffffffu

typedef void (*snapshot_fn)(unsigned *, unsigned, unsigned, unsigned);
typedef unsigned (*mode_fn)(void);
typedef unsigned (*copy_fn)(unsigned char *, unsigned);

typedef struct
{
    uint32_t kind, frame, sequence, cpu, address, value, width;
    uint32_t main_exec_pc, sub_exec_pc;
    uint32_t state[TRACE_WORDS];
} trace_event;

static snapshot_fn snapshot;
static mode_fn read_mode;
static copy_fn copy_main;
static trace_event events[TRACE_EVENTS];
static trace_event last_124, last_2a8;
static unsigned have_124, have_2a8, event_count, dropped, frame_number;
static unsigned main_pc, sub_pc, last_mode = UNKNOWN, request_seen, header_seen;
static unsigned target_boot, btl_seen, after_seen, after_target;
static unsigned hits_124, hits_2a8, hits_6072;
static unsigned main_points_before, main_points_after;
static unsigned char header_ram[48384];
static unsigned header_ram_size;
static unsigned char btl_request_ram[65536], after_ram[65536];
static unsigned btl_request_ram_size, after_ram_size;

/* Event kinds: 1 request, 2 watched PC, 3 actual mode change,
 * 4 CPU/DMA write attempt, 5 verified header copy, 6 preceding watched PC.
 * Bank UNKNOWN means the emulator used an indirect/blocked mapping.
 */
static void record(unsigned kind, unsigned cpu, unsigned address, unsigned value,
                   unsigned width, const unsigned *state)
{
    trace_event *e;
    if (event_count == TRACE_EVENTS) { dropped++; return; }
    e = &events[event_count];
    e->kind = kind; e->frame = frame_number; e->sequence = event_count++;
    e->cpu = cpu; e->address = address; e->value = value; e->width = width;
    e->main_exec_pc = main_pc; e->sub_exec_pc = sub_pc;
    for (unsigned i = 0; i < TRACE_WORDS; i++) e->state[i] = state[i];
}

static void remember(trace_event *e, unsigned cpu, unsigned address, const unsigned *state)
{
    e->kind = 6; e->frame = frame_number; e->cpu = cpu; e->address = address;
    e->main_exec_pc = main_pc; e->sub_exec_pc = sub_pc;
    for (unsigned i = 0; i < TRACE_WORDS; i++) e->state[i] = state[i];
}

static void record_previous(const trace_event *prior)
{
    trace_event *e;
    if (event_count == TRACE_EVENTS) { dropped++; return; }
    e = &events[event_count]; *e = *prior; e->sequence = event_count++;
}

static int watched_header(unsigned address)
{
    return address == 0xff1592 || address == 0xff15d2;
}

static unsigned main_point(unsigned address)
{
    switch (address)
    {
        case 0xff5748: return 1u << 0;  /* SRUN_M handoff */
        case 0xff413a: return 1u << 1;  /* SRUN_A handoff */
        case 0x204404: return 1u << 2;  /* Word-RAM overlay entry */
        case 0x20441a: return 1u << 3;  /* overlay copy loop */
        case 0xff157c: return 1u << 4;  /* COM_10 header setup */
        case 0xff158c: return 1u << 5;  /* COM_10 header loop */
        case 0xff15bc: return 1u << 6;  /* COM_68 header setup */
        case 0xff15cc: return 1u << 7;  /* COM_68 header loop */
        default: return 0;
    }
}

static int header_instruction_matches(unsigned address)
{
    static const unsigned char instruction[] = {0x23,0xf9,0x00,0xff,0xce,0x82,0x00,0xff,0xc4,0x0c};
    unsigned offset = address & 0xffff;
    if (!copy_main || offset + sizeof(instruction) > sizeof(header_ram)) return 0;
    header_ram_size = copy_main(header_ram, sizeof(header_ram));
    if (header_ram_size != sizeof(header_ram)) { header_ram_size = 0; return 0; }
    for (unsigned i = 0; i < sizeof(instruction); i++)
        if (header_ram[(offset + i) ^ 1] != instruction[i]) { header_ram_size = 0; return 0; }
    return 1;
}

__declspec(dllexport) void wordram_trace_init(snapshot_fn s, mode_fn m, copy_fn c)
{ snapshot = s; read_mode = m; copy_main = c; }
__declspec(dllexport) void wordram_trace_target_boot(unsigned enabled) { target_boot = enabled != 0; }
__declspec(dllexport) void wordram_trace_frame(unsigned frame) { frame_number = frame; }
__declspec(dllexport) const trace_event *wordram_trace_events(void) { return events; }
__declspec(dllexport) unsigned wordram_trace_count(void) { return event_count; }
__declspec(dllexport) unsigned wordram_trace_dropped(void) { return dropped; }
__declspec(dllexport) unsigned wordram_trace_request_seen(void) { return request_seen; }
__declspec(dllexport) unsigned wordram_trace_header_seen(void) { return header_seen; }
__declspec(dllexport) unsigned wordram_trace_point_hits(unsigned index)
{ return index == 0 ? hits_124 : index == 1 ? hits_2a8 : index == 2 ? hits_6072 : 0; }
__declspec(dllexport) const unsigned char *wordram_trace_header_ram(void) { return header_ram; }
__declspec(dllexport) unsigned wordram_trace_header_size(void) { return header_ram_size; }
__declspec(dllexport) const unsigned char *wordram_trace_btl_request_ram(void) { return btl_request_ram; }
__declspec(dllexport) unsigned wordram_trace_btl_request_size(void) { return btl_request_ram_size; }
__declspec(dllexport) const unsigned char *wordram_trace_after_ram(void) { return after_ram; }
__declspec(dllexport) unsigned wordram_trace_after_size(void) { return after_ram_size; }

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
    unsigned state[TRACE_WORDS];
    unsigned event_type = (unsigned)type;

    if (event_type == MAIN_EXEC_HOOK) main_pc = address & 0xffffff;
    if (event_type == SUB_EXEC_HOOK) sub_pc = address & 0xffffff;

    /* Kinds 10..16 use a dedicated RAM snapshot. Follow the next actual
     * instruction after each indirect call, even on a target mismatch. */
    if (snapshot && target_boot && event_type == MAIN_EXEC_HOOK && btl_seen)
    {
        static unsigned pending, slot, table;
        unsigned pc = main_pc, kind = 0;
        if (pc == 0xff8a74 || pc == 0xff8ac4 || pc == 0xff4de6 ||
            pc == 0xff4698 || pc == 0xff4940)
        {
            snapshot(state, 0, 0, 0);
            table = state[13];
        }
        if (pending) { kind = 12; pending = 0; }
        else if (pc == 0xff15bc || pc == 0xff15c6 || pc == 0xff15cc || pc == 0xff15d2)
            kind = 11;
        else if (pc == 0xff3bb6 || pc == 0xff3bb8) kind = 13;
        else if (pc == 0xff8a78 || pc == 0xff8ac8 || pc == 0xff4dea ||
                 pc == 0xff469c || pc == 0xff4944) kind = 14;
        else if (pc == 0xff401e || pc == 0xff9fba || pc == 0xff9fc6 ||
                 pc == 0xff4174 || pc == 0xff417a || pc == 0xff42ec ||
                 pc == 0xff4752 || pc == 0xff419c || pc == 0xffb43e ||
                 pc == 0xffb4a6)
            kind = 16;  /* Observe combat entry and the indexed JMP separately. */
        if (kind)
        {
            snapshot(state, 0, 0, 0);
            if (pc == 0xff3bb6) slot = state[10] & 0xffffff;
            snapshot(state, 7, kind == 13 ? slot : (state[10] & 0xffffff), 0);
            record(kind, 0, pc, kind == 13 ? slot : kind == 14 ? table : 0, 0, state);
            pending = pc == 0xff9fc6 || kind == 14 || pc == 0xff15d2 ||
                      pc == 0xff3bb6 || pc == 0xff417a || pc == 0xff42ec ||
                      pc == 0xffb43e || pc == 0xffb4a6;
        }
    }
    if (snapshot && target_boot && (event_type == MAIN_WRITE_HOOK || event_type == Z80_WRITE_HOOK))
    {
        unsigned a = address & 0xffffff, end = a + width;
        unsigned base = a & ~127u, off = a - base;
        if (a >= 0xe00000 && (a & 65535) < 0xc414 && (a & 65535) + width > 0xc40c)
        {
            snapshot(state, 7, 0, 0);
            record(10, event_type == MAIN_WRITE_HOOK ? 0 : 6, a, value, width, state);
        }
        if (btl_seen && a >= 0xffd000 && a < 0xffe000 &&
            ((off < 6 && end > base + 2) || (off < 60 && end > base + 56) ||
             (off < 125 && end > base + 122)))
        {
            snapshot(state, 7, base, 0);
            record(15, 0, a, value, width, state);
        }
    }
    if (snapshot && read_mode && (event_type == MAIN_EXEC_HOOK || event_type == SUB_EXEC_HOOK))
    {
        unsigned mode = read_mode();
        unsigned cpu = event_type == SUB_EXEC_HOOK;
        if (mode != last_mode)
        {
            snapshot(state, cpu, 0, 0);
            record(3, cpu, address, last_mode, 0, state);
            last_mode = mode;
        }
        if (cpu && (address == 0x010124 || address == 0x0102a8))
        {
            unsigned first = address == 0x010124 ? ++hits_124 == 1 : ++hits_2a8 == 1;
            snapshot(state, cpu, 0, 0);
            if (address == 0x010124) { remember(&last_124, cpu, address, state); have_124 = 1; }
            else { remember(&last_2a8, cpu, address, state); have_2a8 = 1; }
            if (first || ((request_seen || (target_boot && btl_seen)) && !header_seen)) record(2, cpu, address, 0, 0, state);
        }
        if (cpu && address == 0x006072 && ++hits_6072 == 1)
        { snapshot(state, cpu, 0, 0); record(2, cpu, address, 0, 0, state); }
        if (target_boot && cpu && (address == 0x010158 || address == 0x0102f8 ||
                                   address == 0x01030a || address == 0x006072))
        {
            snapshot(state, cpu, 0, 0);
            record(7, cpu, address, 0, 0, state);
            if (!request_seen && state[43] == 0x434f4d5fu && state[44] == COM_SUFFIX)
            { request_seen = 1; record(1, cpu, address, 0, 0, state); }
            if (!btl_seen && address == 0x01030a && state[43] == 0x42544c5fu && state[44] == BTL_SUFFIX)
            {
                btl_seen = 1;
                if (copy_main) btl_request_ram_size = copy_main(btl_request_ram, sizeof(btl_request_ram));
                record(8, cpu, address, 0, 0, state);
            }
        }
        if (!target_boot && cpu && !request_seen && (address == 0x010158 || address == 0x0102f8 || address == 0x01030a))
        {
            snapshot(state, cpu, 0, 0);
            if (state[43] == 0x434f4d5fu) /* COM_ */
            {
                request_seen = 1;
                if (have_124) record_previous(&last_124);
                if (have_2a8) record_previous(&last_2a8);
                record(1, cpu, address, 0, 0, state);
            }
        }
        if ((request_seen || (target_boot && btl_seen)) && !header_seen && cpu &&
            (address == 0x006072 || address == 0x010130 || address == 0x0102b8))
        { snapshot(state, cpu, 0, 0); record(2, cpu, address, 0, 0, state); }
        if (!cpu && main_point(address))
        {
            unsigned point = main_point(address);
            unsigned *seen = (target_boot ? btl_seen : request_seen) ? &main_points_after : &main_points_before;
            if (!(*seen & point))
            { *seen |= point; snapshot(state, cpu, 0, 0); record(2, cpu, address, 0, 0, state); }
        }
        if ((target_boot ? btl_seen : request_seen) && !header_seen && !cpu && watched_header(address) && header_instruction_matches(address))
        {
            snapshot(state, cpu, 0, 0); record(5, cpu, address, 0, 0, state); header_seen = 1;
            if (target_boot) after_target = address + 10;
        }
        else if (target_boot && header_seen && !after_seen && !cpu && address == after_target)
        {
            after_seen = 1;
            if (copy_main) after_ram_size = copy_main(after_ram, sizeof(after_ram));
            snapshot(state, cpu, 0, 0); record(9, cpu, address, 0, 0, state);
        }
    }

    if (snapshot && (request_seen || (target_boot && btl_seen)) && !header_seen &&
        (event_type == MAIN_WRITE_HOOK || event_type == SUB_WRITE_HOOK || event_type == DMA_WRITE_HOOK ||
         event_type == GFX_WRITE_HOOK || event_type == Z80_WRITE_HOOK))
    {
        unsigned cpu = event_type == Z80_WRITE_HOOK ? 6 : event_type == GFX_WRITE_HOOK ? 5 :
                       event_type == DMA_WRITE_HOOK ? (unsigned)width + 2 : (event_type == SUB_WRITE_HOOK);
        unsigned a = address & 0xffffff;
        if (event_type == DMA_WRITE_HOOK || event_type == GFX_WRITE_HOOK || event_type == Z80_WRITE_HOOK ||
            (cpu == 0 && a >= 0x200000 && a < 0x240000) ||
            (cpu == 1 && a >= 0x080000 && a < 0x0e0000))
        {
            unsigned bytes = event_type == DMA_WRITE_HOOK ? 2 :
                             (event_type == GFX_WRITE_HOOK || event_type == Z80_WRITE_HOOK) ? 1 : (unsigned)width;
            snapshot(state, cpu, a, bytes);
            record(4, cpu, a, value, bytes, state);
        }
    }

    if (event_type != SUB_EXEC_HOOK)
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
