# Status - 2026-12-11

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 8216 assembly units cover 8217 spans and 687924 bytes from 1477 sources.
- **8217 total** accepted spans; total authored coverage is 687924 bytes from 1477 source files.
- Strict mapped game code is 687810 / 1603072 bytes (42.91%). Cataloged-body overlap is 583568 / 1355508 (43.05%). Unique source coverage is 155834 / 328340 (47.46%).
- The full queue has 14461 entries and 9665 closed identities, with no active claims. It includes 470 Track C2 callback candidates. Ownership remains open.
- Track C2 cycle 18 added 3 downstream marker routines, 33 spans and 594 bytes.
- The pilot and static ISO gates passed. All six gates and 227 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `8f9bca5b0dcd3b16bb44fab372249f31827a27c80b2b837d07500e74944e7dee`.
- A 40000-frame GX trace observed the SRUN_M to SRUN_A handoff in 2M mode. It did not observe a COM request or COM header copy. The mode at COM entry remains unproved.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. No in-file script producer has been proved. Unmapped and indirect writers remain unresolved.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
