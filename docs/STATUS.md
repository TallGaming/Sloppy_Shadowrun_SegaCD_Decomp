# Status — 2026-12-09

Assembly Matching + Integrated Code Mapping is active. Preserve `MSCDM.BIN`, `MSCDS.BIN`, `transfer_vdp_data`, the blocked COM_50 renderer family, and generic allocators. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- `tools.baseline verify`: four files, 92,983 ISO sectors, 450 trailing zero sectors. Raw-disc provenance is unresolved.
- The initial `tools.baseline build-pilot` matched the pilot and all 1229 assembly units.
- The initial `tools.baseline gate --static` verified 190,429,184 ISO bytes, 190,260,574 non-target bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `773290a141a1d42502b2bc4b228a58810cc334ebf2d64e128d4b0af92b9652b7`.
- **1230 total** accepted spans; total authored coverage is 168,610 bytes from 276 source files. The latest six sources add 186 spans and 16,780 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 20,269 entries, 2,679 closed identities and no active claims.
- All six requested gates passed, including 179 tests.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Runtime was not run. Supplier attribution is unverified.
- All 186 new spans have complete decoded CFGs and mapped direct callers. The digit routine has two verified entries; the other five have no mapped mid-body entry. Display list and lookup input bounds remain unproven.
