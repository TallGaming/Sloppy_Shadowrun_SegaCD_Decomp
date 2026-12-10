# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 4 of 16, Phase 1: 15 routines in 15 new sources, 84 spans and 2970 bytes. The pilot and 7033 assembly units cover 7034 spans and 571708 bytes from 1303 sources.
- Cycles 1–4 added 32 routines, 31 new sources, 196 spans and 10928 bytes.
- **7034 total** accepted spans; total authored coverage is 571708 bytes from 1303 source files.
- Strict mapped game code is 571594 / 1603072 bytes (35.66%). Cataloged-body overlap is 568898 / 1355508 (41.97%). Unique source coverage is 137590 / 328340 (41.90%).
- The full queue has 14465 entries and 8482 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `3752cf3daa39498043c92fab58e4ac8338163f13b716a1c82373d0f4a403b084`. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled; its extra entry needs a separate caller audit.
