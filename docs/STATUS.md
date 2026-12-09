# Status — 2026-12-08

Assembly Matching + Integrated Code Mapping is active. Preserve `MSCDM.BIN`, `MSCDS.BIN`, `transfer_vdp_data`, and the blocked COM_50 renderer family and generic allocators. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- `tools.baseline verify`: four files, 92,983 ISO sectors, 450 trailing zero sectors. Raw-disc provenance is unresolved.
- `tools.baseline build-pilot`: the 734-byte pilot and all 1,043 assembly units match.
- `tools.baseline gate --static`: 190,429,184 ISO bytes, 190,277,354 non-target bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `443d3c736ddd736a41de3901e0e149a7732d6d178e9d6216f95ce6e65594174d`.
- **1044 total** accepted spans; total authored coverage is 151,830 bytes from 270 source files. The latest six sources add 184 spans and 20,072 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 20,485 entries, 2,493 closed identities and no active claims.
- All six requested gates passed, including 179 tests.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Runtime was not run. Supplier attribution is unverified.
- All 184 new spans have complete decoded CFGs, a mapped direct caller and no mapped mid-body entry. The indirect action callback, external display-helper variants and digit-input bounds remain unresolved.
