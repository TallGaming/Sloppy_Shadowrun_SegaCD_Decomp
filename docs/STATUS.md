# Status â€” 2026-12-11

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 7933 assembly units cover 7934 spans and 655394 bytes from 1375 sources.
- **7934 total** accepted spans; total authored coverage is 655394 bytes from 1375 source files.
- Strict mapped game code is 655280 / 1603072 bytes (40.88%). Cataloged-body overlap is 576870 / 1355508 (42.56%). Unique source coverage is 144928 / 328340 (44.14%).
- The full queue has 14745 entries and 9382 closed identities, with no active claims. It includes 670 Track C2 callback candidates. Ownership remains open.
- Track C2 cycle 5 added 3 shared routines, 73 spans and 4306 bytes.
- The pilot and static ISO gates passed. All six gates and 227 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `8dfb76501d921eb714c4050ec7ee599db37b78c0b75d639a31c9b8e0f6eb5474`.
- A 40000-frame GX trace observed the SRUN_M to SRUN_A handoff in 2M mode. It did not observe a COM request or COM header copy. The mode at COM entry remains unproved.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. No in-file script producer has been proved. Unmapped and indirect writers remain unresolved.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
