# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 3 of 16, Phase 1: 5 routines in 5 new sources, 5 spans and 128 bytes. The pilot and 6949 assembly units cover 6950 spans and 568738 bytes from 1288 sources.
- Cycles 1–3 added 17 routines, 16 new sources, 112 spans and 7958 bytes.
- **6950 total** accepted spans; total authored coverage is 568738 bytes from 1288 source files.
- Strict mapped game code is 568624 / 1603072 bytes (35.47%). Cataloged-body overlap is 565928 / 1355508 (41.75%). Unique source coverage is 136880 / 328340 (41.69%).
- The full queue has 14549 entries and 8398 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `a20f8fd2738aff49a18adc1f2134e7aefb0fe6f9e50ec4e471902695838557ac`. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled; its extra entry needs a separate caller audit.
