"""Bounded Genesis Plus GX Sub-CPU runner for the SRUN_S trace.

Only the normal controller schedule is delivered. The patched core records
Sub execution PCs; the runner captures Sub Program RAM at the observed
$010000 entry and writes a self-describing trace.json.
"""
import ctypes as c
import hashlib
import json
import sys
from pathlib import Path
from wordram_trace import decode_events

run = Path(sys.argv[1]).resolve()
cue = Path(sys.argv[2]).resolve()
core_path = Path(sys.argv[3]).resolve()
hook_path = Path(sys.argv[4]).resolve()
bios_path = Path(sys.argv[5]).resolve()
out = Path(sys.argv[6]).resolve()
max_frames = int(sys.argv[7]) if len(sys.argv) > 7 else 40000
schedule_path = Path(sys.argv[8]).resolve() if len(sys.argv) > 8 else None
schedule = (json.loads(schedule_path.read_text(encoding='utf-8')) if schedule_path else
            [[300, 305, 3], [500, 505, 8], [17700, 17705, 3], [18600, 18605, 1]])
if (not isinstance(schedule, list) or any(not isinstance(item, list) or len(item) != 3 or
        any(type(value) is not int for value in item) or not 0 <= item[0] <= item[1] or
        not 0 <= item[2] <= 15 for item in schedule)):
    raise ValueError('invalid input schedule')
pressed_frames = {(f, button) for start, end, button in schedule for f in range(start, end + 1)}
out.mkdir(parents=True, exist_ok=True)

core = c.CDLL(str(core_path))
tracker = c.CDLL(str(hook_path))
system_dir = run / 'system'
system_dir.mkdir(exist_ok=True)
(system_dir / 'bios_CD_J.bin').write_bytes(bios_path.read_bytes())
sysdir = str(system_dir).encode()

frame = 0
observed_inputs = set()
video_samples = {}
pixel_format = 0
ENV = c.CFUNCTYPE(c.c_bool, c.c_uint, c.c_void_p)
VIDEO = c.CFUNCTYPE(None, c.c_void_p, c.c_uint, c.c_uint, c.c_size_t)
AUDIO = c.CFUNCTYPE(None, c.c_int16, c.c_int16)
BATCH = c.CFUNCTYPE(c.c_size_t, c.c_void_p, c.c_size_t)
POLL = c.CFUNCTYPE(None)
INPUT = c.CFUNCTYPE(c.c_int16, c.c_uint, c.c_uint, c.c_uint, c.c_uint)


class Info(c.Structure):
    _fields_ = [('path', c.c_char_p), ('data', c.c_void_p),
                ('size', c.c_size_t), ('meta', c.c_char_p)]


class TraceEvent(c.Structure):
    _fields_ = [(name, c.c_uint32) for name in
                ('kind', 'frame', 'sequence', 'cpu', 'address', 'value', 'width',
                 'main_exec_pc', 'sub_exec_pc')] + [('state', c.c_uint32 * 45)]


@ENV
def env(cmd, data):
    if cmd in (9, 31):
        c.cast(data, c.POINTER(c.c_char_p))[0] = sysdir
        return True
    if cmd == 10:
        global pixel_format
        pixel_format = c.cast(data, c.POINTER(c.c_uint))[0]
        return True
    if cmd == 3:
        c.cast(data, c.POINTER(c.c_bool))[0] = False
        return True
    return False


@VIDEO
def video(data, width, height, pitch):
    # Retain unmodified libretro scanlines for independent replay comparison.
    if data and frame >= 148000 and (frame % 100 == 0 or frame == max_frames - 1):
        raw = c.string_at(data, pitch * height)
        name = f'video-{frame}.bin'
        (out / name).write_bytes(raw)
        video_samples[name] = dict(width=width, height=height, pitch=pitch,
                                   format=pixel_format, sha256=hashlib.sha256(raw).hexdigest())


@AUDIO
def audio(left, right):
    pass


@BATCH
def batch(data, count):
    return count


@POLL
def poll():
    pass


@INPUT
def input_state(port, device, index, button):
    if port != 0 or device != 1:
        return 0
    pressed = (frame, button) in pressed_frames
    if pressed:
        observed_inputs.add((frame, button))
    return int(pressed)


for name, callback in [('environment', env), ('video_refresh', video),
                       ('audio_sample', audio), ('audio_sample_batch', batch),
                       ('input_poll', poll), ('input_state', input_state)]:
    getattr(core, 'retro_set_' + name)(callback)

