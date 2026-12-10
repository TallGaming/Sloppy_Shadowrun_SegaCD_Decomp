# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 6 of 16, Phase 1: 8 routines in 8 new sources, 14 spans and 436 bytes. The pilot and 7093 assembly units cover 7094 spans and 574504 bytes from 1326 sources.
- Cycles 1–6 added 55 routines, 54 new sources, 256 spans and 13724 bytes.
- **7094 total** accepted spans; total authored coverage is 574504 bytes from 1326 source files.
- Strict mapped game code is 574390 / 1603072 bytes (35.83%). Cataloged-body overlap is 571694 / 1355508 (42.18%). Unique source coverage is 138550 / 328340 (42.20%).
- The full queue has 14405 entries and 8542 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `5e0434385946ec2fc049c5df1fb861a1a2a223c4152d30659b7a2ce3868ac086`. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled; its extra entry needs a separate caller audit.
