# Handoff — 2026-12-10

Marathon checkpoint: Cycle 3 of 24, Phase 1. Continue with Cycle 4 after verifying the committed HEAD and clean tree. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

Cycle 1 (`8ccc0ec`): 8 routines, 103 spans, 45430 bytes. Cycle 2 (`9810b8e`): 10 routines, 21 spans, 10734 bytes. Cycle 3: 10 routines, 93 spans, 10578 bytes. Total: 28 routines, 217 spans and 66742 bytes, including 7 disjoint-range units with preserved gaps.

The pilot and 6425 assembly units cover 6426 spans and 537232 bytes from 1226 sources. Strict mapped game code is 537118 / 1603072 bytes (33.51%). Cataloged-body overlap is 534422 / 1355508 (39.43%). Unique source coverage is 132688 / 328340 (40.41%).

The full queue has 15073 entries and 7874 closed identities, with no active claims. Track D has 438 unreviewed instances and 173 blocked by enrolled envelopes. These counts are not provenance proof.

All six gates and 211 tests passed. The static gate reproduced canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `109a364ff28a3aa7c239e88cf5e2c13b0ffb946106e874319b637cdbd84a6b62`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue Phase 1, ranking clean complete Track D bodies by mapped bytes. Recheck caller coverage, provenance, blockers, protected signatures, gap entries and every shared copy.
2. COM_10 +0x95B6 has unmapped possible direct calls from +0x9334 in its 30 copies; preserve it until classified. COM_42 +0x476E has identical copies lacking equivalent Track D map bodies. COM_53 +0x8D86 has a mapped entry in its gap; preserve pending corrected boundaries.
3. Preserve the four-word RAM-record test until the 32 unmapped possible calls in eight copies are classified.
