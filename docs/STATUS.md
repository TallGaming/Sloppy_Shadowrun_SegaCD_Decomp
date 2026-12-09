# Status — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this checkout. Preserve `MSCDM.BIN` and `MSCDS.BIN`; never author or enroll them. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and configured BIOS.
- `tools.baseline verify`: four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- `tools.baseline build-pilot`: the 734-byte pilot and all 489 assembly units match their canonical bytes.
- `tools.baseline gate --static`: `STATIC WHOLE-DISC GATE VERIFIED`, 190,429,184 ISO bytes, 190,361,322 non-target bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`.
- **490 total** accepted spans; total authored coverage is 67,862 bytes. They use 252 source files. The latest two shared sources add 64 spans and 17,232 bytes.
- The census records 21,479 Ghidra entries and 3,320 exact-body groups. These do not establish a game-authored denominator. The queue has 21,163 entries, 1,939 closed identities and no active claims.

The static receipt is `build/disc/static/gate_receipt.json`, SHA-256 `60f469eb0e50f26a60e97852c1a11bc95b065960e9df182fdbcd7486d567a56f`. All six requested gates passed, including 179 tests.

## Warnings and open work

- Doctor reports missing pinned Git Perl. Python differs from the 3.13.14 headless-build pin. Neither finding invalidates the separately verified static gate.
- Runtime was not run. Supplier attribution and the complete game-authored denominator remain open.
- All 64 new spans have a mapped direct caller. The tilemap body has the verified alternate entry at +0x1C. Additional call-like patterns in unknown regions remain unclassified.
