# Handoff — 2026-12-10

Marathon checkpoint: Cycle 5 of 24, Phase 3. Continue with Cycle 6 after verifying the committed HEAD and clean tree. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

Cycle 1 (`8ccc0ec`): Phase 1, 8 routines, 103 spans, 45430 bytes. Cycle 2 (`9810b8e`): Phase 1, 10 routines, 21 spans, 10734 bytes. Cycle 3 (`530c9c5`): Phase 1, 10 routines, 93 spans, 10578 bytes. Cycle 4 (`7789a5b`): Phase 1, 7 routines, 9 spans, 680 bytes. Cycle 5: Phase 2, 1 routine, 6 spans, 384 bytes; Phase 3, 7 routines, 37 spans, 1258 bytes. Total: 43 routines, 269 spans and 69064 bytes, including 9 disjoint-range units with preserved gaps.

The pilot and 6477 assembly units cover 6478 spans and 539554 bytes from 1241 sources. Strict mapped game code is 539440 / 1603072 bytes (33.65%). Cataloged-body overlap is 536744 / 1355508 (39.60%). Unique source coverage is 133764 / 328340 (40.74%).

The full queue has 15021 entries and 7926 closed identities, with no active claims. Track D has 429 unreviewed instances and 173 blocked by enrolled envelopes. These counts are not provenance proof.

All six gates and 211 tests passed. The static gate reproduced canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `76e99918f40c92113b2d6722fef239a835b42fe557ea7183f1382448aea9be87`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue Phase 3: rescan newly unlocked callers and all remaining clean routines of at least 24 bytes. Recheck caller coverage, provenance, blockers, protected signatures, gaps and every shared copy.
2. COM_10 +0x95B6 has unmapped possible direct calls from +0x9334 in its 30 copies; preserve it until classified. COM_42 +0x476E has identical copies lacking equivalent Track D map bodies. COM_53 +0x8D86 has a mapped entry in its gap.
3. Preserve the four-word RAM-record test until the 32 unmapped possible calls in eight copies are classified.
