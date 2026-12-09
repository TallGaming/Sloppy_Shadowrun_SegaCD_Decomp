# Status — 2026-12-09

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, preserved frame-transfer variants, and generic allocators. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- The baseline verified four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- The pilot and 1416 assembly units match their reference bytes.
- The static gate verified 190,429,184 ISO bytes and 190,245,336 non-target bytes. ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Initial gate receipt SHA-256: f77746a3396af5648f07851be27ee3b7796a1ef4b057ff6425691c5fede36fec.
- **1417 total** accepted spans; total authored coverage is 183,848 bytes from 282 source files. The latest six sources add 187 spans and 15,238 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 20,082 entries, 2,866 closed identities and no active claims.
- All six requested gates passed, including 179 tests.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Runtime was not run. Supplier attribution is unverified.
- All 187 new spans have complete decoded CFGs, mapped direct callers and no mapped mid-body entry. Panel lookup, digit and grid bounds remain unproven.
