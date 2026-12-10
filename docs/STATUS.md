# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 7 of 24 added 15 Phase 3 routines, 278 spans and 14224 code bytes. Cycles 1–7 added 60 routines, 549 spans and 83428 bytes, including 9 disjoint-range units with preserved gaps.
- **6758 total** accepted spans; total authored coverage is 553918 bytes from 1258 source files.
- Strict mapped game code is 553804 / 1603072 bytes (34.55%). Cataloged-body overlap is 551108 / 1355508 (40.66%). Unique source coverage is 134698 / 328340 (41.02%).
- The full queue has 14741 entries and 8206 closed identities, with no active claims. Track D has 429 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 87620e59de774a1ba0a7b7ced4452cf9f2f9995400524fa862dc264df59108f3.
- The hash-bound resolver has 1281 callback targets, 1318 possible edges and 43 unresolved scheduler writer sets. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites. Supplier attribution and record/resource bounds remain unproven.
