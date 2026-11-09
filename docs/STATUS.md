# Status

## VERIFIED

- Supplied four-file reference set is canonical for this project; raw-disc provenance is unresolved.
- ISO: 190,429,184 bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`.
- MODE1/2048: 92,983 file sectors; ISO9660 declares 92,533; final 450 sectors are zero and must be preserved.
- WAV and CUE hashes/structure are in `reference/manifest.json` and checked by `tools.baseline`.
- Pilot candidate layout: `SRUN_A.P [0x2A,0x308)`, 734 bytes, SHA-256 `b45216f1351a869f9cb97aa9d6e54b3307a75b989cd0f7d494977681e838a115`; all bytes classified as code or referenced tables.
- Strict ISO9660 inventory reconciles 1,211 regular files. Every entry records raw identifier/version, output filename, LBA, exact/allocated length, padding, SHA-256, and cautious file-level classification.
- Full ignored extraction verifies all 1,211 exact extents (188,371,384 file bytes), the 32 KiB system area, descriptors/path tables/root directory, and zero tail.
- File-level classification: 44 game candidates, 2 suspected-vendor modules, 1,165 data files, zero confirmed-vendor files, and zero whole-file unknowns; 46 executable-bearing candidates total. The bounded content scan found no additional strong file candidates, but embedded code and vendor/runtime boundaries remain unresolved.
- Project-local native tools are pinned and reproducibly verified: vasm 1.9a with `-Fbin -m68000 -no-opt`, scdtools snapshot `653b45e` with explicit code points, Git Perl 5.42.3, Capstone 5.0.7, and BlastEm 1.0.0.
- The 34-byte assembler fixture and scdtools/vasm round trip match exactly; nonzero `org` introduces no padding and the negative mismatch check fires.
- Authored `SRUN_A.P [0x2A,0x308)` source builds to exactly 734 bytes (620 instruction bytes and 114 labeled data bytes), SHA-256 `b45216f1351a869f9cb97aa9d6e54b3307a75b989cd0f7d494977681e838a115`, exactly matching canonical disc offset `0x73102A`.
- The controller range has bounded game-candidate evidence: state dispatch, mutable overlay globals, relocated pointers, and embedded ID tables. The adjacent generic helper at `0x308` remains excluded. Supplier provenance and gameplay semantics are not claimed.
- Repository-local Git identity is configured with the user's approved placeholder email. The Japanese BIOS is locally validated/configured: 131,072 bytes, SHA-256 `923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f`, header version `1.00p`, region J.

## PLANNED / NOT VERIFIED

- Initial commit and bundle backup; deliberately deferred until coordinator acceptance.
- Pilot runtime semantics and broader vendor-boundary audit.
- Reinsertion with exact whole-ISO comparison.
- Runtime boot plus pilot execution proof. BlastEm and the Japanese BIOS are configured, but no boot is claimed.
- C feasibility for later game-authored units; no C compiler is selected, and exact readable assembly remains acceptable when required.

## Vendor boundary

`MSCDS.BIN` at LBA 659 / disc byte `0x149800`, length 1,284, is a generic isolated sound service and suspected vendor code. Sega, Compile, or third-party provenance is not confirmed. Preserve its bytes; do not reconstruct it.

`MSCDM.BIN` is likewise marked suspected vendor because it is the paired isolated cross-CPU service, not because its supplier is known. Both PRGs and all 42 `.P` files are executable-bearing candidates. Overlay and PRG images may contain recurring generic runtime ranges; file-level game-candidate labels do not declare every embedded byte game-authored.
