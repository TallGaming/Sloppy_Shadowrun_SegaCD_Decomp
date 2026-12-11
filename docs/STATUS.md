# Status - 2026-12-11

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 8391 assembly units cover 8392 spans and 696168 bytes from 1519 sources.
- **8392 total** accepted spans; total authored coverage is 696168 bytes from 1519 source files.
- Strict mapped game code is 694700 / 1603072 bytes (43.34%). Cataloged-body overlap is 583568 / 1355508 (43.05%). Unique source coverage is 159640 / 328340 (48.62%). The historical game-code denominator excludes BTL images.
- The full queue has 14294 entries and 9840 closed identities, with no active claims. It includes 301 Track C2 callbacks and 2 conditional BTL_11 vector candidates. Ownership remains open.
- Track E cycle 1 added 7 battle-grid routines, 7 spans and 1458 bytes.
- The pilot and static ISO gates passed. All six gates and 239 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 33c0f7e78efd8e05129fec9db8d70b5080ca68a50ac90812e66c0e19c51c4840.
- A zero-drop clean boot replay captured the COM_11.P and BTL_11.D requests and all 21504 BTL word writes. No CPU, Z80, CDC or CD-graphics write overlapped the loaded BTL before the header copy. The trace sets $FFCEA2 to $0021079A and $FFC40C to $00210028.
- Track E binds this single pair and records 10 conditional call edges. Nine rooted BTL vector bodies total 1600 bytes; seven are enrolled. Two call sites in an unsupported block and all sibling pairs remain excluded.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. Their corresponding BTL first pointers target in-file offsets +0x28 in 31 files and +0x24 in BTL_68.D. Only the COM_11.P to BTL_11.D load and copy are runtime-proved. Script boundaries and opcode reachability remain open.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
