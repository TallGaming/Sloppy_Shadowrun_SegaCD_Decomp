# Status - 2026-12-11

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 8384 assembly units cover 8385 spans and 694710 bytes from 1512 sources.
- **8385 total** accepted spans; total authored coverage is 694710 bytes from 1512 source files.
- Strict mapped game code is 694700 / 1603072 bytes (43.34%). Cataloged-body overlap is 583568 / 1355508 (43.05%). Unique source coverage is 158182 / 328340 (48.18%).
- The full queue has 14292 entries and 9833 closed identities, with no active claims. It includes 301 Track C2 callback candidates. Ownership remains open.
- Track C2 cycle 24 added 6 script callbacks, 6 spans and 976 bytes.
- The pilot and static ISO gates passed. All six gates and 227 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 b1c78e61ca029984db400d3e0fe6493192796277a7330af3949c1fc3c7cb4586.
- A zero-drop normal-input replay sampled COM_11.P at frame 128580. A separate zero-drop checkpoint replay captured the BTL_11.D request and header store in 2M mode. The COM request and graphics-write window remain unproved.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. No in-file script producer has been proved. Unmapped and indirect writers remain unresolved.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
