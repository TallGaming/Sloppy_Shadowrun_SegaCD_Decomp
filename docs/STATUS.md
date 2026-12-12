# Status - 2026-12-12

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 8405 assembly units cover 8406 spans and 697772 bytes from 1524 sources.
- **8406 total** accepted spans; total authored coverage is 697772 bytes from 1524 source files.
- Strict mapped game code is 696304 / 1603072 bytes (43.44%). Cataloged-body overlap is 585172 / 1355508 (43.17%). Unique source coverage is 160272 / 328340 (48.81%). The historical game-code denominator excludes BTL images.
- The full queue has 14280 entries and 9854 closed identities, with no active claims. It includes 299 Track C2 callbacks and 2 conditional BTL_11 vector candidates. Ownership remains open.
- Track E cycle 1 added 7 battle-grid routines, 7 spans and 1458 bytes.
- Track C2 cycle 2 added one shared callback in 2 spans and 584 bytes.
- Four scene-state routines added 12 spans and 1020 bytes.
- The pilot and static ISO gates passed. All six gates and 239 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 b5c9dc1b4728bb48dfa6b0963c8b973b2dc497657f765bc926e0c3e633c9edd4.
- A zero-drop clean boot replay captured the COM_11.P and BTL_11.D requests and all 21504 BTL word writes. No CPU, Z80, CDC or CD-graphics write overlapped the loaded BTL before the header copy. The trace sets $FFCEA2 to $0021079A and $FFC40C to $00210028.
- Track E binds this single pair and records 10 conditional call edges. Nine rooted BTL vector bodies total 1600 bytes; seven are enrolled. Two call sites in an unsupported block and all sibling pairs remain excluded.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. Their corresponding BTL first pointers target in-file offsets +0x28 in 31 files and +0x24 in BTL_68.D. Only the COM_11.P to BTL_11.D load and copy are runtime-proved. Script boundaries and opcode reachability remain open.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
