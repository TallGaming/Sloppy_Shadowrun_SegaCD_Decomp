# Status — 2026-12-09

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- The baseline verified four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- The pilot and 1974 assembly units match their reference bytes.
- The static gate verified 190,429,184 ISO bytes and 190,213,106 non-target bytes. ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Initial gate receipt SHA-256: 94e5b29b1855e55380437e80732674f74d8e8df932d991ecd9946dd7710f6c97.
- **1975 total** accepted spans; total authored coverage is 216,078 bytes from 300 source files. The latest six sources add 189 spans and 9,000 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 19,524 entries, 3,424 closed identities and no active claims.
- All six requested gates passed, including 184 tests. Batch claim and close took 1.32 and 0.69 seconds for 189 entries.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Runtime was not run. Supplier attribution is unverified.
- All 189 new spans have complete single-entry decoded CFGs, mapped direct callers, no vendor hits, no earlier manifest overlaps and no explicit STUCK range conflicts. Record, list, panel and table bounds remain unproven.
