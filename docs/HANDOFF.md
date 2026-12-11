# Handoff - 2026-12-11

The pilot and 8378 assembly units cover 8379 spans and 693734 bytes from 1506 sources. Track C2 cycle 23 added 9 routines, 9 spans and 628 bytes. Use this checkout and local reference paths. Never modify external files. Preserve both vendor modules and all listed protected families.

Strict mapped game code is 693724 / 1603072 bytes (43.27%). Cataloged-body overlap is 583568 / 1355508 (43.05%). Unique source coverage is 157206 / 328340 (47.88%).

The full queue has 14299 entries and 9827 closed identities, with no active claims. It includes 308 Track C2 callback candidates. Ownership remains open.

The pilot and static ISO gates passed. All six gates and 227 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 62685e063793745de60e0300380dad02ef98a77aa4209c00388d96b28892244a. Doctor reports missing pinned Git Perl and a Python version warning.

## Track F storage and dispatch

The exact opcode-fetch signature occurs in 32 COM images. COM_10 has 118 contiguous table slots at `[0x15DE,0x17B6)`; 31 COM images use that layout. COM_68 has 116 slots at `[0x161E,0x17EE)`. The fetch reads a word opcode and a word argument, stores the advanced cursor, shifts the opcode word left two bits and calls through the table. It has no local bounds check.

COM_10 `+0x157C` copies ten longwords from Word RAM `$210000` to `$FFCE82`; `+0x1592` copies the first longword to `$FFC40C`. The loaded file and copied values remain unknown. Other writers advance or restore a cursor, derive `$210000`-relative pointers, or load mutable RAM. The 44 hash-verified game images contain 4781 literal `$FFC40C` references; 143 occur outside mapped instructions. No in-file script producer or reachable opcode edge was proved.

## Track E normal-input trace

The clean replay reached frame 130300 and dropped zero events. It first sampled an exact COM_11.P image at frame 128580; the exact load frame is not known. COM_11 SHA-256 is `5baaf2f24d9fa413f04f91ec5424c4aabec320aaed7d48dbc7074675de7b2cbb`. Header setup at `$FF157C` and loop entry `$FF158C` were observed at frame 128594 in 2M mode with mode-register value 1 and pending DMNA 0. The COM request and header-copy event were not captured. The trace saw `$010124` zero times, `$0102A8` 125340 times and `$006072` 95 times; their first sampled executions are not COM-specific.

CDC Word-RAM writes are logged only after a recognized COM request, so this replay has no such write evidence. Graphics-processor writes are not hooked; cell and dot CPU mappings can remain unresolved. In the pinned GX core, VDP DMA reads the 68K bus and writes VDP memory, not Word RAM. No BTL file, physical bank, header longword or `$FFC40C` value is attributed.

A checkpoint replay that sampled every frame first saw the complete COM_11.P image at frame 128560. This does not prove the start of its load; the clean boot replay sampled the image every 60 frames and first identified it at frame 128580. The focused sample is `build/runtime/subcpu-trace/run-prompt37-frame-sample/first-full-com.json`.

At exploratory checkpoint frame 128720, the 40 bytes at `$FFCE82` were `002100280021156800213c120021518000214ad60021534000215026000000000021079a002101b2`; `$FFCEA2` held `$0021079A`, and the advanced `$FFC40C` cursor held `$0021004A`. At frame 129200 the same header remained and `$FFC40C` held `$00210070`. Both 2M checkpoints contain the complete 43008-byte `BTL_11.D` at Word RAM offset `$10000`; its SHA-256 is `c1bada735f9cccce18340e07f16153ae76848c9732daf1523698fe280bde78f9`. At frame 128720 the mode register was 2 with pending DMNA 1; at frame 129200 it was 1 with pending DMNA 0, so the main-CPU address was `$210000`. The positions are derived from the pinned state-save layout and 56 unique SRUN_S chunks. These are post-copy checkpoints; they do not prove the CD load or the bytes present during the earlier copy. The state audit receipt is `build/runtime/subcpu-trace/run-prompt37-state-audit/receipt.json`.

The ignored trace receipt is `build/runtime/subcpu-trace/run-prompt37-clean/receipt.json`; the input schedule is `build/runtime/subcpu-trace/run-prompt37-clean/guided-inputs.json`. Exploration checkpoints and screenshots are in `build/runtime/subcpu-trace/run-prompt37-explore/`.

## Next priorities

1. Locate the COM file-request path and record it before any Word RAM transfer.
2. Instrument CDC and graphics-processor writes plus cell and dot mappings; replay the saved inputs and inspect both physical banks through the header copy.
3. Bind the loaded script bytes to their disc source and cursor producer before promoting any Track F edge.
4. Preserve the four-word RAM-record test until the 32 unmapped possible direct-call sites in eight copies are classified.
