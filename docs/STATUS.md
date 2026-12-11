# Status - 2026-12-11

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 8251 assembly units cover 8252 spans and 689814 bytes from 1483 sources.
- **8252 total** accepted spans; total authored coverage is 689814 bytes from 1483 source files.
- Strict mapped game code is 689700 / 1603072 bytes (43.02%). Cataloged-body overlap is 583568 / 1355508 (43.05%). Unique source coverage is 156158 / 328340 (47.56%).
- The full queue has 14426 entries and 9700 closed identities, with no active claims. It includes 435 Track C2 callback candidates. Ownership remains open.
- Track C2 cycle 19 added 6 script input callbacks, 35 spans and 1890 bytes.
- The pilot and static ISO gates passed. All six gates and 227 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `388ffe88d9cc1d3074dbe916486de6f0798604e759dddad6fb1f0edf8a770735`.
- A 40000-frame GX trace observed the SRUN_M to SRUN_A handoff in 2M mode. It did not observe a COM request or COM header copy. The mode at COM entry remains unproved.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. No in-file script producer has been proved. Unmapped and indirect writers remain unresolved.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
