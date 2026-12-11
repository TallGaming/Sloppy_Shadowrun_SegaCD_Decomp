# Handoff - 2026-12-11

The pilot and 8384 assembly units cover 8385 spans and 694710 bytes from 1512 sources. Track C2 cycle 24 added 6 routines, 6 spans and 976 bytes. Use this checkout and local reference paths. Never modify external files. Preserve both vendor modules and all listed protected families.

Strict mapped game code is 694700 / 1603072 bytes (43.34%). Cataloged-body overlap is 583568 / 1355508 (43.05%). Unique source coverage is 158182 / 328340 (48.18%).

The full queue has 14292 entries and 9833 closed identities, with no active claims. It includes 301 Track C2 callback candidates. Ownership remains open.

The pilot and static ISO gates passed. All six gates and 227 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 b1c78e61ca029984db400d3e0fe6493192796277a7330af3949c1fc3c7cb4586. Doctor reports missing pinned Git Perl and a Python version warning.

## Track F storage and dispatch

The exact opcode-fetch signature occurs in 32 COM images. COM_10 has 118 contiguous table slots at `[0x15DE,0x17B6)`; 31 COM images use that layout. COM_68 has 116 slots at `[0x161E,0x17EE)`. The fetch reads a word opcode and a word argument, stores the advanced cursor, shifts the opcode word left two bits and calls through the table. It has no local bounds check.

COM_10 `+0x157C` copies ten longwords from Word RAM `$210000` to `$FFCE82`; `+0x1592` copies the first longword to `$FFC40C`. The captured BTL_11 example is described below; other file and copy bindings remain unproved. Other writers advance or restore a cursor, derive `$210000`-relative pointers, or load mutable RAM. The 44 hash-verified game images contain 4781 literal `$FFC40C` references; 143 occur outside mapped instructions. No in-file script producer or reachable opcode edge was proved.

## Track E normal-input trace

The clean replay reached frame 130300 and dropped zero events. It first sampled an exact COM_11.P image at frame 128580; the exact load frame is not known. COM_11 SHA-256 is `5baaf2f24d9fa413f04f91ec5424c4aabec320aaed7d48dbc7074675de7b2cbb`. Header setup at `$FF157C` and loop entry `$FF158C` were observed at frame 128594 in 2M mode with mode-register value 1 and pending DMNA 0. The COM request and header-copy event were not captured. The trace saw `$010124` zero times, `$0102A8` 125340 times and `$006072` 95 times; their first sampled executions are not COM-specific.

The clean boot trace logs Word-RAM writes only after a recognized COM request, so it has no such write evidence. Graphics-processor writes are not hooked; cell and dot CPU mappings can remain unresolved. In the pinned GX core, VDP DMA reads the 68K bus and writes VDP memory, not Word RAM.

A separate checkpoint replay triggered on the `BTL_11.D` request at `$01030A` and `$006072` at frame 128563. It observed 2M mode, mode register 2, pending DMNA 1 and Sub-CPU destination `$090000`. From frames 128578 to 128594, 21504 direct Sub-CPU word writes matched all 43008 canonical file bytes; physical mappings alternated across both 2M banks with zero unresolved writes. No CDC Word-RAM write was recorded in that interval. The subsequent copy used `$210000` in 2M mode, register 1, pending DMNA 0. This is a checkpoint replay; the unhooked graphics processor can still alter Word RAM between writes and copy. Later requests named `B_ICON.G`, `STATUS.G`, `MAP_02.D` and `E01_WK.G`; their complete writes were not captured. The verified write receipt is `build/runtime/subcpu-trace/run-prompt37-btl-write-audit/validated-receipt.json`.

A separate checkpoint replay with a diagnostic header hook captured `$FF1592` and the following instruction at frame 128594 with zero dropped events. At the copy completion `$FFCE82` held `002100280021156800213c120021518000214ad60021534000215026000000000021079a002101b2`, and `$FFCEA2` held `$0021079A`. The `$FFC40C` store changed its value from `$00211106` to `$00210028`. The mode register was 1 in 2M mode with pending DMNA 0. The capture is `build/runtime/subcpu-trace/run-prompt37-header-hook/receipt.json`; it is a checkpoint replay and does not establish the preceding device-write window.

A checkpoint replay that sampled every frame first saw the complete COM_11.P image at frame 128560. This does not prove the start of its load; the clean boot replay sampled the image every 60 frames and first identified it at frame 128580. The focused sample is `build/runtime/subcpu-trace/run-prompt37-frame-sample/first-full-com.json`.

At exploratory checkpoint frame 128720, the 40 bytes at `$FFCE82` were `002100280021156800213c120021518000214ad60021534000215026000000000021079a002101b2`; `$FFCEA2` held `$0021079A`, and the advanced `$FFC40C` cursor held `$0021004A`. At frame 129200 the same header remained and `$FFC40C` held `$00210070`. Both 2M checkpoints contain the complete 43008-byte `BTL_11.D` at Word RAM offset `$10000`; its SHA-256 is `c1bada735f9cccce18340e07f16153ae76848c9732daf1523698fe280bde78f9`. At frame 128720 the mode register was 2 with pending DMNA 1; at frame 129200 it was 1 with pending DMNA 0, so the main-CPU address was `$210000`. The positions are derived from the pinned state-save layout and 56 unique SRUN_S chunks. These are post-copy checkpoints; they do not prove the CD load or the bytes present during the earlier copy. The state audit receipt is `build/runtime/subcpu-trace/run-prompt37-state-audit/receipt.json`.

The ignored trace receipt is `build/runtime/subcpu-trace/run-prompt37-clean/receipt.json`; the input schedule is `build/runtime/subcpu-trace/run-prompt37-clean/guided-inputs.json`. Exploration checkpoints and screenshots are in `build/runtime/subcpu-trace/run-prompt37-explore/`.

## Next priorities

1. Locate the COM file-request path and record it before any Word RAM transfer.
2. Instrument CDC and graphics-processor writes plus cell and dot mappings; replay the saved inputs and inspect both physical banks through the header copy.
3. Bind the loaded script bytes to their disc source and cursor producer before promoting any Track F edge.
4. Preserve the four-word RAM-record test until the 32 unmapped possible direct-call sites in eight copies are classified.
