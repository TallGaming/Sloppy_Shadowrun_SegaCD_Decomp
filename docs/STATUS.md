# Status — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this checkout. Preserve `MSCDM.BIN` and `MSCDS.BIN`; never author or enroll them. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and configured BIOS.
- `tools.baseline verify`: four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- `tools.baseline build-pilot`: the 734-byte pilot and all 581 assembly units match their canonical bytes.
- `tools.baseline gate --static`: `STATIC WHOLE-DISC GATE VERIFIED`, 190,429,184 ISO bytes, 190,339,850 non-target bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`.
- **582 total** accepted spans; total authored coverage is 89,334 bytes. They use 255 source files. The latest three shared sources add 92 spans and 21,472 bytes.
- The census records 21,479 Ghidra entries and 3,320 exact-body groups. These do not establish a game-authored denominator. The full-rebuilt queue has 21,071 entries, 2,031 closed identities and no active claims.

The static receipt is `build/disc/static/gate_receipt.json`, SHA-256 `6debda646277d8310304dcab968f7315fdbb8cf22bba59a28d42b9c7bff22925`. All six requested gates passed, including 179 tests.

## Warnings and open work

- Doctor reports missing pinned Git Perl. Python differs from the 3.13.14 headless-build pin. Neither finding invalidates the separately verified static gate.
- Runtime was not run. Supplier attribution and the complete game-authored denominator remain open.
- All 92 new spans have complete decoded CFGs, mapped direct callers and no mapped mid-body entries. Their external relative helper bodies are identical across the applicable copies. Additional call-like patterns in unknown regions remain unclassified.
- Preserve the blocked `transfer_vdp_data` family.
