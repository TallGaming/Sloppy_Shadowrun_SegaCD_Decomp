# Handoff - 2026-12-11

The pilot and 8369 assembly units cover 8370 spans and 693106 bytes from 1497 sources. Track C2 cycle 22 added 6 routines, 24 spans and 848 bytes. Use this checkout and local reference paths. Never modify external files. Preserve both vendor modules and all listed protected families.

Strict mapped game code is 693096 / 1603072 bytes (43.24%). Cataloged-body overlap is 583568 / 1355508 (43.05%). Unique source coverage is 156578 / 328340 (47.69%).

The full queue has 14308 entries and 9818 closed identities, with no active claims. It includes 317 Track C2 callback candidates. Ownership remains open.

The pilot and static ISO gates passed. All six gates and 227 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 2196dec444094bec0c6d6dd7869ea14aaa9691661b8e285c8316fb398ff4070b. Doctor reports missing pinned Git Perl and a Python version warning.

## Track F storage and dispatch

The exact opcode-fetch signature occurs in 32 COM images. COM_10 has 118 contiguous table slots at `[0x15DE,0x17B6)`; 31 COM images use that layout. COM_68 has 116 slots at `[0x161E,0x17EE)`. The fetch reads a word opcode and a word argument, stores the advanced cursor, shifts the opcode word left two bits and calls through the table. It has no local bounds check.

COM_10 `+0x157C` copies ten longwords from Word RAM `$210000` to `$FFCE82`; `+0x1592` copies the first longword to `$FFC40C`. The loaded file and copied values remain unknown. Other writers advance or restore a cursor, derive `$210000`-relative pointers, or load mutable RAM. The 44 hash-verified game images contain 4781 literal `$FFC40C` references; 143 occur outside mapped instructions. No in-file script producer or reachable opcode edge was proved.

## Track E normal-input trace

The clean replay reached frame 130300 and dropped zero events. It first sampled an exact COM_11.P image at frame 128580; the exact load frame is not known. COM_11 SHA-256 is `5baaf2f24d9fa413f04f91ec5424c4aabec320aaed7d48dbc7074675de7b2cbb`. Header setup at `$FF157C` and loop entry `$FF158C` were observed at frame 128594 in 2M mode with mode-register value 1 and pending DMNA 0. The COM request and header-copy event were not captured. The trace saw `$010124` zero times, `$0102A8` 125340 times and `$006072` 95 times; their first sampled executions are not COM-specific.

CDC Word-RAM writes are logged only after a recognized COM request, so this replay has no such write evidence. Graphics-processor writes are not hooked; cell and dot CPU mappings can remain unresolved. In the pinned GX core, VDP DMA reads the 68K bus and writes VDP memory, not Word RAM. No BTL file, physical bank, header longword or `$FFC40C` value is attributed.

The ignored trace receipt is `build/runtime/subcpu-trace/run-prompt37-clean/receipt.json`; the input schedule is `build/runtime/subcpu-trace/run-prompt37-clean/guided-inputs.json`. Exploration checkpoints and screenshots are in `build/runtime/subcpu-trace/run-prompt37-explore/`.

## Next priorities

1. Locate the COM file-request path and record it before any Word RAM transfer.
2. Instrument CDC and graphics-processor writes plus cell and dot mappings; replay the saved inputs and inspect both physical banks through the header copy.
3. Bind the loaded script bytes to their disc source and cursor producer before promoting any Track F edge.
4. Preserve the four-word RAM-record test until the 32 unmapped possible direct-call sites in eight copies are classified.
