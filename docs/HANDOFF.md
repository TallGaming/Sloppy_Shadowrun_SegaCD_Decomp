# Handoff — 2026-12-10

Marathon checkpoint: Cycle 8 of 24, Phase 3. Review Cycle 9 after verifying the committed HEAD and clean tree; stop if fewer than two clean candidates remain across all phases. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

Cycle 1 (`8ccc0ec`): Phase 1, 8 routines, 103 spans, 45430 bytes. Cycle 2 (`9810b8e`): Phase 1, 10 routines, 21 spans, 10734 bytes. Cycle 3 (`530c9c5`): Phase 1, 10 routines, 93 spans, 10578 bytes. Cycle 4 (`7789a5b`): Phase 1, 7 routines, 9 spans, 680 bytes. Cycle 5 (`7f39b5f`): Phase 2, 1 routine, 6 spans, 384 bytes; Phase 3, 7 routines, 37 spans, 1258 bytes. Cycle 6 (`f89ea20`): Phase 3, 2 routines, 2 spans, 140 bytes. Cycle 7 (`257b241`): Phase 3, 15 routines, 278 spans, 14224 bytes. Cycle 8: Phase 3, 13 routines, 74 spans, 6486 bytes. Total: 73 routines, 623 spans and 89914 bytes, including 12 disjoint-range units with preserved gaps.

Phase 1: 35 routines, 226 spans, 67422 bytes. Phase 2: 1 routine, 6 spans, 384 bytes. Phase 3: 37 routines, 391 spans, 22108 bytes.

The pilot and 6831 assembly units cover 6832 spans and 560404 bytes from 1271 sources. Strict mapped game code is 560290 / 1603072 bytes (34.95%). Cataloged-body overlap is 557594 / 1355508 (41.14%). Unique source coverage is 136024 / 328340 (41.43%).

The full queue has 14667 entries and 8280 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes. These counts are not provenance proof.

All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `f0e7ba9d9cb84961d5065ec1c4a2ea517288b5e346bd72a7850b981211b44a94`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue Phase 3: rescan newly unlocked callers and remaining clean routines of at least 24 bytes. Review each occurrence separately; an unrooted or blocked identical copy does not qualify merely because another copy matched.
2. COM_10 +0x95B6 has unmapped possible direct calls from +0x9334 in its 30 copies; preserve it until classified. Other +0x476E copies lack equivalent Track D map bodies. COM_53 +0x8D86 has a mapped entry in its gap.
3. Preserve the four-word RAM-record test until the 32 unmapped possible calls in eight copies are classified.
