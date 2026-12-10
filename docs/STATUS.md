# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 6 of 24 added 2 Phase 3 routines, 2 spans and 140 code bytes. Cycles 1–6 added 45 routines, 271 spans and 69204 bytes, including 9 disjoint-range units with preserved gaps.
- **6480 total** accepted spans; total authored coverage is 539694 bytes from 1243 source files.
- Strict mapped game code is 539580 / 1603072 bytes (33.66%). Cataloged-body overlap is 536884 / 1355508 (39.61%). Unique source bytes are 133904 / 328340 (40.78%).
- The full queue has 15019 entries, 7928 closed identities and no active claims. Track D has 429 unreviewed instances and 173 instances blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: c57e2b690b5b70d6d7dc12ce31f63a927d4fdbfdf8506bf8d9703149fd9b7ac7.
- The hash-bound resolver has 1281 callback targets, 1318 possible edges and 43 unresolved scheduler writer sets. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites. Supplier attribution and record/resource bounds remain unproven.
