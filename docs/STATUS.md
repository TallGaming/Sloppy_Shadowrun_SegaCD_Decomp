# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 3 of 24 added 10 Track D routines, 93 spans and 10578 code bytes. Cycles 1–3 added 28 routines, 217 spans and 66742 bytes, including 7 disjoint-range units with preserved gaps.
- **6426 total** accepted spans; total authored coverage is 537232 bytes from 1226 source files.
- Strict mapped game code is 537118 / 1603072 bytes (33.51%). Cataloged-body overlap is 534422 / 1355508 (39.43%). Unique source bytes are 132688 / 328340 (40.41%).
- The full queue has 15073 entries, 7874 closed identities and no active claims. Track D has 438 unreviewed instances and 173 instances blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 109a364ff28a3aa7c239e88cf5e2c13b0ffb946106e874319b637cdbd84a6b62.
- The hash-bound resolver has 1281 callback targets, 1318 possible edges and 43 unresolved scheduler writer sets. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites. Supplier attribution and record/resource bounds remain unproven.
