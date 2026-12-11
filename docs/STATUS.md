# Status - 2026-12-11

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 8042 assembly units cover 8043 spans and 665480 bytes from 1424 sources.
- **8043 total** accepted spans; total authored coverage is 665480 bytes from 1424 source files.
- Strict mapped game code is 665366 / 1603072 bytes (41.51%). Cataloged-body overlap is 576870 / 1355508 (42.56%). Unique source coverage is 151046 / 328340 (46.00%).
- The full queue has 14635 entries and 9491 closed identities, with no active claims. It includes 560 Track C2 callback candidates. Ownership remains open.
- Track C2 cycle 11 added 6 matched routines, 8 spans and 1248 bytes.
- The pilot and static ISO gates passed. All six gates and 227 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `25d1aaad9e3b3ab19dd11d5a2f0becd1cc48152b62ee0593c534c6a6d2517028`.
- A 40000-frame GX trace observed the SRUN_M to SRUN_A handoff in 2M mode. It did not observe a COM request or COM header copy. The mode at COM entry remains unproved.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. No in-file script producer has been proved. Unmapped and indirect writers remain unresolved.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
