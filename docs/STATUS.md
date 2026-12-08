# Status — 2026-12-08

Assembly Matching + Integrated Code Mapping is active. This is the authoritative checkout. Preserve `MSCDM.BIN` and `MSCDS.BIN`; never author or enroll them. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and configured BIOS.
- `tools.baseline verify`: four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- `tools.baseline build-pilot`: the 734-byte pilot and all 360 assembly units match their canonical bytes.
- `tools.baseline gate --static`: `STATIC WHOLE-DISC GATE VERIFIED`, 190,429,184 ISO bytes, 190,398,972 non-target bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`.
- Stage-f code-map, census and queue checks passed. The full test suite passed 179 tests.
- **361 total** accepted spans; total authored coverage is 30,212 bytes. They use 248 source files. Three shared sources add 113 spans and 5,108 bytes.
- The census records 21,479 Ghidra entries and 3,320 exact-body groups. These do not establish a game-authored denominator. The queue has 21,292 entries, 1,844 closed identities and no active claims.

All six requested gates passed. The static receipt is `build/disc/static/gate_receipt.json`, SHA-256 `529683e132b953f8911480f870ab6d927d9d539319c6e0997bee3f1248b2acbd`.

## Warnings and open work

- Doctor reports missing pinned Git Perl. Python differs from the 3.13.14 headless-build pin. Neither finding invalidates the separately verified static gate.
- Runtime was not run. Supplier attribution and the complete game-authored denominator remain open.
- Every new span has a mapped direct caller. Additional call-like patterns occur in unmapped regions and need separate context validation.
