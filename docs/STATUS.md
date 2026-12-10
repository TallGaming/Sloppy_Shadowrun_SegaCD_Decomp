# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 5 of 24 added 8 routines, 43 spans and 1642 code bytes across the Phase 2 to Phase 3 transition. Cycles 1–5 added 43 routines, 269 spans and 69064 bytes, including 9 disjoint-range units with preserved gaps.
- **6478 total** accepted spans; total authored coverage is 539554 bytes from 1241 source files.
- Strict mapped game code is 539440 / 1603072 bytes (33.65%). Cataloged-body overlap is 536744 / 1355508 (39.60%). Unique source bytes are 133764 / 328340 (40.74%).
- The full queue has 15021 entries, 7926 closed identities and no active claims. Track D has 429 unreviewed instances and 173 instances blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 76e99918f40c92113b2d6722fef239a835b42fe557ea7183f1382448aea9be87.
- The hash-bound resolver has 1281 callback targets, 1318 possible edges and 43 unresolved scheduler writer sets. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites. Supplier attribution and record/resource bounds remain unproven.
