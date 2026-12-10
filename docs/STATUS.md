# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 7 of 16, Phase 1: 4 routines in 4 new sources, 4 spans and 178 bytes. The pilot and 7097 assembly units cover 7098 spans and 574682 bytes from 1330 sources.
- Cycles 1–7 added 59 routines, 58 new sources, 260 spans and 13902 bytes.
- **7098 total** accepted spans; total authored coverage is 574682 bytes from 1330 source files.
- Strict mapped game code is 574568 / 1603072 bytes (35.84%). Cataloged-body overlap is 571872 / 1355508 (42.19%). Unique source coverage is 138728 / 328340 (42.25%).
- The full queue has 14401 entries and 8546 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `e7bb6cc5b174f31ff36877e012205d9aad86d1a67bdb2361d4dd7e8e51358f08`. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled; its extra entry needs a separate caller audit.
