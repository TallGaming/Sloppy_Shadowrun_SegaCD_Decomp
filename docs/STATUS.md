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
- Initial commit `ba828cc` has a verified complete bundle at the approved backup location, SHA-256 `05219c7f7e90fa0a618153b43ef092c10c6b1befe85dc4f75e3f3e57bc600851`.
- Static rebuilt-disc gate passes: authored coverage is only `[0x73102A,0x731308)` (734 bytes); all 190,428,450 other ISO bytes remain preserved/unreconstructed, including suspected vendor bytes. Filesystem/layout, boot/system area, padding, 450-sector tail, WAVs, and CUE are exact. The rebuilt ISO SHA-256 remains `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`.
- BlastEm's pinned `-D` localhost GDB stub is scriptably controlled without native-console/CUA input. VERIFIED initial stop: `S05`, main-CPU PC `$00000426`, SR `$2700`, A7 `$FFFFFD00`; memory vectors at `$0` contain reset PC `$00000426`. Only `qSupported`, status/register reads, and a 64-byte memory read were used before clean kill.
- A clean seeded build produced the separately identified patched native Windows CUI core (`15aec010…9753b2`) and guarded launcher (`f5ebc02e…49c3aa`), qualified for true `-b` native-debugger control through pinned pywinpty 3.1.2. Exact post-patch hashes of `blastem.c`, `debug.c`, and `render_sdl.c`, Python 3.13.14 with `PYTHONHASHSEED=0`, and generated `upd78k2.c`/`sh2.c` hashes are bound in build provenance. The launcher rejects missing, signed, nondecimal, zero, overflow, and duplicate frame budgets before child creation. Against the canonical-named rebuilt CUE, reset PC `$00000426`, A7 `$FFFFFD00`, BIOS vectors, frame progress, and Start state `0x00 -> 0x80 -> 0x00` were captured before exit 0. Raw ConPTY transcript and generated receipt bind all relevant hashes. No desktop input, renderer, register/PC write, or emulated-memory write was used.

## PLANNED / NOT VERIFIED

- Pilot runtime semantics and broader vendor-boundary audit.
- Runtime boot plus pilot execution proof. BlastEm and the Japanese BIOS are configured, but no boot is claimed.
- Game-screen/behavior observation, natural navigation, loaded-SRUN_A identity, and pilot execution trace; the initial BIOS stop alone is not game boot proof.
- Natural game boot, normal input sequence, loaded-overlay identity, and pilot trace remain unverified. The earlier desktop/renderer and official-GUI-binary console routes are retired; the qualified true-headless native-debugger path is the next route.
- MAME remains only a reviewed fallback, not an installed dependency; its Mega-CD driver is officially marked `MACHINE_NOT_WORKING` and presents a concrete BIOS compatibility risk.
- Full milestone gate; plain `gate` fails explicitly until current valid runtime proof exists.
- C feasibility for later game-authored units; no C compiler is selected, and exact readable assembly remains acceptable when required.

## Vendor boundary

`MSCDS.BIN` at LBA 659 / disc byte `0x149800`, length 1,284, is a generic isolated sound service and suspected vendor code. Sega, Compile, or third-party provenance is not confirmed. Preserve its bytes; do not reconstruct it.

`MSCDM.BIN` is likewise marked suspected vendor because it is the paired isolated cross-CPU service, not because its supplier is known. Both PRGs and all 42 `.P` files are executable-bearing candidates. Overlay and PRG images may contain recurring generic runtime ranges; file-level game-candidate labels do not declare every embedded byte game-authored.
