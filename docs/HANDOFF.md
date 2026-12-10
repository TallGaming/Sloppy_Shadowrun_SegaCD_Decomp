# Handoff — 2026-12-10

Marathon checkpoint: Cycle 2 of 24, Phase 1. Continue with Cycle 3 after verifying the committed HEAD and clean tree. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

Cycle 1 (`8ccc0ec`) added 8 routines, 103 spans and 45430 bytes. Cycle 2 added 10 routines, 21 spans and 10734 bytes. Total: 18 routines, 124 spans and 56164 bytes, including one disjoint unit with two preserved six-byte gaps.

The pilot and 6332 assembly units cover 6333 spans and 526654 bytes from 1216 sources. Strict mapped game code is 526540 / 1603072 bytes (32.85%). Cataloged-body overlap is 523844 / 1355508 (38.65%). Unique source coverage is 131202 / 328340 (39.96%).

The full queue has 15166 entries and 7781 closed identities, with no active claims. Track D has 531 unreviewed instances and 173 blocked by enrolled envelopes. These counts are not provenance proof.

All six gates and 211 tests passed. The static gate reproduced canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `d13a5a6c8d40fac9fe152d466bece09ebfbae486d3721ff8a0aed599e7d5615d`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue Phase 1, ranking clean complete Track D bodies by mapped bytes. Recheck caller coverage, provenance, blockers, protected signatures and every shared copy.
2. COM_10 +0x95B6 has unmapped possible direct calls from +0x9334 in its 30 copies; preserve it until classified. COM_42 +0x476E has identical copies lacking equivalent Track D map bodies; preserve pending map evidence.
3. Preserve the four-word RAM-record test until the 32 unmapped possible calls in eight copies are classified.
