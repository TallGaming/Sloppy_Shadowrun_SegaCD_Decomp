# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 8 of 16, Phase 2: 6 routines in 5 new sources, 12 spans and 1256 bytes. The pilot and 7109 assembly units cover 7110 spans and 575938 bytes from 1335 sources.
- Cycles 1–8 added 65 routines, 63 new sources, 272 spans and 15158 bytes.
- **7110 total** accepted spans; total authored coverage is 575938 bytes from 1335 source files.
- Strict mapped game code is 575824 / 1603072 bytes (35.92%). Cataloged-body overlap is 573128 / 1355508 (42.28%). Unique source coverage is 139168 / 328340 (42.39%).
- The full queue has 14389 entries and 8558 closed identities, with no active claims. Track D has 422 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `ee757c159d0fc01b69768fb5bf2fd4797e354a48fdde5484384564550e73aa2e`. Runtime was not run.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled; its extra entry needs a separate caller audit.
