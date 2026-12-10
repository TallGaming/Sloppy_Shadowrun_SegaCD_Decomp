# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 2 of 16, Phase 1: 10 routines in 9 new sources, 51 spans and 3750 bytes. The pilot and 6944 assembly units cover 6945 spans and 568610 bytes from 1283 sources.
- Cycles 1–2 added 12 routines, 11 new sources, 107 spans and 7830 bytes.
- **6945 total** accepted spans; total authored coverage is 568610 bytes from 1283 source files.
- Strict mapped game code is 568496 / 1603072 bytes (35.46%). Cataloged-body overlap is 565800 / 1355508 (41.74%). Unique source coverage is 136752 / 328340 (41.65%).
- The full queue has 14554 entries and 8393 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `6063b881a1f668a575f37277104a625cfe140cc48b936acf969bbe4dab8b3a4b`. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled; its extra entry needs a separate caller audit.
