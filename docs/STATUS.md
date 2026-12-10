# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 8 of 24 added 13 Phase 3 routines, 74 spans and 6486 code bytes. Cycles 1–8 added 73 routines, 623 spans and 89914 bytes, including 12 disjoint-range units with preserved gaps.
- **6832 total** accepted spans; total authored coverage is 560404 bytes from 1271 source files.
- Strict mapped game code is 560290 / 1603072 bytes (34.95%). Cataloged-body overlap is 557594 / 1355508 (41.14%). Unique source coverage is 136024 / 328340 (41.43%).
- The full queue has 14667 entries and 8280 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: f0e7ba9d9cb84961d5065ec1c4a2ea517288b5e346bd72a7850b981211b44a94.
- The hash-bound resolver has 1281 callback targets, 1318 possible edges and 43 unresolved scheduler writer sets. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites. Supplier attribution and record/resource bounds remain unproven.
