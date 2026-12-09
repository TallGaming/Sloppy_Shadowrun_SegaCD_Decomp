# Status — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this checkout. Preserve `MSCDM.BIN` and `MSCDS.BIN`; never author or enroll them. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and configured BIOS.
- `tools.baseline verify`: four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- `tools.baseline build-pilot`: the 734-byte pilot and all 425 assembly units match their canonical bytes.
- `tools.baseline gate --static`: `STATIC WHOLE-DISC GATE VERIFIED`, 190,429,184 ISO bytes, 190,378,554 non-target bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`.
- **426 total** accepted spans; total authored coverage is 50,630 bytes. They use 250 source files. The two latest shared sources add 65 spans and 20,418 bytes.
- The census records 21,479 Ghidra entries and 3,320 exact-body groups. These do not establish a game-authored denominator. The queue has 21,227 entries, 1,875 closed identities and no active claims.

All six requested gates passed, including 179 tests. The static receipt is `build/disc/static/gate_receipt.json`, SHA-256 `61b54e8df5a10f55cc84ce3d673484bc1f5d35388528540422c144f69fde0243`.

## Warnings and open work

- Doctor reports missing pinned Git Perl. Python differs from the 3.13.14 headless-build pin. Neither finding invalidates the separately verified static gate.
- Runtime was not run. Supplier attribution and the complete game-authored denominator remain open.
- All 65 new spans have a mapped direct caller and no mapped external entry into the body. Additional call-like patterns in unknown regions remain unclassified.