tracker.hook.argtypes = [c.c_int, c.c_int, c.c_uint, c.c_uint]
tracker.sub_entry_seen.restype = c.c_uint
tracker.sub_entry_count.restype = c.c_uint
tracker.sub_entry_pc.argtypes = [c.c_uint]
tracker.sub_entry_pc.restype = c.c_uint
tracker.sub_initial_count.restype = c.c_uint
tracker.sub_initial_pc.argtypes = [c.c_uint]
tracker.sub_initial_pc.restype = c.c_uint
tracker.sub_hit.argtypes = [c.c_uint]
tracker.sub_hit.restype = c.c_uint
tracker.sub_total.restype = c.c_uint
core.set_cpu_hook.argtypes = [c.c_void_p]
core.set_cpu_hook(c.cast(tracker.hook, c.c_void_p))
tracker.wordram_trace_init.argtypes = [c.c_void_p, c.c_void_p, c.c_void_p]
tracker.wordram_trace_init(c.cast(core.wordram_trace_snapshot, c.c_void_p),
                          c.cast(core.wordram_trace_mode, c.c_void_p),
                          c.cast(core.wordram_trace_copy_main, c.c_void_p))
tracker.wordram_trace_target_boot.argtypes = [c.c_uint]
tracker.wordram_trace_target_boot(bool(schedule_path))
tracker.wordram_trace_frame.argtypes = [c.c_uint]
tracker.wordram_trace_events.restype = c.POINTER(TraceEvent)
tracker.wordram_trace_count.restype = c.c_uint
tracker.wordram_trace_dropped.restype = c.c_uint
tracker.wordram_trace_request_seen.restype = c.c_uint
tracker.wordram_trace_header_seen.restype = c.c_uint
tracker.wordram_trace_point_hits.argtypes = [c.c_uint]
tracker.wordram_trace_point_hits.restype = c.c_uint
tracker.wordram_trace_header_ram.restype = c.c_void_p
tracker.wordram_trace_header_size.restype = c.c_uint
tracker.wordram_trace_btl_request_ram.restype = c.c_void_p
tracker.wordram_trace_btl_request_size.restype = c.c_uint
tracker.wordram_trace_after_ram.restype = c.c_void_p
tracker.wordram_trace_after_size.restype = c.c_uint
core.copy_sub_prg_ram.argtypes = [c.c_void_p, c.c_uint]
core.copy_sub_prg_ram.restype = None
core.retro_get_memory_data.argtypes = [c.c_uint]
core.retro_get_memory_data.restype = c.c_void_p
core.retro_get_memory_size.argtypes = [c.c_uint]
core.retro_get_memory_size.restype = c.c_size_t

core.retro_init()
core.retro_load_game.argtypes = [c.POINTER(Info)]
core.retro_load_game.restype = c.c_bool
info = Info(str(cue).encode(), None, 0, None)
if not core.retro_load_game(c.byref(info)):
    raise RuntimeError('libretro failed to load rebuilt CUE')
main_ram = core.retro_get_memory_data(2)
if not main_ram or core.retro_get_memory_size(2) != 65536:
    raise RuntimeError('unexpected main RAM mapping')

repo = Path(__file__).resolve().parents[1]
overlay_hashes = {}
inventory = json.loads((repo / 'reference/inventory.json').read_text())['files']
for entry in inventory:
    if entry['length'] == 48384:
        data = (repo / 'extracted/full/files' / entry['filename']).read_bytes()
        overlay_hashes[hashlib.sha256(data).hexdigest()] = entry['filename']
overlay_events = []

hit_names = ['low_entry_000000', 'low_000314', 'low_0012d2', 'low_0013a6',
             'srun_entry_010000', 'srun_010314', 'srun_0112d2', 'srun_0113a6',
             'srun_cold_01138a', 'srun_call_011394', 'srun_call_01139c']
hit_counts = [0] * 11
hit_frames = [None] * 11
entry_frame = None
entry_seen = False
module_frame = None
module_subram = None
samples = {}
sample_frames = {0, 1, 67, 892, 1091, 18895, 18797}
last_frame = 0

