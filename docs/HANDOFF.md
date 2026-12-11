# Handoff — 2026-12-11

The pilot and 7423 assembly units cover 7424 spans and 579680 bytes from 1347 sources. The Track E tooling change added no assembly spans. Use this checkout and local reference paths. Never modify external files. Preserve both vendor modules and all listed protected families.

Strict mapped game code is 579566 / 1603072 bytes (36.15%). Cataloged-body overlap is 576870 / 1355508 (42.56%). Unique source coverage is 139308 / 328340 (42.43%).

The full queue has 15255 entries and 8872 closed identities, with no active claims. Track C2 adds 1180 callback identities in 237 distinct bodies. These include 1178 contiguous and two disjoint bodies; 10 are multi-entry. Their ranges cover 146236 distinct image bytes. Check ownership and all holds before enrollment.

All six gates and 227 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `dd71777efe64ac29f64801fd531b986c80a38646c535d49f902a188d7835a8a8`. Doctor reports missing pinned Git Perl and a Python version warning.

## Track F storage and dispatch

The exact opcode-fetch signature occurs in 32 COM images. COM_10 has 118 contiguous table slots at `[0x15DE,0x17B6)`; 31 COM images use that layout. COM_68 has 116 slots at `[0x161E,0x17EE)`. The fetch reads a word opcode and a word argument, stores the advanced cursor, shifts the opcode word left two bits and calls through the table. It has no local bounds check.

COM_10 `+0x157C` copies ten longwords from Word RAM `$210000` to `$FFCE82`; `+0x1592` copies the first longword to `$FFC40C`. Other writers advance or restore a cursor, derive `$210000`-relative pointers, or load mutable RAM. The 44 hash-verified game images contain 4781 literal `$FFC40C` references; 143 occur outside mapped instructions. No in-file script producer or reachable opcode edge was proved. Indirect aliases and unmapped regions remain open. The `$23E700` immediate in the COM_42 family is a separate Word-RAM buffer use and is not evidence for the COM_10 dispatcher.

## Track E mode and trace

SRUN_M `+0x6054` requests and waits for 1M mode; `+0x6070` requests and waits for 2M mode. SRUN_S changes the mode bit at `+0x0078` and `+0x00A0`. SRUN_A `+0x42C4` tests the RET bit; SRUN_M `+0x5748` and SRUN_A `+0x413A` hand off through `$204404`. These paths do not yet prove the mode at a COM entry.

The bounded 40000-frame GX trace saw SRUN_M hand off to SRUN_A in 2M mode at frame 18793. It saw `$0102A8` 37444 times and `$006072` 63 times, but not `$010124`, a COM request or the COM header copy. No event was dropped. The first actual COM file and its Word-RAM writes remain unobserved. Do not infer COM mode or script bytes from the SRUN_A handoff.

The local ignored receipt is `build/runtime/subcpu-trace/run-7mlud17p/receipt.json`, SHA-256 `21cd811532842afaeb6b6670542f1a3927a03e78d4fef72fb091555326e3ca8f`. Its event file SHA-256 is `f7e7625d63f82020009de77f2fd725695e1b4a5bd65bbe4472cab76ec77d5568`.

## Next priorities

1. Review eligible Track C2 callbacks and match only those with established game ownership.
2. Reach an actual COM request with normal inputs, then inspect the file-hash-bound trace and physical-bank writes through its header copy.
3. Bind the loaded script bytes to their disc source and cursor producer before promoting any Track F edge.
4. Preserve the four-word RAM-record test until the 32 unmapped possible direct-call sites in eight copies are classified.
