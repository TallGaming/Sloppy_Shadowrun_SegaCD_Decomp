# Status — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this checkout. Preserve `MSCDM.BIN`, `MSCDS.BIN` and the blocked `transfer_vdp_data` family. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and configured BIOS.
- `tools.baseline verify`: four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- `tools.baseline build-pilot`: the 734-byte pilot and all 701 assembly units match their canonical bytes.
- `tools.baseline gate --static`: 190,429,184 ISO bytes, 190,319,030 non-target bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256 `07d5015b4960905182e6e302b216ed51c270c3daf550396d2acc2554357d84cf`.
- **702 total** accepted spans; total authored coverage is 110,154 bytes. They use 259 source files. The latest four shared sources add 120 spans and 20,820 bytes.
- The census records 21,479 Ghidra entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 20,861 entries, 2,151 closed identities and no active claims.
- All six requested gates passed, including 179 unit tests.

## Warnings and open work

- Doctor reports missing pinned Git Perl. Python differs from the 3.13.14 headless-build pin. Neither finding invalidates the separately verified static gate.
- Runtime was not run. Supplier attribution remains unverified.
- All 120 new spans have complete decoded CFGs and mapped direct callers. The 30 panel-updater copies each map five entries; the other three bodies have no mapped mid-body entries. Relative external targets and their mapped helper bodies are identical across the copies.
