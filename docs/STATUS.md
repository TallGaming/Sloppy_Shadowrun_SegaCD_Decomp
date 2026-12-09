# Status — 2026-12-08

Assembly Matching + Integrated Code Mapping is active. Preserve `MSCDM.BIN`, `MSCDS.BIN`, `transfer_vdp_data`, and the blocked COM_50 renderer family. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- `tools.baseline verify`: four files, 92,983 ISO sectors, 450 trailing zero sectors. Raw-disc provenance is unresolved.
- `tools.baseline build-pilot`: the 734-byte pilot and all 859 assembly units match.
- `tools.baseline gate --static`: 190,429,184 ISO bytes, 190,297,426 non-target bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `881b3b5f2badba283e4ed96835356a090aa35af0c1c41fade3204b4f40b97505`.
- **860 total** accepted spans; total authored coverage is 131,758 bytes from 264 source files. The latest five sources add 158 spans and 21,604 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 20,669 entries, 2,309 closed identities and no active claims.
- All six requested gates passed, including 179 tests.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Runtime was not run. Supplier attribution is unverified.
- All 158 new spans have complete decoded CFGs and mapped direct callers. The fixed frame has three consistent entries; the record sequence has two. External helper variants remain preserved.
