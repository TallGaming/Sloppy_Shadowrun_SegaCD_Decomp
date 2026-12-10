# Handoff — 2026-12-10

Marathon checkpoint: Cycle 9 of 24, Phase 3. Review Cycle 10 after verifying the committed HEAD and clean tree; stop if fewer than two clean candidates remain across all phases. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

Cycle 1 (`8ccc0ec`): Phase 1, 8 routines, 103 spans, 45430 bytes. Cycle 2 (`9810b8e`): Phase 1, 10 routines, 21 spans, 10734 bytes. Cycle 3 (`530c9c5`): Phase 1, 10 routines, 93 spans, 10578 bytes. Cycle 4 (`7789a5b`): Phase 1, 7 routines, 9 spans, 680 bytes. Cycle 5 (`7f39b5f`): Phase 2, 1 routine, 6 spans, 384 bytes; Phase 3, 7 routines, 37 spans, 1258 bytes. Cycle 6 (`f89ea20`): Phase 3, 2 routines, 2 spans, 140 bytes. Cycle 7 (`257b241`): Phase 3, 15 routines, 278 spans, 14224 bytes. Cycle 8 (`b4f57b3`): Phase 3, 13 routines, 74 spans, 6486 bytes. Cycle 9: Phase 3, 2 routines, 6 spans, 376 bytes. Total: 75 routines in 74 sources, 629 spans and 90290 bytes, including 12 disjoint-range units with preserved gaps.

Phase 1: 35 routines in 35 sources, 226 spans, 67422 bytes. Phase 2: 1 routine in 1 source, 6 spans, 384 bytes. Phase 3: 39 routines in 38 sources, 397 spans, 22484 bytes.

The pilot and 6837 assembly units cover 6838 spans and 560780 bytes from 1272 sources. Strict mapped game code is 560666 / 1603072 bytes (34.97%). Cataloged-body overlap is 557970 / 1355508 (41.16%). Unique source coverage is 136056 / 328340 (41.44%).

The full queue has 14661 entries and 8286 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes. These counts are not provenance proof.

All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `882f9c351e2f48880280ad81346282c00516eb03008fd54c73c522b1040cc443`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue Phase 3: rescan newly unlocked callers and remaining clean routines of at least 24 bytes. Review each occurrence separately; an unrooted or blocked identical copy does not qualify merely because another copy matched.
2. COM_10 +0x95B6 has unmapped possible direct calls from +0x9334 in its 30 copies; preserve it until classified. Other +0x476E copies lack equivalent Track D map bodies. COM_53 +0x8D86 has a mapped entry in its gap.
3. Preserve the four-word RAM-record test until the 32 unmapped possible calls in eight copies are classified.
