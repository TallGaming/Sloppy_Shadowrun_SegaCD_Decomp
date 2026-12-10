# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 2 of 24 added 10 Track D routines, 21 spans and 10734 code bytes. Cycles 1–2 added 18 routines, 124 spans and 56164 bytes; one unit has two preserved six-byte gaps.
- **6333 total** accepted spans; total authored coverage is 526654 bytes from 1216 source files.
- Strict mapped game code is 526540 / 1603072 bytes (32.85%). Cataloged-body overlap is 523844 / 1355508 (38.65%). Unique source bytes are 131202 / 328340 (39.96%).
- The full queue has 15166 entries, 7781 closed identities and no active claims. Track D has 531 unreviewed instances and 173 instances blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: d13a5a6c8d40fac9fe152d466bece09ebfbae486d3721ff8a0aed599e7d5615d.
- The hash-bound resolver has 1281 callback targets, 1318 possible edges and 43 unresolved scheduler writer sets. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites. Supplier attribution and record/resource bounds remain unproven.
