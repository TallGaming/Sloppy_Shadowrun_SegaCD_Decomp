# Status - 2026-12-11

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 8378 assembly units cover 8379 spans and 693734 bytes from 1506 sources.
- **8379 total** accepted spans; total authored coverage is 693734 bytes from 1506 source files.
- Strict mapped game code is 693724 / 1603072 bytes (43.27%). Cataloged-body overlap is 583568 / 1355508 (43.05%). Unique source coverage is 157206 / 328340 (47.88%).
- The full queue has 14299 entries and 9827 closed identities, with no active claims. It includes 308 Track C2 callback candidates. Ownership remains open.
- Track C2 cycle 23 added 9 record callbacks, 9 spans and 628 bytes.
- The pilot and static ISO gates passed. All six gates and 227 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 62685e063793745de60e0300380dad02ef98a77aa4209c00388d96b28892244a.
- A zero-drop normal-input replay sampled COM_11.P at frame 128580. Header setup at frame 128594 was in 2M mode. A later checkpoint header matches BTL_11.D; the request and file-to-bank attribution remain unproved.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. No in-file script producer has been proved. Unmapped and indirect writers remain unresolved.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
