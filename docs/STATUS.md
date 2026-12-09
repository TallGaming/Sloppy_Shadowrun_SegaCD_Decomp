# Status — 2026-12-09

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, preserved frame-transfer variants, and generic allocators. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- The baseline verified four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- The pilot and 1785 assembly units match their reference bytes.
- The static gate verified 190,429,184 ISO bytes and 190,222,106 non-target bytes. ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Initial gate receipt SHA-256: a20d45beee2a205cb936def9b4ae951104e9f740925fa5c251917f9fa9e10246.
- **1786 total** accepted spans; total authored coverage is 207,078 bytes from 294 source files. The latest six sources add 184 spans and 10,664 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 19,713 entries, 3,235 closed identities and no active claims.
- All six requested gates passed, including 179 tests.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Runtime was not run. Supplier attribution is unverified.
- All 184 new spans have complete decoded CFGs, mapped direct callers and consistent entries. Record, grid, panel and table bounds remain unproven.
