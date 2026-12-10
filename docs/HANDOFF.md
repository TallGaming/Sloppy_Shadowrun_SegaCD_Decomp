# Handoff — 2026-12-10

Marathon checkpoint: Cycle 7 of 24, Phase 3. Review Cycle 8 after verifying the committed HEAD and clean tree; stop if fewer than two clean candidates remain across all phases. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

Cycle 1 (`8ccc0ec`): Phase 1, 8 routines, 103 spans, 45430 bytes. Cycle 2 (`9810b8e`): Phase 1, 10 routines, 21 spans, 10734 bytes. Cycle 3 (`530c9c5`): Phase 1, 10 routines, 93 spans, 10578 bytes. Cycle 4 (`7789a5b`): Phase 1, 7 routines, 9 spans, 680 bytes. Cycle 5 (`7f39b5f`): Phase 2, 1 routine, 6 spans, 384 bytes; Phase 3, 7 routines, 37 spans, 1258 bytes. Cycle 6 (`f89ea20`): Phase 3, 2 routines, 2 spans, 140 bytes. Cycle 7: Phase 3, 15 routines, 278 spans, 14224 bytes. Total: 60 routines, 549 spans and 83428 bytes, including 9 disjoint-range units with preserved gaps.

The pilot and 6757 assembly units cover 6758 spans and 553918 bytes from 1258 sources. Strict mapped game code is 553804 / 1603072 bytes (34.55%). Cataloged-body overlap is 551108 / 1355508 (40.66%). Unique source coverage is 134698 / 328340 (41.02%).

The full queue has 14741 entries and 8206 closed identities, with no active claims. Track D has 429 unreviewed instances and 173 blocked by enrolled envelopes. These counts are not provenance proof.

All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `87620e59de774a1ba0a7b7ced4452cf9f2f9995400524fa862dc264df59108f3`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue Phase 3: rescan newly unlocked callers and remaining clean routines of at least 24 bytes. Review each occurrence separately; an unrooted or blocked identical copy does not qualify merely because another copy matched.
2. COM_10 +0x95B6 has unmapped possible direct calls from +0x9334 in its 30 copies; preserve it until classified. COM_42 +0x476E has identical copies lacking equivalent Track D map bodies. COM_53 +0x8D86 has a mapped entry in its gap.
3. Preserve the four-word RAM-record test until the 32 unmapped possible calls in eight copies are classified.
