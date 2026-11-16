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
- Headless tooling/control commit `9a9debb` has a verified complete bundle at the approved backup location, SHA-256 `4d88d134ed57dec64a9a9cf17e9b8b7ffdb5206240e93cabbc82346da2854b5c`.
- The earlier instrumented handshake diagnosis is explained as an observer artifact, not natural progress. Its reset sample read main `$A12000/$A12002` at main cycle zero. Pinned `main_gate_read16` calls `gen_update_refresh_free_access` and `scd_run`; unsigned `0 - 28` wraps to `$FFFFFFE4`, advancing main to `$040FFFF8` and the Sub target to exactly `$03C87732`, the captured fingerprint.
- A controlled delayed-breakpoint run hashed the actual rebuilt ISO, both WAVs, and CUE; used one Start press/release; installed its first `$FF002A` breakpoint only after 966 requested frames; and exited cleanly. Without Sub-debugger reads, `$A12002` remained `$2A01` and main PC remained `$003F5E/$003F66` through requested frame 6,966. All thirteen 48,384-byte `$FF0000` snapshots were identical (SHA-256 `c91a0743fb643fb644a520b49e9f9f8ffaa1f371b33b6526ae4587c7d29e03ad`) and matched no canonical overlay. Initial/final saves were identical. No emulated CPU/register/memory writes were used.
- A second natural run performed no periodic debugger reads after one Start pulse. It installed `$FF002A` at requested frame 306, used continuous `continue`, and cleanly exhausted its 7,200-frame budget without a breakpoint hit. Exact rebuilt media and unchanged initial/final saves are receipt-bound.
- Controlled reset-time cases used identical media/saves/input timing. No observer, Sub register-only, and Sub `$FF8000/$FF8002` reads all ended at PC `$3F66`, `$A12002=$2A01`; only main `$A12000/$A12002` MMIO at cycle zero ended at PC `$1C38`, `$A12002=$2A02`. Therefore main reset MMIO is the minimal proven perturbation.

## VERIFIED GX RUNTIME CHECKPOINT

- Alternate headless Genesis Plus GX boot used the rebuilt CUE, Japanese BIOS, and normal inputs: Start frames 300–305, Genesis C 500–505, Start 17700–17705, Genesis A 18600–18605. At frame 18797 a native instruction hook captured 65,536 raw RAM bytes and pilot PCs/opcodes; swapping each byte pair gives the complete 48,384-byte `SRUN_A.P` image exactly (zero differences), with pilot SHA-256 `b45216f1351a869f9cb97aa9d6e54b3307a75b989cd0f7d494977681e838a115`. All 131 captured instruction words agree with the authored pilot component; the trace is filtered to the pilot range and excludes calls outside it. No guest state was written.
- Scratch receipt `build/scratch/gx-probe/pilot-receipt.json` SHA-256 `91ff3bf659320f7df37e1029c650e0c3d5f71552d8de83018a73cd4820a94256` binds actual media, BIOS, source manifest/patch, compiler, DLLs, input script, log, and RAM. The source revision is `2499cd3e3d1d8b7d0130d8b2825adb4cc608b2c0`; isolated hook support modifies `cpuhook.h`, `cpuhook.c`, and `libretro/link.T`. The later clean-source and toolchain qualification independently reproduced the pinned build and integrated the runtime gate.
- Earlier Genesis Plus GX `$FF002A` hits were positively identified as `SRUN_M.PRG`: the entire 48,384-byte loaded image matched that canonical PRG. The title transition briefly goes black before the normal menu; Start followed by Genesis A selects NEW GAME. This does not resolve BlastEm's RET scheduling issue.

- Local `python -m tools.baseline gate` passed with a freshly extracted and built pinned GX source archive, current static-verified rebuilt media and Japanese BIOS, isolated controller input, exact full overlay, and 131 actual matching PC/opcode records at frame 18797. `build/runtime/genesis-plus-gx/run-8gihache/receipt.json` SHA-256 `61556798b2ea22f69dc708489fa1db7a01389eaa9f26a14d84226c12566c9900`; the full-gate implementation was reviewed for the checkpoint. Each full gate executes again and does not trust that receipt.

- Fresh setup qualification: fetched the official pinned GX commit into an isolated checkout and extracted the hash-pinned w64devkit archive into a separate toolchain. A full gate using those fresh copies passed at frame 18797 with 131 recorded pilot instructions; its `run-ud_wtw7w/receipt.json` SHA-256 is `589e2916f982b5f5fdaf45298cde531a92a036feb75fd1b35de60c05d50aadc2`. The normal bootstrap and full gate also pass; 30 tests pass. The coordinator directed final verification and commit.

## PLANNED / NOT VERIFIED

- Pilot runtime semantics and broader vendor-boundary audit.
- BlastEm natural boot remains unverified. Its apparent successful ownership transition is explained by reset-time main MMIO observer effects; its unobserved headless schedule retains RET.
- MAME remains only a reviewed fallback, not an installed dependency; its Mega-CD driver is officially marked `MACHINE_NOT_WORKING` and presents a concrete BIOS compatibility risk.
- C feasibility for later game-authored units; no C compiler is selected, and exact readable assembly remains acceptable when required.

## Vendor boundary

`MSCDS.BIN` at LBA 659 / disc byte `0x149800`, length 1,284, is a generic isolated sound service and suspected vendor code. Sega, Compile, or third-party provenance is not confirmed. Preserve its bytes; do not reconstruct it.

`MSCDM.BIN` is likewise marked suspected vendor because it is the paired isolated cross-CPU service, not because its supplier is known. Both PRGs and all 42 `.P` files are executable-bearing candidates. Overlay and PRG images may contain recurring generic runtime ranges; file-level game-candidate labels do not declare every embedded byte game-authored.
