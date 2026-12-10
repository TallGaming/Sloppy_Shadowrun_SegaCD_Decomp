# Handoff — 2026-12-10

Marathon checkpoint: Cycle 4 of 24, Phase 1. Continue with Cycle 5 after verifying the committed HEAD and clean tree. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

Cycle 1 (`8ccc0ec`): 8 routines, 103 spans, 45430 bytes. Cycle 2 (`9810b8e`): 10 routines, 21 spans, 10734 bytes. Cycle 3 (`530c9c5`): 10 routines, 93 spans, 10578 bytes. Cycle 4: 7 routines, 9 spans, 680 bytes. Total: 35 routines, 226 spans and 67422 bytes, including 9 disjoint-range units with preserved gaps.

The pilot and 6434 assembly units cover 6435 spans and 537912 bytes from 1233 sources. Strict mapped game code is 537798 / 1603072 bytes (33.55%). Cataloged-body overlap is 535102 / 1355508 (39.48%). Unique source coverage is 133244 / 328340 (40.58%).

The full queue has 15064 entries and 7883 closed identities, with no active claims. Track D has 429 unreviewed instances and 173 blocked by enrolled envelopes. These counts are not provenance proof.

All six gates and 211 tests passed. The static gate reproduced canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `610eaa8a60f2ee628c6753960746a7e8fec3c7eec671217e9b7cb48d2bb8ebd1`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue Phase 1, ranking complete Track D bodies by mapped bytes. Recheck caller coverage, provenance, blockers, protected signatures, gap entries and every shared copy. Advance automatically when fewer than two clean Phase 1 candidates remain.
2. COM_10 +0x95B6 has unmapped possible direct calls from +0x9334 in its 30 copies; preserve it until classified. COM_42 +0x476E has identical copies lacking equivalent Track D map bodies. COM_53 +0x8D86 has a mapped entry in its gap.
3. Preserve the four-word RAM-record test until the 32 unmapped possible calls in eight copies are classified.
