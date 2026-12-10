# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 9 of 24 added 2 Phase 3 routines, 6 spans and 376 code bytes. Cycles 1–9 added 75 routines in 74 sources, 629 spans and 90290 bytes, including 12 disjoint-range units with preserved gaps.
- **6838 total** accepted spans; total authored coverage is 560780 bytes from 1272 source files.
- Strict mapped game code is 560666 / 1603072 bytes (34.97%). Cataloged-body overlap is 557970 / 1355508 (41.16%). Unique source coverage is 136056 / 328340 (41.44%).
- The full queue has 14661 entries and 8286 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 882f9c351e2f48880280ad81346282c00516eb03008fd54c73c522b1040cc443.
- The hash-bound resolver has 1281 callback targets, 1318 possible edges and 43 unresolved scheduler writer sets. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites. Supplier attribution and record/resource bounds remain unproven.
