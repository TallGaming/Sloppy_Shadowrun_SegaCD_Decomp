# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 4 of 24 added 7 Track D routines, 9 spans and 680 code bytes. Cycles 1–4 added 35 routines, 226 spans and 67422 bytes, including 9 disjoint-range units with preserved gaps.
- **6435 total** accepted spans; total authored coverage is 537912 bytes from 1233 source files.
- Strict mapped game code is 537798 / 1603072 bytes (33.55%). Cataloged-body overlap is 535102 / 1355508 (39.48%). Unique source bytes are 133244 / 328340 (40.58%).
- The full queue has 15064 entries, 7883 closed identities and no active claims. Track D has 429 unreviewed instances and 173 instances blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 610eaa8a60f2ee628c6753960746a7e8fec3c7eec671217e9b7cb48d2bb8ebd1.
- The hash-bound resolver has 1281 callback targets, 1318 possible edges and 43 unresolved scheduler writer sets. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites. Supplier attribution and record/resource bounds remain unproven.
