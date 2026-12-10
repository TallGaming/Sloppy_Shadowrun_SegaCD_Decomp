# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, the VDP-transfer and renderer families, the locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- Marathon Cycle 1 of 16, Phase 1: 2 sources, 56 spans and 4080 bytes. The pilot and 6893 assembly units cover 6894 spans and 564860 bytes from 1274 sources.
- **6894 total** accepted spans; total authored coverage is 564860 bytes from 1274 source files.
- Strict mapped game code is 564746 / 1603072 bytes (35.23%). Cataloged-body overlap is 562050 / 1355508 (41.46%). Unique source coverage is 136200 / 328340 (41.48%).
- The full queue has 14605 entries and 8342 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes.
- All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `9fcbf3533698c9ed734bea8f16d73b613bb0836a739312d19003dca2a2bbf5ab`. Runtime was not run.
- The hash-bound resolver has 1281 callback targets, 1318 possible edges and 43 unresolved scheduler writer sets.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and was not enrolled in Cycle 1. Its extra entry needs a separate caller audit.
