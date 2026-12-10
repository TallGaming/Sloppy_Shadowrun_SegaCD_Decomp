# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 5 of 16, Phase 1: 15 routines in 15 new sources, 46 spans and 2360 bytes. The pilot and 7079 assembly units cover 7080 spans and 574068 bytes from 1318 sources.
- Cycles 1–5 added 47 routines, 46 new sources, 242 spans and 13288 bytes.
- **7080 total** accepted spans; total authored coverage is 574068 bytes from 1318 source files.
- Strict mapped game code is 573954 / 1603072 bytes (35.80%). Cataloged-body overlap is 571258 / 1355508 (42.14%). Unique source coverage is 138270 / 328340 (42.11%).
- The full queue has 14419 entries and 8528 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `6c978d63bd58c96a61b9f10f112bbd1aa5f4e309c859503a29a07e8c597e6cbd`. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled; its extra entry needs a separate caller audit.
