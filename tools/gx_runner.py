"""Isolated libretro runner; no debugger, desktop, or guest-state writes."""
import ctypes as c
import json
import sys
from pathlib import Path

run = Path(sys.argv[1]).resolve()
cue = Path(sys.argv[2]).resolve()
pilot = Path(sys.argv[3]).read_bytes()
core = c.CDLL(str(run / 'source/genesis_plus_gx_libretro.dll'))
tracker = c.CDLL(str(run / 'hook.dll'))
sysdir = str(run / 'system').encode()
frame = 0
observed_inputs = set()
ENV = c.CFUNCTYPE(c.c_bool, c.c_uint, c.c_void_p)
VIDEO = c.CFUNCTYPE(None, c.c_void_p, c.c_uint, c.c_uint, c.c_size_t)
AUDIO = c.CFUNCTYPE(None, c.c_int16, c.c_int16)
BATCH = c.CFUNCTYPE(c.c_size_t, c.c_void_p, c.c_size_t)
POLL = c.CFUNCTYPE(None)
INPUT = c.CFUNCTYPE(c.c_int16, c.c_uint, c.c_uint, c.c_uint, c.c_uint)
class Info(c.Structure):
    _fields_ = [('path', c.c_char_p), ('data', c.c_void_p), ('size', c.c_size_t), ('meta', c.c_char_p)]
@ENV
def env(cmd, data):
    if cmd in (9, 31):
        c.cast(data, c.POINTER(c.c_char_p))[0] = sysdir
        return True
    if cmd == 10:
        return True
    if cmd == 3:
        c.cast(data, c.POINTER(c.c_bool))[0] = False
        return True
    return False
@VIDEO
def video(data, width, height, pitch):
    pass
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
    # libretro A is Genesis C; libretro Y is Genesis A.
    pressed = ((button == 3 and (300 <= frame < 306 or 17700 <= frame < 17706))
               or (button == 8 and 500 <= frame < 506)
               or (button == 1 and 18600 <= frame < 18606))
    if pressed:
        observed_inputs.add((frame, button))
    return int(pressed)
for name, cb in [('environment', env), ('video_refresh', video), ('audio_sample', audio),
                 ('audio_sample_batch', batch), ('input_poll', poll), ('input_state', input_state)]:
    getattr(core, 'retro_set_' + name)(cb)
core.set_cpu_hook.argtypes = [c.c_void_p]
core.set_cpu_hook(c.cast(tracker.hook, c.c_void_p))
core.retro_init()
core.retro_load_game.argtypes = [c.POINTER(Info)]
core.retro_load_game.restype = c.c_bool
info = Info(str(cue).encode(), None, 0, None)
if not core.retro_load_game(c.byref(info)):
    raise RuntimeError('libretro failed to load rebuilt CUE')
core.retro_get_memory_data.argtypes = [c.c_uint]
core.retro_get_memory_data.restype = c.c_void_p
core.retro_get_memory_size.argtypes = [c.c_uint]
core.retro_get_memory_size.restype = c.c_size_t
ram = core.retro_get_memory_data(2)
if not ram or core.retro_get_memory_size(2) != 65536:
    raise RuntimeError('unexpected main RAM mapping')
rawsig = bytearray(pilot[:16])
rawsig[::2], rawsig[1::2] = pilot[1:16:2], pilot[0:16:2]
sig = c.create_string_buffer(bytes(rawsig))
tracker.configure.argtypes = [c.c_void_p, c.c_void_p]
tracker.configure(ram, sig)
tracker.snapshot.restype = c.c_void_p
first = None
for frame in range(28000):
    core.retro_run()
    if tracker.hits() and first is None:
        first = frame
        (run / 'ram.bin').write_bytes(c.string_at(tracker.snapshot(), 65536))
    if first is not None and frame >= first + 120:
        break
if first is None:
    raise RuntimeError('pilot execution not observed within frame budget')
trace = [[tracker.pc(i), tracker.opcode(i)] for i in range(tracker.hits())]
(run / 'trace.json').write_text(json.dumps({'first_frame': first, 'last_frame': frame, 'trace': trace, 'observed_inputs': sorted(observed_inputs)}) + '\n')
core.retro_unload_game()
core.retro_deinit()