try:
    for frame in range(max_frames):
        tracker.wordram_trace_frame(frame)
        core.retro_run()
        last_frame = frame
        if frame in sample_frames:
            sample = c.create_string_buffer(0x80000)
            core.copy_sub_prg_ram(sample, 0x80000)
            samples[frame] = hashlib.sha256(sample.raw).hexdigest()
            (out / f'subram-{frame}.bin').write_bytes(sample.raw)
        if frame % 60 == 0:
            raw_ram = c.string_at(main_ram, 65536)
            guest_ram = bytearray(raw_ram)
            guest_ram[::2], guest_ram[1::2] = raw_ram[1::2], raw_ram[::2]
            overlay = overlay_hashes.get(hashlib.sha256(guest_ram[:48384]).hexdigest())
            if overlay and (not overlay_events or overlay_events[-1][1] != overlay):
                overlay_events.append([frame, overlay])
        if tracker.sub_entry_seen() and not entry_seen:
            entry_seen = True
            entry_frame = frame
        for i in range(11):
            count = int(tracker.sub_hit(i))
            if count > hit_counts[i]:
                hit_counts[i] = count
                if hit_frames[i] is None:
                    hit_frames[i] = frame
        if hit_counts[4] and module_frame is None:
            module_frame = frame
            buffer = c.create_string_buffer(0x80000)
            core.copy_sub_prg_ram(buffer, 0x80000)
            module_subram = buffer.raw
            (out / 'subram-module.bin').write_bytes(module_subram)
        if (not schedule_path and all(hit_frames[i] is not None for i in (5, 6, 7)) and
                tracker.wordram_trace_request_seen() and tracker.wordram_trace_header_seen()):
            break
finally:
    try:
        core.retro_unload_game()
    finally:
        core.retro_deinit()

raw_events = tracker.wordram_trace_events()
event_count = int(tracker.wordram_trace_count())
watched_addresses = set()


def observations():
    """Decode one snapshot at a time to avoid a second full event list."""
    for index in range(event_count):
        event = raw_events[index]
        if event.kind in (2, 5, 6):
            watched_addresses.add(event.address)
        yield {name: int(getattr(event, name)) for name in
               ('kind', 'frame', 'sequence', 'cpu', 'address', 'value', 'width',
                'main_exec_pc', 'sub_exec_pc')} | {'state': list(event.state)}


header_size = int(tracker.wordram_trace_header_size())
header_raw = c.string_at(tracker.wordram_trace_header_ram(), header_size) if header_size else b''
wordram = decode_events(observations(), inventory, header_raw, int(tracker.wordram_trace_dropped()),
                        target_boot=bool(schedule_path))
event_path = out / 'wordram-events.json'
rows = wordram.pop('events')
event_hash = hashlib.sha256()
with event_path.open('wb') as stream:
    # Preserve compact JSON framing across chunk boundaries.
    stream.write(b'[')
    event_hash.update(b'[')
    for start in range(0, len(rows), 4096):
        chunk = json.dumps(rows[start:start + 4096], separators=(',', ':'))[1:-1].encode()
        if start:
            chunk = b',' + chunk
        stream.write(chunk)
        event_hash.update(chunk)
    stream.write(b']\n')
    event_hash.update(b']\n')
del rows
if header_raw:
    (out / 'wordram-header-mainram.bin').write_bytes(header_raw)
for label in ('btl_request', 'after'):
    size = int(getattr(tracker, 'wordram_trace_' + label + '_size')())
    if size:
        data = c.string_at(getattr(tracker, 'wordram_trace_' + label + '_ram')(), size)
        path = out / ('wordram-' + label.replace('_', '-') + '-mainram.bin')
        path.write_bytes(data)
        wordram[label + '_mainram_file'] = path.name
        wordram[label + '_mainram_sha256'] = hashlib.sha256(data).hexdigest()
wordram.update(events_file=event_path.name, events_sha256=event_hash.hexdigest(),
               event_count=event_count, request_seen=bool(tracker.wordram_trace_request_seen()),
               header_seen=bool(tracker.wordram_trace_header_seen()),
               watched_point_counts={key: int(tracker.wordram_trace_point_hits(i))
                                     for i, key in enumerate(('010124', '0102a8', '006072'))},
               watched_addresses=sorted(watched_addresses))

report = {
    'entry_frame': entry_frame,
    'entry_seen': entry_seen,
    'entry_pcs': [int(tracker.sub_entry_pc(i)) for i in range(int(tracker.sub_entry_count()))],
    'hit_names': hit_names,
    'hit_counts': hit_counts,
    'hit_frames': hit_frames,
    'initial_pcs': [int(tracker.sub_initial_pc(i)) for i in range(int(tracker.sub_initial_count()))],
    'last_frame': last_frame,
    'module_frame': module_frame,
    'module_subram_sha256': hashlib.sha256(module_subram).hexdigest() if module_subram is not None else None,
    'observed_inputs': sorted(observed_inputs),
    'overlay_events': overlay_events,
    'video_samples': video_samples,
    'samples': samples,
    'sub_total': int(tracker.sub_total()),
    'wordram_trace': wordram,
}
(out / 'trace.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n')
if module_subram is None:
    raise RuntimeError('SRUN_S entry $010000 was not observed within frame budget')
print(f"SUBCPU TRACE ran to frame {last_frame}; module={module_frame}; hits={hit_counts}")
