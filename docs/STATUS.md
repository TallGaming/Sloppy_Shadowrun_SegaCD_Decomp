# Status

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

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
- Static rebuilt-disc gate passes for the pilot and all sixteen enrolled units: authored coverage is 2,382 bytes; all 190,426,802 other ISO bytes remain preserved/unreconstructed, including suspected vendor bytes. Filesystem/layout, boot/system area, padding, 450-sector tail, WAVs, and CUE are exact. The rebuilt ISO SHA-256 remains `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; current receipt SHA-256 `757e4445ca919f3c714801e48fb94e0dfb11794d1b09d27bde53609391fd6e16`.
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

## VERIFIED BOUNDED PILOT / HELPER AUDIT

- Canonical ISO comparison examined all 46 inventoried executable-bearing candidates. Across the five separately mapped pilot-code spans, 241 even-aligned, fully contained 32-byte windows were tested against all byte offsets in all 45 other candidate files; none matched. The 18-byte local-clear span has no complete 32-byte window and is not covered by that negative result. Shorter shared sequences, odd-aligned pilot windows, unrelated data files, and other discs were not excluded; absence of these matches is not proof of authorship.
- Adjacent `SRUN_A.P [0x308,0x32c)` is a 36-byte routine with SHA-256 `aabd62550ff3911ce91c182b6bd95e9ea4e67d8aa287235ffd185387f8e55e4d`. Identical complete bytes occur in 31 COM overlays at file offset `0xDE`, `SRUN_M.PRG` at `0x1FC`, and `SRUN_X.P` at `0x182`. Shared bytes are evidence of reuse, not of Sega, Compile, or third-party provenance; retain this routine outside authored pilot and preserve it.
- A natural GX run with normal inputs and a read-only native hook captured an exact full `SRUN_A.P` RAM image and 18 filtered instruction events from frames 18801-18921; five successive captured pairs show pilot `$FF0064` followed by helper entry `$FF0308`. The filter observes only `$FF0064`, `$FF0308`, and `$FF053A`, so omitted instructions between events are not claimed as traced. Bound evidence receipt `build/scratch/vendor-audit/receipt.json` SHA-256 `63ab2e8326b13b8ba38a537c9b2342ce871ee97835d5e5b03a9aa2956edc5194`; run `python -m tools.audit_pilot_boundary` to recheck its current artifacts and canonical extents.

## VERIFIED BOUNDED SEGA BIOS COMPARISON

- `python -m tools.compare_vendor_bios` verified the fixed reference and configured Japanese BIOS SHA-256 `923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f`. It scanned every byte-aligned 24-byte window of the shared helper (13), `MSCDM.BIN` (7,539), and `MSCDS.BIN` (1,261) against all positions in that BIOS. The scan excludes seeds with fewer than four distinct byte values; none of these candidate windows were excluded. It does not cover shorter matches, other BIOS revisions, or other games.
- The helper and `MSCDS.BIN` have no 24-byte-or-longer exact match in that BIOS. `MSCDM.BIN` has one maximal 27-byte run at file `[0x1106,0x1121)` and BIOS `[0x118F0,0x1190B)`: 13 complete big-endian decreasing words followed by the first byte of the next word. Nearby words differ. This numerical similarity does not establish executable-code identity, supplier attribution, or a vendor-library boundary; both suspected modules remain preserved.
- Receipt `build/scratch/bios-comparison/receipt.json` SHA-256 `f317472c4577e1a700593265228e897bf8d77be5da50433d9a7e26953de645de` records candidate hashes, scan coverage, exact maximal matches, and script/reference hashes. [Sega's Mega-CD software manual, main CPU mapping](https://segaretro.org/images/archive/6/6f/20190509144929%21Mega-CD_Software_Development_Manual.pdf), identifies `$200000` as Word RAM under the documented memory modes; this clarifies the shared helper's input address but does not identify the helper's author.

## VERIFIED BOUNDED CROSS-TITLE NOTE-VALUE COMPARISON

- [An independent 2008 After Burner sound-engine analysis](https://www.smspower.org/forums/post53759#53759) reports a note-value table and lists several titles in which the investigator observed it. The exact game version and the original game bytes were not independently verified for this project. The same 72 reported nonzero 16-bit values occur in the canonical `MSCDM.BIN [0x10A6,0x1136)` in the same order. The source describes little-endian Z80 data while the module stores big-endian words: this is a value match after endian normalization, not a raw cross-title byte or code match. The source's preceding zero is not included in the match.
- The 27-byte Japanese BIOS match previously recorded at `MSCDM.BIN [0x1106,0x1121)` lies inside this 144-byte word-value range, so the two observations are not independent evidence of driver identity. The third-party post itself reports the table in multiple titles; its reproduction does not identify Sega, Compile, or any other supplier. `MSCDM.BIN` and `MSCDS.BIN` remain suspected vendor and are preserved.
- `python -m tools.compare_afterburner_table` parses the captured source post, validates the normalized tables by SHA-256, verifies all 46 canonical executable candidate extents, and searches complete reported forms at every byte offset. `--fetch` refreshes the ignored source page and refuses a changed transcription. Receipt `build/scratch/cross-title-sound/receipt.json` SHA-256 `2629870f6d3a79310344de437bb2fa69e784fe431d276d116005ec9ce3402637` binds the page, source table, script, inventory, manifest, and ISO identity; the investigation is bounded to those particular complete table forms.

## VERIFIED BOUNDED CROSS-TITLE SOUND CODE COMPARISON

- A user-local `Robo Aleste (USA)` track 1 is 14,932,848 raw bytes, SHA-256 `cff75008830e6104a70204e59ea77db9730d5fc75a5d6072f18d65a18f52c4c9`, SHA-1 `030aa41cf2603d622565fe66a5fe69e5b99f8de6`. The SHA-1 and length match the Robo Aleste (USA) track 1 entry in [libretro's Redump metadata](https://github.com/libretro/libretro-database/blob/969e31a324119a17add184e8b716315a74adb51b/metadat/redump/Sega%20-%20Mega-CD%20-%20Sega%20CD.dat); this identifies the compared track, not its original dump chain. All 6,349 raw sectors have Mode 1 sync/mode and their 2,048-byte user data form a parsed 89-file ISO. [Sega's Japanese product page](https://www.sega.jp/mdmini2/soft/robo-aleste.html) identifies Compile as the title's manufacturer, not the supplier of any particular code.
- All byte positions of the 24-byte windows in canonical `MSCDM.BIN` (7,539), `MSCDS.BIN` (1,261), and the 36-byte shared helper (13) were searched against all offsets of that track's 13,002,752-byte user data; no low-complexity windows were skipped. The helper has no 24-byte match. `MSCDM.BIN` has 45 maximal exact runs (longest 651 bytes, including data) and `MSCDS.BIN` has five (longest 444 bytes). Thirty-seven `MSCDM` runs and all five `MSCDS` runs land in target `MAINSYS.`; eight `MSCDM` runs land in `MS_S.BIN`. These counts are matches, not independent libraries or complete coverage.
- Bounded code evidence: `MSCDM.BIN [0x882,0xA36)` (436 bytes) is identical to target `MAINSYS. [0x390E,0x3AC2)`, and `MSCDS.BIN [0x348,0x3C0)` (120 bytes) is identical to `MAINSYS. [0x4752,0x47CA)`; Capstone 5.0.7 consumes each sample as 68000 instructions. The wider exact `MSCDS.BIN [0x348,0x504)` run extends to that source file's end, but its full code/data boundary has not been determined. Static decoding is not execution proof. Cross-title byte identity establishes reuse in these samples, not Sega/Compile/third-party authorship; preserve both entire suspect modules.
- Recheck with `python -m tools.compare_robo_aleste --track <user-owned-raw-track-1>`. Receipt `build/scratch/robo-cross-title/receipt.json` SHA-256 `68ceb83134153490a39cb0a583d275410698483c4f0a1d0da6ff2e3b148d5991` records all maximal runs, extents, candidate coverage, source/target hashes, and two bounded decode samples. Source track, extracted ISO, and all third-party game data remain ignored and outside Git. This comparison covers one USA track, not other editions or titles.

## VERIFIED BOUNDED SHINING FORCE CD COMPARISON

- A user-local `Shining Force CD (USA) (5R, 6R)` track 1 is 68,666,640 raw bytes, SHA-256 `16dee9d1821d1dfd006f0219a843d6d80501426aa24ce71c79eeaabfb85e36e6`, SHA-1 `a1a16248337919f9f2b99149a975b54489b9592a`. Its size and SHA-1 match the track 1 entry in [libretro's Redump metadata at revision 969e31a](https://github.com/libretro/libretro-database/blob/969e31a324119a17add184e8b716315a74adb51b/metadat/redump/Sega%20-%20Mega-CD%20-%20Sega%20CD.dat). All 29,195 sectors have Mode 1 sync/mode; their 59,791,360 user-data bytes form an ISO parsed as 94 files. This identifies one compared track, not its dump chain or other tracks.
- The same every-byte-offset scan used for Robo Aleste checked 7,539 24-byte source windows from `MSCDM.BIN`, 1,261 from `MSCDS.BIN`, and 13 from the adjacent helper against every offset of the Shining Force user data. No source windows were skipped for low complexity; no exact runs of 24 bytes or more were found. This does not exclude shorter, modified, relocated, compressed, or other-track matches, and cannot establish exclusive use or supplier identity.
- [Sega's product announcement](https://www.sega.jp/topics/detail/220630_2/) lists Shining Force CD under Sega; [MobyGames' Sega CD release credits](https://www.mobygames.com/game/15341/shining-force-cd/releases/sega-cd/) list Sonic Co. and Rit's rather than Compile as developers. These title-level credits do not prove that no outside supplier contributed any library. Both suspected sound modules and the helper remain preserved.
- `python -m tools.compare_shining_force_cd --track <user-owned-raw-track-1>` reruns the canonical verification and pinned-track comparison. Receipt `build/scratch/shining-cross-title/receipt.json` SHA-256 `798321a6e5e9bc979c62e1cd187815929bfae29535c6b82bdeba70301c2b14a5` binds inputs, scanner and exact matches. The cross-title game data remain ignored and outside Git.

## VERIFIED BOUNDED FINAL FIGHT CD COMPARISON

- A user-local `Final Fight CD (USA) (Alt 2)` track 1 is 28,209,888 raw bytes, SHA-256 `ae83a9c28640961132511c6878f498b1851bbf0431e4aaef329f889df71c371c`, SHA-1 `b29866deca2225faba0e1d4065dce51c8bb23582`. Its size and SHA-1 match the track 1 entry in [libretro's Redump metadata at revision 969e31a](https://github.com/libretro/libretro-database/blob/969e31a324119a17add184e8b716315a74adb51b/metadat/redump/Sega%20-%20Mega-CD%20-%20Sega%20CD.dat). All 11,994 raw sectors have Mode 1 sync/mode; their 24,563,712 user-data bytes form an ISO parsed as 117 files. This identifies the compared track, not its dump chain or other tracks. [Sega's product page](https://www.sega.jp/mdmini2/soft/final-fight-cd.html) identifies Sega as the title's maker and Capcom as the original game's copyright holder; it does not identify every embedded library supplier.
- All 7,539 `MSCDM.BIN`, 1,261 `MSCDS.BIN`, and 13 adjacent-helper 24-byte source windows were scanned against all target user-data offsets; zero source windows were skipped. `MSCDS` and the helper have no exact run of at least 24 bytes. One 27-byte `MSCDM.BIN [0x112C,0x1147)` run matches target `MAIN0.BIN [0xA04A,0xA065)`: 13 complete descending big-endian numeric words plus one byte; neighboring values differ. This data match partially overlaps the previously documented 72-word note-value range and is not evidence of shared code or a common vendor. The search does not exclude shorter, modified, relocated, compressed, or other-track matches.
- `python -m tools.compare_final_fight_cd --track <user-owned-raw-track-1>` validates the reference and pinned raw track, then reruns the comparison. Receipt `build/scratch/final-fight-cross-title/receipt.json` SHA-256 `cff96ea50628bb6dc3f2ce7dd799fe322b8b4d06b93f952a2411af2d6a14e878` binds source/target, scanner, coverage and the exact run. User-owned game data remain ignored and outside Git; both suspected modules remain preserved.

## VERIFIED BOUNDED AFTER BURNER III COMPARISON

- A user-local `After Burner III (USA)` track 1 is 5,367,264 raw bytes, SHA-256 `4afb57b9256825e5760aaecdf6dc0493baacb697e0a24e0aab527282f4b7ddd9`, SHA-1 `0a917485769f304599897a7e60ee50c5311765c2`. Its size and SHA-1 match the track 1 entry in [libretro's Redump metadata at revision 969e31a](https://github.com/libretro/libretro-database/blob/969e31a324119a17add184e8b716315a74adb51b/metadat/redump/Sega%20-%20Mega-CD%20-%20Sega%20CD.dat). All 2,282 raw sectors have Mode 1 sync/mode; their 4,673,536 user-data bytes form an ISO parsed as 54 files. This identifies one track, not its dump chain or other tracks. [Published game credits](https://www.mobygames.com/game/22833/after-burner-iii/credits/sega-cd/) list CRI as presenter and name a distinct sound-effects programmer, but do not identify every embedded component.
- All 7,539 `MSCDM.BIN`, 1,261 `MSCDS.BIN`, and 13 adjacent-helper 24-byte source windows were scanned at every target user-data offset; zero source windows were skipped and no exact run of at least 24 bytes was found. This is not a search of other tracks or revisions and does not exclude shorter, relocated, modified, or compressed code. `After Burner III` is a separate title from the earlier forum's `After Burner` note-table observation; these results must not be conflated.
- `python -m tools.compare_afterburner3 --track <user-owned-raw-track-1>` validates the reference and pinned raw track, then reruns the comparison. Receipt `build/scratch/afterburner3-cross-title/receipt.json` SHA-256 `bc30a3113cbfca28dabc92fd51778a8eeb3347177dc37cdddf0b31112dc26438` binds the source/target, scanner, coverage and result. User-owned game data remain ignored and outside Git; both suspected modules and their suppliers remain unresolved and preserved.

## VERIFIED BOUNDED SHARED SOUND ROUTINE INTERFACE

- Canonical `MSCDM.BIN [0x98E,0xA36)` is exactly equal to Robo Aleste `MAINSYS. [0x3A1A,0x3AC2)`, 168 bytes, SHA-256 `4ca765dd3e857f5f148f035fb124456b9f598d302deea5387458138a4ed44dfe`. The range starts at a direct `BSR.W` destination and ends after `RTS`; the target track is the previously hash-identified user-local Robo Aleste track. This is a bounded shared routine within the previously recorded longer match, not a complete driver boundary.
- Static call sites are `MSCDM.BIN 0xEE` and `MAINSYS. 0x319A`; their differing PC-relative displacements resolve to the respective starts. In both, the six preceding bytes test bit 19 of D7 and branch past the call when clear. The routine reads `A0+0x16` and `A0+0x1C` as words, `A0+0x0E` and `A0+0x20` as bytes, and writes a word only to `A0+0x16`; D0-D4 and condition codes can change. These are operand-level facts, not validated gameplay semantics. The routine has no explicit absolute MMIO access or nested call; `RTS` uses the normal return stack.
- Pinned Capstone decodes 57 instructions exactly; a static graph walk from the entry reaches all 57, with 12 conditional branches contained in the range and six `RTS` sites. Graph reachability includes both conditional paths and is not a runtime trace. The instruction sequence compares and adjusts the word at `A0+0x16` relative to `A0+0x1C`, with decisions involving the signed byte at `A0+0x20` and mode byte at `A0+0x0E`; high-level audio meaning is an inference, not established.
- `python -m tools.map_shared_sound_interface --track <user-owned-raw-track-1>` verifies current canonical/reference inputs, track identity, exact bytes, caller displacements, operand forms, and control-flow bounds. Receipt `build/scratch/shared-sound-interface/receipt.json` SHA-256 `cc7dd0b57b425135bedc6fa7c40076f8c5f67bc3da6e5359e40ee4f240a2501d`; entire `MSCDM.BIN` and `MSCDS.BIN` remain preserved, and supplier identity remains unknown.

## VERIFIED SUB-CPU RUNTIME TRACE

- `python -m tools.trace_subcpu_gx --max-frames 40000` reproduced the bounded natural GX run from the pinned source revision `2499cd3e3d1d8b7d0130d8b2825adb4cc608b2c0`, with a Sub execution hook and read-only Program-RAM export. Receipt `build/runtime/subcpu-trace/run-kdr9_621/receipt.json` SHA-256 `a69c7640db255d413d3f61f1a64f730360a38bd05d9c43062742f926ca88a9ee` binds the source archive, core/hook, BIOS, rebuilt media, normal inputs, trace and canonical image.
- The core captured the exact 16 KiB `SRUN_S.PRG` at Sub Program-RAM `$010000` at frame 892. Raw GX Sub RAM is 16-bit word-swapped; swapping each byte pair gives SHA-256 `7945b536b80cb567edea9199962069703a3791449385c2d610cf5b51745f86fc`, exactly the canonical file. The earlier `$000000` base interpretation is superseded; low-base `$000000/$000314/$0013A6` hits belong to bootstrap code, not this module.
- The same run reached `$010000` at frame 892, `$010314` at 1091 and `$0112D2` at 18895 (48 hits). It did not reach `$0113A6`, the cold-path tile expander called from the `$01138A` out-of-range path; that routine's static exactness remains, but its runtime reachability is unobserved. The bounded status is `SUB-CPU SRUN_S TRACE VERIFIED; COLD PATH $0113A6 NOT REACHED`; `--require-all` fails when the cold path is absent.

## PLANNED / NOT VERIFIED

- Pilot runtime semantics and broader vendor-boundary audit.
- BlastEm natural boot remains unverified. Its apparent successful ownership transition is explained by reset-time main MMIO observer effects; its unobserved headless schedule retains RET.
- MAME remains only a reviewed fallback, not an installed dependency; its Mega-CD driver is officially marked `MACHINE_NOT_WORKING` and presents a concrete BIOS compatibility risk.
- Natural reachability of `SRUN_S.PRG $0113A6` remains unobserved: the bounded normal schedule stalls after the `SRUN_A.P` controller overlay, and no guest-state injection is used.
- C feasibility for later game-authored units; no C compiler is selected, and exact readable assembly remains acceptable when required.

## Vendor boundary

`MSCDS.BIN` at LBA 659 / disc byte `0x149800`, length 1,284, is a generic isolated sound service and suspected vendor code. Sega, Compile, or third-party provenance is not confirmed. Preserve its bytes; do not reconstruct it.

`MSCDM.BIN` is likewise marked suspected vendor because it is the paired isolated cross-CPU service, not because its supplier is known. Both PRGs and all 42 `.P` files are executable-bearing candidates. Overlay and PRG images may contain recurring generic runtime ranges; file-level game-candidate labels do not declare every embedded byte game-authored.

## Verified functions after the historical pilot

Sixteen entries are enrolled: five in SRUN_A.P at +0x032C, +0x034A, +0x0420, +0x04BE and +0x18C4, four in SRUN_M.PRG at +0x0220, +0x0310, +0x0436 and +0x0458, five in SRUN_S.PRG at +0x0166, +0x0216, +0x0314, +0x12D2 and +0x13A6, and two in SRUN_X.P at +0x01A6 and +0x01D8. `python -m tools.baseline gate --static` fresh-built the pilot and all sixteen units, inserted 2,382 authored bytes, compared all remaining 190,426,802 ISO bytes and reproduced the canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2` (receipt `build/disc/static/gate_receipt.json`, SHA-256 `757e4445ca919f3c714801e48fb94e0dfb11794d1b09d27bde53609391fd6e16`).

`SRUN_A.P +0x034A` is accepted because both its 198 exact bytes and its complete 34-instruction sequence occur only at that offset among the 44 executable candidates. `SRUN_A.P +0x18C4` is accepted on the same test (76 exact bytes, unique 17-instruction sequence); it is reached only through the state table at file offset 0x1972, not through the direct-call CFG, and both of its paths end in unconditional tail jumps. Callee and state meanings remain unverified for both.

Three adjacent routines are deliberately NOT enrolled: `[0x1E78,0x1ED6)` recurs in 32 COM overlays and `SRUN_M.PRG`; `[0x193E,0x1972)` is a shared state dispatcher whose 52 exact bytes also occur at COM_*+0x15AA, `SRUN_M.PRG+0x1CAC` and `SRUN_X.P+0x168E`; `[0x30E4,0x314E)` has unique exact bytes but a corrected aligned 27-instruction template shared at 34 locations: 30 COM overlays at +0x3B7E, COM_50.P +0x3BCE, SRUN_A.P +0x30E4, SRUN_M.PRG +0x51C8 and SRUN_X.P +0x232C. Ownership is unresolved for all three and their bytes are preserved. Per-function sources and subsequent updates are indexed in [agent.md](../agent.md). The natural runtime trace still covers the historical pilot; the newly enrolled units have exact component and static disc proof only.

`SRUN_M.PRG +0x0310` [0x310,0x348) is accepted because both its 56 exact bytes and its complete 16-instruction mnemonic/size sequence occur only there among the 44 game executables. It zeroes three fixed regions at `$00FFBD00`, `$00FFC300`, and `$00200000`, then returns; it is called by the startup initializer at `+0x23C`. The three regions' gameplay meanings remain unverified.

`SRUN_M.PRG +0x0436` [0x436,0x458) is accepted because both its 34 exact bytes and its complete five-instruction mnemonic/size sequence occur only there among the 44 game executables. It stores a long 10000 and word values 3 and 1 at `$00FFBD28`, `$00FFBD2C` and `$00FFBD2E`, clears the word at `$00FFBD22`, then returns; the startup initializer calls it at `+0x52` immediately before the routine at `+0x458`. The values' gameplay meanings remain unverified.

`SRUN_M.PRG +0x0220` [0x220,0x2D8) is accepted because both its 184 exact bytes and its complete 38-instruction mnemonic/size sequence occur only there among the 44 game executables. The queue's linear 88-byte extent stopped at the first `rts` at `+0x276`; the `beq.w` at `+0x228` reaches a second path at `+0x278`, so the reviewed CFG extent is 184 bytes. The guard at `$00FFCE6C` selects between the two initialization paths; both store `$0673` before returning. Field and callee meanings remain unverified.

`SRUN_M.PRG +0x0458` [0x458,0x4F2) is accepted because both its 154 exact bytes and its complete 21-instruction mnemonic/size sequence occur only there among the 44 game executables. The queue's 208-byte linear extent continued past the `bra.w` at `+0x4EE` into a separate routine at `+0x4F2`; the reviewed extent ends at the tail jump. The block initializes display/flag fields, clears two long counters, sets timing fields, then tail-jumps to `$FF1C7E`. Field and callee meanings remain unverified.

`SRUN_S.PRG +0x0216` [0x216,0x238) is accepted because both its 34 exact bytes and its complete five-instruction mnemonic/size sequence occur only there among the 44 game executables. It saves the longwords at `$00005F78` and `$00005F36` into `$0001020A`/`$0001020E`, then installs handlers at `$00010238`/`$00010248` in those vector slots. The adjacent `SRUN_S.PRG +0x18C` [0x18C,0x19E) is not enrolled: its 18 exact bytes are unique, but its entire five-instruction clear-loop sequence recurs at `SRUN_M.PRG +0x27E`, `+0x310` and `+0x322`; ownership remains unresolved.

`SRUN_S.PRG +0x0166` [0x166,0x18C) is accepted because both its 38 exact bytes and its complete ten-instruction mnemonic/size sequence occur only there among the 44 game executables. It runs the vector install and clear routine under SR `$2200`, drops to SR `$2000`, calls the initializers at `+0x314` and `+0x29C`, then calls absolute-short `$005F3A` with D0=5 and A0=`$00200004`. Callee and mode meanings remain unverified.

`SRUN_S.PRG +0x0314` [0x314,0x386) is accepted because both its 114 exact bytes and its complete 23-instruction mnemonic/size sequence occur only there among the 44 game executables. It patches a JMP opcode and the caller-supplied A1 at `$00005F82`/`$00005F84`, sets bits 1 and 3 of the Sub-CPU gate-array byte `$00FF8033`, calls the Program-RAM entries at `$0005D00C` and `$0005D000`, and writes four 16-byte records to `$00014106`. The entry, vector and record meanings remain unverified.

`SRUN_S.PRG +0x12D2` [0x12D2,0x13A6) is accepted after a boundary correction: the queue's 184-byte extent stopped at the cold-path branch target `+0x138A`, but that path ends at the `rts` at `+0x13A4` before the separate `+0x13A6` expander. The reviewed 212-byte extent has 55 instructions; both its exact bytes and complete sequence are unique among the 44 game executables. It indexes 28-byte records at `$00054000` for D0 in `[$8000,$9A00)`, expands 14 values into two 16-longword planes, and calls the `+0x13A6` expander twice on the out-of-range path. Format and field meanings remain unverified.

`SRUN_S.PRG +0x13A6` [0x13A6,0x13F0) is accepted because both its 74 exact bytes and its complete 21-instruction mnemonic/size sequence occur only there among the 44 game executables. It masks D0 to a byte, indexes 16-byte records at `$0005C000`, and expands 16 source bytes into 16 longwords at A3 using the nibble sources at `$000111A0`, `$0001119E` and `$000111A2`. The tile and palette meanings remain unverified.

`SRUN_X.P +0x01A6` [0x1A6,0x1C4) is accepted because both its 30 exact bytes and its complete seven-instruction mnemonic/size sequence occur only there among the 44 game executables. The startup path calls it at `$FF0030`; the service raises the interrupt mask to level 7, publishes `$FF` to `$FFC3D2`, calls `$FF290E` and `$FF4406`, then restores the incoming mask. The adjacent `+0x1C4` Word-RAM clear is not enrolled because its complete six-instruction sequence recurs in COM_10..COM_74, `SRUN_A.P+0x4A7C`, `SRUN_M.PRG+0x334/+0x608A` and `SRUN_X.P+0x31EE`.

`SRUN_X.P +0x01D8` [0x1D8,0x292) is accepted because both its 186 exact bytes and its complete 33-instruction mnemonic/size sequence occur only there among the 44 game executables. The startup path calls it at `$FF003C`; it clears three state fields, calls the shared Word-RAM clear at `$FF01C4`, programs the `$00200000` window twice from the table at `$FF0292`, copies eight longwords from `$00200200` to `$FFCE82`, updates the script cursor, calls `$FF22EE` and `$FF0298`, and adjusts two status bytes. Selector, table, window and status meanings remain unverified.

The 2026-11-27 full-gate rerun at the historical `2f31642` checkpoint reproduced the canonical ISO with its six authored ranges enrolled (pilot plus five units). The captured natural pilot trace contains 131 instructions and first enters at frame 18,797. Execution of the later functions remains open. The [portable receipts](../reference/receipts/2f31642914f86dd9c1e32e2fbfed1db30fd6cafb/) preserve that historical checkpoint; the current static gate adds the eleven units enrolled after that checkpoint, for sixteen post-pilot units and seventeen authored ranges including the pilot.


The current ownership review also screened `COM_10.P [0x3874,0x39DA)` as PARTIAL at park 1: its 358-byte body is shared across 34 locations, but supplier and authorship remain unresolved. Review corrected the related `SRUN_A.P +0x4BBC` extent from a 68-byte prefix to `[0x4BBC,0x4D22)`; its original BLOCKED outcome and zero parks remain. See [HANDOFF](HANDOFF.md), [STUCK](STUCK.md) and the [2026-11-28 attempt ledger](pre-park-2026-11-28.md).

`COM_10.P +0x3B40` was skipped as a duplicate of the screened `SRUN_A.P +0x30A6` routine; it adds no match or park. See the dated ledger and [HANDOFF](HANDOFF.md) for the next candidate.

`COM_10.P [0x3B7E,0x3BE8)` is PARTIAL at park 1: its exact body occurs in 30 COM overlays and its corrected aligned 27-instruction signature occurs at 34 locations. This finding also corrected the prior `SRUN_A.P +0x30E4` signature count; ownership remains unresolved. See [HANDOFF](HANDOFF.md), [STUCK](STUCK.md) and the dated ledger.

`COM_10.P +0x9004` was skipped as an exact alias of the screened `SRUN_A.P +0x4D90` routine; its `$FF9004` absolute calls resolve to that overlay under base `$FF0000`, not to the BIOS. It adds no match or park. See [LAYOUT](LAYOUT.md), [HANDOFF](HANDOFF.md) and the dated ledger.

`COM_10.P +0x9054` was skipped as an exact alias of the screened `SRUN_A.P +0x4DE0` trampoline; it adds no match or park. See [HANDOFF](HANDOFF.md), [LAYOUT](LAYOUT.md) and the dated ledger.

`COM_10.P [0x906A,0x90A8)` is PARTIAL at park 1: its exact body repeats in 30 COM overlays and its aligned 14-instruction signature appears at 43 locations. The routine likely belongs to shared sound/Z80 support, but authorship and supplier are unresolved. See [HANDOFF](HANDOFF.md), [STUCK](STUCK.md) and the dated ledger.

`COM_10.P +0x90A8` was skipped as a duplicate of the screened `SRUN_A.P +0x4E34` reset helper; its provisional EOF span was corrected and park count stayed zero. See [HANDOFF](HANDOFF.md) and the dated ledger.

`COM_11.P +0x0102` was skipped as an exact alias of the screened `COM_10.P +0x0102` handler, with no new match or park. See the dated ledger and [HANDOFF](HANDOFF.md).

`COM_11.P +0x0122` was skipped as an exact duplicate of the screened `COM_10.P +0x0122` routine; its provisional boundary was corrected and park count remained zero. See [HANDOFF](HANDOFF.md) and the dated ledger.



`COM_11.P +0x0224` was checked and closed as `DEDUP_SKIPPED`, adding no match or park. It is byte-identical to the screened `COM_10.P +0x0224`/`SRUN_A.P +0x053A` handler; preserve it without decompilation unless independent provenance or runtime evidence changes.



`COM_11.P +0x157C` was skipped as an exact alias of the screened COM_10/SRUN_A startup-copy routine, with no new match or park. Preserve the shared bytes; ownership remains unresolved pending independent provenance or runtime evidence.



`COM_11.P +0x15AA` was skipped as an exact alias of the previously screened shared dispatcher. It adds no match or park; preserve it until independent ownership evidence is available.



`COM_11.P +0x2E54` is an exact alias of the previously screened COM setup routine. It adds no match or park; attribution remains unresolved, so preserve the bytes.



`COM_11.P +0x2F7C` is a duplicate of the previously screened shared CD-register helper. It adds no match or park; preserve it pending new provenance or runtime evidence.



`COM_11.P +0x325C` is an exact alias of the previously screened shared seed-mix helper; it adds no match or park. Preserve pending new provenance evidence.



`COM_11.P +0x3784` is byte-identical to the previously screened shared state-dispatch routine; it adds no match or park. Authorship and supplier remain unknown, so preserve it.



`COM_11.P +0x3826` is an exact alias of the previously screened table-walk helper, adding no match or park. Preserve pending independent supplier evidence.



`COM_11.P +0x386C` is an exact alias of the previously screened indexed-byte helper. It adds no match or park; preserve it pending new ownership evidence.



`COM_11.P +0x3874` is byte-identical to the screened shared state-dispatch routine. It adds no match or park; authorship remains unresolved and the range stays preserved.



`COM_11.P +0x3B40` is an exact alias of the screened shared initializer. It adds no match or park; preserve it pending independent ownership evidence.



`COM_11.P +0x3B7E` is an exact alias of the screened shared state dispatcher. It adds no match or park; preserve pending independent ownership evidence.



`COM_11.P +0x9004` is an exact alias of the screened overlay helper; `$FF9004` resolves inside the overlay at base `$FF0000`. It adds no match or park; retain the bytes pending new attribution evidence.



`COM_11.P +0x9054` is an exact alias of the screened overlay trampoline. Its `$FF9054` caller resolves inside the overlay; no match or park was added. Preserve pending new provenance evidence.



`COM_11.P +0x906A` is byte-identical to the screened shared sound/status helper. It adds no match or park; preserve pending independent supplier evidence.



`COM_11.P +0x90A8` is a duplicate of the screened shared reset helper. It adds no match or park; retain the bytes pending independent provenance evidence.

COM_12.P +0x0102 is an exact alias of the screened shared COM handler. It adds no match or park; preserve the bytes pending independent provenance evidence.

COM_12.P +0x0122 is an exact alias of the screened shared COM setup routine. It adds no match or park; preserve the bytes pending independent provenance evidence.

COM_12.P +0x0224 is an exact alias of the screened shared status handler. It adds no match or park; preserve the bytes pending independent provenance evidence.

COM_12.P +0x157C is an exact alias of the screened shared state-copy helper. It adds no match or park; preserve the bytes pending independent provenance evidence.

COM_12.P +0x15AA is an exact alias of the screened shared dispatch helper. It adds no match or park; preserve the bytes pending independent provenance evidence.

COM_12.P +0x2D12 is an exact alias of the screened shared constant helper. It adds no match or park; preserve the bytes pending independent provenance evidence.

COM_12.P +0x2E54 is an exact alias of the screened shared COM helper. It adds no match or park; preserve the bytes pending independent provenance evidence.

COM_12.P +0x2F7C is an exact alias of the screened shared status helper. It adds no match or park; preserve the bytes pending independent provenance evidence.


COM_12.P +0x325C is an exact 58-byte alias of the screened seed-mix helper in COM_10.P, COM_11.P and SRUN_A.P +0x45A4 (SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`). Attempt `20261128-com12-325c-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending new provenance evidence.


COM_12.P +0x3784 is an exact 162-byte alias of the screened shared state-dispatch routine in COM_10.P and COM_11.P (SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`). Attempt `20261128-com12-3784-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending new provenance evidence.


COM_12.P +0x3B40 is an exact 62-byte alias of the screened shared initializer in COM_10.P, COM_11.P and SRUN_A.P +0x30A6 (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). Attempt `20261128-com12-3b40-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending new provenance evidence.


COM_12.P +0x3B7E is an exact 106-byte alias of the screened COM overlay routine in COM_10.P and COM_11.P (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`). Its signature also occurs in SRUN_A/M/X, but the exact body is not byte-identical to SRUN_A.P +0x30E4. Attempt `20261128-com12-3b7e-luna6m-01` closed `DEDUP_SKIPPED`; no match or park was added. Preserve pending attribution evidence.


COM_12.P +0x9004 is an exact 50-byte alias of the screened overlay helper in COM_10.P, COM_11.P and SRUN_A.P +0x4D90 (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). Absolute calls at +0x92/+0xC6 resolve inside overlay base `$FF0000`; BSR.W +0x2D74 also targets the function. Attempt `20261128-com12-9004-luna6m-01` closed `DEDUP_SKIPPED`; no match or park was added.


COM_12.P +0x906A is an exact 62-byte alias of the screened shared COM helper in COM_10.P and COM_11.P (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`). The polling loop, caller +0x9054 and RTS +0x90A6 were verified. Attempt `20261128-com12-906a-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending supplier/authorship evidence.


COM_12.P +0x90A8 is an exact 46-byte alias of the screened shared reset helper in COM_10.P, COM_11.P and SRUN_A.P +0x4E34 (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). Caller +0x9072 and RTS +0x90D4 were verified. Attempt `20261128-com12-90a8-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending supplier/authorship evidence.


COM_13.P +0x0102 is an exact 32-byte alias of the screened shared COM handler in COM_10.P, COM_11.P and COM_12.P (SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`). Caller +0x0030 and RTS +0x0120 were verified. Attempt `20261128-com13-0102-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending attribution evidence.


COM_13.P +0x0122 is an exact 204-byte alias of the screened shared COM setup routine in COM_10.P, COM_11.P and COM_12.P (SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`). Caller +0x0040 and RTS +0x01EC were verified; the boundary ends at +0x01EE. Attempt `20261128-com13-0122-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending provenance evidence.


COM_13.P +0x0224 is an exact 30-byte alias of the screened shared status loop in COM_10.P, COM_11.P, COM_12.P and SRUN_A.P +0x053A (SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`). Its eight callers and RTS +0x0240 were verified. Attempt `20261128-com13-0224-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending provenance evidence.


COM_13.P +0x157C is an exact 46-byte alias of the screened shared state-copy helper in COM_10.P, COM_11.P, COM_12.P and SRUN_A.P +0x1910 (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`). Caller +0x0178 and RTS +0x15A8 were verified. Attempt `20261128-com13-157c-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending provenance evidence.


COM_13.P +0x15AA is an exact 52-byte alias of the screened shared dispatcher in COM_10.P, COM_11.P, COM_12.P and SRUN_A.P +0x193E (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`). Branch +0x15B0 bypasses RTS +0x15B4; terminal RTS is +0x15DC; caller +0x0084 was verified. Attempt `20261128-com13-15aa-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park.


COM_13.P +0x2D12 is an exact 8-byte alias of the screened shared constant helper in COM_10.P, COM_11.P, COM_12.P and SRUN_A.P +0x405A (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`). Caller +0x000E and RTS +0x2D18 were verified. Attempt `20261128-com13-2d12-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending provenance evidence.


COM_13.P +0x2E54 is an exact 34-byte alias of the screened shared COM helper in COM_10.P, COM_11.P and COM_12.P (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`). Caller +0x0112 and RTS +0x2E74 were verified. Attempt `20261128-com13-2e54-luna6m-01` closed `DEDUP_SKIPPED`; it adds no match or park. Preserve pending provenance evidence.


COM_13.P +0x2F7C is an exact 12-byte alias of the screened COM CD-register wait helper in COM_10.P, COM_11.P and COM_12.P at +0x2F7C and SRUN_A.P +0x42C4 (SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). BEQ.B +0x2F84 loops to +0x2F7C; RTS +0x2F86 and all four callers were verified. Attempt `20261128-com13-2f7c-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.


COM_13.P +0x325C is an exact 58-byte alias of the screened shared routine in COM_10.P, COM_11.P and COM_12.P at +0x325C and SRUN_A.P +0x45A4 (SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`). Its caller +0x3BC6 and RTS +0x3294 were verified. Attempt `20261128-com13-325c-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.


COM_13.P +0x3784 is an exact 162-byte alias of the screened shared routine in COM_10.P, COM_11.P and COM_12.P at the same range (SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`). Caller +0x008C and RTS exits +0x3796/+0x3824 were verified. Attempt `20261128-com13-3784-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.


COM_13.P +0x386C is an exact 8-byte alias of the screened shared indexed-byte helper in COM_10.P, COM_11.P and COM_12.P at +0x386C and SRUN_A.P +0x4BB4 (SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`). Caller +0x3846 and RTS +0x3872 were verified. Attempt `20261128-com13-386c-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.


COM_13.P +0x3874 is an exact 358-byte alias of the screened shared routine in COM_10.P, COM_11.P and COM_12.P, SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`). Caller +0x3804 and RTS exits +0x38B6/+0x3904/+0x39D8 were verified. Attempt `20261128-com13-3874-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.


COM_13.P +0x3B40 is an exact 62-byte alias of the screened shared initialization routine in COM_10.P, COM_11.P and COM_12.P at +0x3B40 and SRUN_A.P +0x30A6 (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). All three callers +0xB6/+0x102/+0x17C and RTS +0x3B7C were verified. Attempt `20261128-com13-3b40-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.


COM_13.P +0x3B7E is an exact 106-byte alias of the screened routine in COM_10.P, COM_11.P and COM_12.P at the same range (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`). It is not byte-identical to SRUN_A.P [0x30E4,0x314E); its aligned instruction signature alone does not establish common ownership. Caller +0x0088, BNE/DBRA targets and RTS +0x3BE6 were verified. Attempt `20261128-com13-3b7e-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.


COM_13.P +0x9004 is an exact 50-byte alias of the screened shared routine in COM_10.P, COM_11.P and COM_12.P at +0x9004 and SRUN_A.P +0x4D90 (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). Absolute JSR callers +0x92/+0xC6 target `$FF9004`, mapping to +0x9004 under overlay base `$FF0000`; BSR.W caller +0x2D74 also resolves there. RTS +0x9034 was verified. Attempt `20261128-com13-9004-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending provenance evidence.


COM_13.P +0x9054 is an exact 22-byte alias of the screened COM routine in COM_10.P, COM_11.P and COM_12.P at +0x9054 and SRUN_A.P +0x4DE0 (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). Caller +0x0116 is absolute JSR `$FF9054`, mapping to +0x9054 under overlay base `$FF0000`; the range tail-jumps to `$FFE000` at +0x9064. Attempt `20261128-com13-9054-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.


COM_13.P +0x906A is an exact 62-byte alias of the screened shared polling routine in COM_10.P, COM_11.P and COM_12.P at the same range (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`). Caller +0x9054 is JSR PC-relative; JSR +0x9072 targets adjacent +0x90A8; BTST.B +0x9076/BNE.B +0x907E poll the same address; RTS +0x90A6 ends this function. Attempt `20261128-com13-906a-luna6m-01` closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.


COM_13.P +0x90A8 is an exact 46-byte alias of the screened shared routine in COM_10.P, COM_11.P and COM_12.P at the same range and SRUN_A.P +0x4E34 (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). Caller +0x9072 is JSR PC-relative and RTS +0x90D4 ends the function. Attempt `20261128-com13-90a8-luna6m-01` corrected the EOF provisional window to the 46-byte function and closed `DEDUP_SKIPPED`; match count remains 17 and park count remains zero. Preserve pending attribution evidence.

COM_14.P [0x0102,0x0122) is an exact 32-byte alias of the screened COM_10.P, COM_11.P, COM_12.P and COM_13.P handler (SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`). Caller +0x0030 is BSR.W; the seven-instruction body ends in RTS +0x0120. Attempt `20261128-com14-0102-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Supplier/authorship unresolved; preserve bytes without decompilation.

COM_14.P [0x0122,0x01EE) is an exact 204-byte alias of the screened COM_10.P, COM_11.P, COM_12.P and COM_13.P setup routine (SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`). Caller +0x0040 is BSR.W; DBRA +0x01BC loops to +0x01BA; RTS +0x01EC ends the range. Attempt `20261128-com14-0122-luna6m-01` corrected the provisional end and closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Supplier/authorship unresolved; preserve bytes without decompilation.

COM_14.P [0x0224,0x0242) is an exact 30-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x053A,0x0558) status-loop handler (SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`). All eight callers were verified; BEQ.B +0x0236 loops to +0x0230 and RTS +0x0240 ends the function. Attempt `20261128-com14-0224-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve bytes without decompilation.

COM_14.P [0x157C,0x15AA) is an exact 46-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x1910,0x193E) helper (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`). Caller +0x0178 is BSR.W; nine instructions end in RTS +0x15A8. Attempt `20261128-com14-157c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Provenance unresolved; preserve bytes without decompilation.

COM_14.P [0x15AA,0x15DE) is an exact 52-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x193E,0x1972) dispatcher (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`). Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 bypasses RTS +0x15B4; terminal RTS +0x15DC. Attempt `20261128-com14-15aa-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve bytes without decompilation.

COM_14.P [0x2D12,0x2D1A) is an exact eight-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x405A,0x4062) constant helper (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`). Caller +0x000E is JSR(PC); MOVE.L #$BD00,D0 is followed by RTS +0x2D18. Attempt `20261128-com14-2d12-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve bytes without decompilation.

COM_14.P [0x2E54,0x2E76) is an exact 34-byte alias of the screened COM_10.P, COM_11.P, COM_12.P and COM_13.P helper (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`). Caller +0x0112 is BSR.W; five instructions end in RTS +0x2E74. Attempt `20261128-com14-2e54-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve bytes without decompilation.

COM_14.P [0x2F7C,0x2F88) is an exact 12-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x42C4,0x42D0) status-wait helper (SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). Four callers were verified; BEQ.B +0x2F84 loops to +0x2F7C and RTS +0x2F86 ends the function. Attempt `20261128-com14-2f7c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve bytes without decompilation.

COM_14.P [0x325C,0x3296) is an exact 58-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x45A4,0x45DE) helper (SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`). Caller +0x3BC6 is BSR.W; 18 instructions end in RTS +0x3294. Attempt `20261128-com14-325c-luna6m-01` corrected the candidate extent and closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve bytes without decompilation.

COM_14.P [0x3784,0x3826) is an exact 162-byte alias of the screened COM_10.P, COM_11.P, COM_12.P and COM_13.P dispatch routine (SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`). Caller +0x008C is JSR(PC); 37 instructions contain RTS exits at +0x3796/+0x3824 and BSR.W calls at +0x3804/+0x3818. Attempt `20261128-com14-3784-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Authorship unresolved; preserve bytes without decompilation.

COM_14.P [0x3826,0x386C) is an exact 70-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x4B6E,0x4BB4) helper (SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`). Caller +0x3818 is BSR.W; 18 instructions include RTS +0x386A and an adjacent helper call. Attempt `20261128-com14-3826-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Supplier unresolved; preserve bytes without decompilation.


COM_14.P [0x386C,0x3874) is an exact 8-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x4BB4,0x4BBC) helper (SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`). Caller +0x3846 is BSR.W; MOVE.B d2,(a1,d3.w), MOVE.B d3,d2, then RTS +0x3872. Attempt `20261128-com14-386c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. The helper verification preceded the formal claim; the deviation is recorded and no budget was charged. Ownership unresolved; preserve bytes without decompilation.


COM_14.P [0x3874,0x39DA) is an exact 358-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E routine (SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`). Caller +0x3804 is BSR.W; Capstone decodes 107 instructions with RTS exits +0x38B6/+0x3904/+0x39D8 and in-range branches. Attempt `20261128-com14-3874-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. All eight inventory hashes/lengths match. Supplier remains unresolved; preserve bytes without decompilation.


COM_14.P [0x3B40,0x3B7E) is an exact 62-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x30A6,0x30E4) helper (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). Callers +0x00B6/+0x0102/+0x017C are BSR.W; BNE.B +0x3B4C stays in range and RTS +0x3B7C ends the function. Attempt `20261128-com14-3b40-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. All six inventory hashes/lengths match; ownership remains unresolved. Preserve without decompilation.


COM_14.P [0x3B7E,0x3BE8) is an exact 106-byte alias of COM_10.P, COM_11.P, COM_12.P and COM_13.P (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`). Caller +0x0088 is JSR(PC); BNE +0x3B84 reaches +0x3BC6, DBRA +0x3BC2 loops to +0x3B9E, and RTS +0x3BE6 ends the routine. SRUN_A.P +0x30E4 is not byte-identical. Attempt `20261128-com14-3b7e-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. All six inventory hashes/lengths match. Ownership remains unresolved; preserve without decompilation.


COM_14.P [0x9004,0x9036) is an exact 50-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x4D90,0x4DC2) helper (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). Absolute JSRs +0x0092/+0x00C6 to `$FF9004` map to overlay file offset +0x9004 under base `$FF0000`; BSR.W +0x2D74 is the third caller. Eight instructions end RTS +0x9034. Attempt `20261128-com14-9004-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. All six inventory hashes/lengths match. Supplier remains unresolved; preserve without decompilation.


COM_14.P [0x9054,0x906A) is an exact 22-byte alias of COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x4DE0,0x4DF6) trampoline (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). Caller +0x0116 is absolute JSR `$FF9054`, mapping to file +0x9054 under overlay base `$FF0000`; the body ends with tail JMP `$FFE000`. Attempt `20261128-com14-9054-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. All six inventory hashes/lengths match. Supplier remains unresolved; preserve without decompilation.


COM_14.P [0x906A,0x90A8) is an exact 62-byte alias of the screened COM_10.P, COM_11.P, COM_12.P and COM_13.P polling helper (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`). Caller +0x9054 is JSR(PC); internal JSR +0x9072 calls adjacent +0x90A8; BTST +0x9076 is polled by BNE +0x907E; RTS +0x90A6 ends the routine. SRUN_A/M/X share only an aligned signature, not exact bytes. Attempt `20261128-com14-906a-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. All five COM inventory hashes/lengths match. Ownership remains unresolved; preserve without decompilation.


COM_14.P [0x90A8,0x90D6) is an exact 46-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and SRUN_A.P [0x4E34,0x4E62) reset helper (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). Caller +0x9072 is JSR(PC) to entry; 17 instructions end in RTS +0x90D4, and +0x90D6 begins the next boundary. Attempt `20261128-com14-90a8-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. All six inventory hashes/lengths match. Ownership unresolved; preserve without decompilation.


COM_20.P [0x0102,0x0122) is an exact 32-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and COM_14.P handler (SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`). Caller +0x0030 is BSR.W; the body calls +0x3B40 and ends at RTS +0x0120. Attempt `20261128-com20-0102-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. All six inventory hashes/lengths match. Ownership unresolved; preserve without decompilation.


COM_20.P [0x0122,0x01EE) is an exact 204-byte alias of the screened COM_10.P, COM_11.P, COM_12.P, COM_13.P and COM_14.P routine (SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`). Attempt `20261128-com20-0122-luna6m-01` corrected its provisional `[0x0122,0x0224)` window to the true function extent; caller +0x0040 is BSR.W, DBRA +0x01BC loops to +0x01BA and RTS +0x01EC ends the routine. It closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. All six inventory hashes/lengths match. Ownership unresolved; preserve without decompilation.


COM_20.P [0x0224,0x0242) is an exact 30-byte alias of the screened COM_10.P through COM_14.P polling helper and SRUN_A.P [0x053A,0x0558) (SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`). All seven inventory hashes/lengths match. Caller +0x004C is JSR(PC); the seven BSR.W callers, BEQ.B +0x0236→+0x0230 loop, and RTS +0x0240 were verified. Attempt `20261128-com20-0224-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x157C,0x15AA) is an exact 46-byte alias of the screened COM_10.P through COM_14.P helper and SRUN_A.P [0x1910,0x193E) (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`). All seven inventory hashes/lengths match. Caller +0x0178 is BSR.W; DBRA +0x158E loops to +0x158C; RTS +0x15A8 ends the helper. Attempt `20261128-com20-157c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x15AA,0x15DE) is an exact 52-byte alias of the screened COM_10.P through COM_14.P dispatcher and SRUN_A.P [0x193E,0x1972) (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`). All seven inventory hashes/lengths match. Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 bypasses RTS +0x15B4, and the dispatcher exits at RTS +0x15DC. Attempt `20261128-com20-15aa-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x2D12,0x2D1A) is an exact 8-byte alias of the screened COM_10.P through COM_14.P constant helper and SRUN_A.P [0x405A,0x4062) (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`). All six COM inventory hashes/lengths match. Caller +0x000E is JSR(PC); the helper loads `$BD00` into D0 and returns at +0x2D18. Attempt `20261128-com20-2d12-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x2E54,0x2E76) is an exact 34-byte alias of the screened COM_10.P through COM_14.P helper (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`). All six COM inventory hashes/lengths match. Caller +0x0112 is BSR.W; the five-instruction routine ends in RTS +0x2E74. Attempt `20261128-com20-2e54-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x2F7C,0x2F88) is an exact 12-byte alias of the screened COM_10.P through COM_14.P polling helper and SRUN_A.P [0x42C4,0x42D0) (SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). All seven inventory hashes/lengths match. Callers +0x003C/+0x0050 are JSR(PC); +0x0170/+0x2DA2 are BSR.W. BEQ.B +0x2F84 loops to entry; RTS +0x2F86 ends the helper. Attempt `20261128-com20-2f7c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x325C,0x3296) is an exact 58-byte alias of the screened COM_10.P through COM_14.P routine and SRUN_A.P [0x45A4,0x45DE) (SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`). All seven inventory hashes/lengths match. Caller +0x3BC6 is BSR.W; the 18-instruction body ends in RTS +0x3294. Attempt `20261128-com20-325c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x3784,0x3826) is an exact 162-byte alias of the screened COM_10.P through COM_14.P dispatch routine (SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`). All six COM inventory hashes/lengths match. Caller +0x008C is JSR(PC); internal calls at +0x3804/+0x3818 resolve to +0x3874/+0x3826; RTS exits are +0x3796/+0x3824. Attempt `20261128-com20-3784-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x3826,0x386C) is an exact 70-byte alias of the screened COM_10.P through COM_14.P table-walk helper and SRUN_A.P [0x4B6E,0x4BB4) (SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`). All seven inventory hashes/lengths match. Caller +0x3818 is BSR.W; internal branches/call to +0x384A/+0x386C and RTS +0x386A were verified. Attempt `20261128-com20-3826-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x386C,0x3874) is an exact 8-byte alias of the screened COM_10.P through COM_14.P helper and SRUN_A.P [0x4BB4,0x4BBC) (SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`). All seven inventory hashes/lengths match. Caller +0x3846 is BSR.W; two MOVE.B instructions and RTS +0x3872 end the helper. Attempt `20261128-com20-386c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x3874,0x39DA) is an exact 358-byte alias of the screened COM_10.P through COM_14.P dispatch routine, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`). All nine inventory hashes/lengths match. Caller +0x3804 is BSR.W; 107 instructions have in-range branches and RTS exits at +0x38B6, +0x3904 and +0x39D8. Attempt `20261128-com20-3874-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x3B40,0x3B7E) is an exact 62-byte alias of the screened COM_10.P through COM_14.P helper and SRUN_A.P [0x30A6,0x30E4) (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). All seven inventory hashes/lengths match. Callers +0x00B6/+0x0102/+0x017C are BSR.W; BNE.B +0x3B4C branches to +0x3B52; RTS +0x3B7C ends the helper. Attempt `20261128-com20-3b40-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x3B7E,0x3BE8) is an exact 106-byte alias of the screened COM_10.P through COM_14.P body (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`). All six COM inventory hashes/lengths match; SRUN_A.P +0x30E4 is not byte-identical. Caller +0x0088 is JSR(PC); BNE/DBRA paths, indirect JSR +0x3BB6 and RTS +0x3BE6 were verified. Attempt `20261128-com20-3b7e-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x9004,0x9036) is an exact 50-byte alias of the screened COM_10.P through COM_14.P helper and SRUN_A.P [0x4D90,0x4DC2) (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). All seven inventory hashes/lengths match. Absolute callers +0x0092/+0x00C6 target `$FF9004`, corresponding to file +0x9004 with overlay base `$FF0000`; +0x2D74 is BSR.W. RTS +0x9034 ends the body. Attempt `20261128-com20-9004-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x9054,0x906A) is an exact 22-byte alias of the screened COM_10.P through COM_14.P trampoline and SRUN_A.P [0x4DE0,0x4DF6) (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). All seven inventory hashes/lengths match. Caller +0x0116 is absolute JSR `$FF9054`, mapping to file +0x9054 via base `$FF0000`; internal JSR/LEA and tail JMP `$FFE000` were checked. Attempt `20261128-com20-9054-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x906A,0x90A8) is an exact 62-byte alias of the screened COM_10.P through COM_14.P polling helper (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`). All six COM inventory hashes/lengths match. Caller +0x9054 is JSR(PC); internal JSR +0x9072 calls adjacent +0x90A8; BTST/BNE form the poll loop; RTS +0x90A6 ends the body. SRUN_A/M/X remain aligned-signature-only. Attempt `20261128-com20-906a-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_20.P [0x90A8,0x90D6) is an exact 46-byte alias of the screened COM_10.P through COM_14.P reset helper and SRUN_A.P [0x4E34,0x4E62) (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). All seven inventory hashes/lengths match. Caller +0x9072 is JSR(PC); RTS +0x90D4 ends the body. Attempt `20261128-com20-90a8-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_21.P [0x0102,0x0122) is an exact 32-byte alias of the screened COM_10.P through COM_14.P and COM_20.P handler (SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`). All seven COM inventory hashes/lengths match. Caller +0x0030 is BSR.W; the handler calls +0x3B40 and ends at RTS +0x0120. Attempt `20261128-com21-0102-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_21.P [0x0122,0x01EE) is an exact 204-byte alias of the screened COM_10.P through COM_14.P and COM_20.P routine (SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`). All seven COM inventory hashes/lengths match. Caller +0x0040 is BSR.W; DBRA +0x01BC loops to +0x01BA; RTS +0x01EC ends the initializer. Attempt `20261128-com21-0122-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


COM_21.P [0x0224,0x0242) is an exact 30-byte alias of the screened COM_10.P through COM_14.P and COM_20.P polling helper and SRUN_A.P [0x053A,0x0558) (SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`). All eight inventory hashes/lengths match. Eight callers, the BEQ.B loop and RTS +0x0240 were verified. Attempt `20261128-com21-0224-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x157C,0x15AA) is an exact 46-byte alias of the screened COM_10.P through COM_14.P and COM_20.P state-copy helper and SRUN_A.P [0x1910,0x193E) (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`). All eight inventory hashes/lengths match. Caller +0x0178 is BSR.W; DBRA +0x158E loops to +0x158C; RTS +0x15A8 ends the helper. Attempt `20261128-com21-157c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x15AA,0x15DE) is an exact 52-byte alias of the screened COM_10.P through COM_14.P and COM_20.P dispatcher and SRUN_A.P [0x193E,0x1972) (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`). All eight inventory hashes/lengths match. Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 reaches +0x15B6 past RTS +0x15B4; BEQ.B +0x15DA loops to +0x15BC; terminal RTS is +0x15DC. Attempt `20261128-com21-15aa-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x2D12,0x2D1A) is an exact eight-byte alias of the screened COM_10.P through COM_14.P and COM_20.P helper plus SRUN_A.P [0x405A,0x4062) (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`). All eight inventory hashes/lengths match. Caller +0x000E is JSR(PC); the body is MOVE.L #$BD00,D0 followed by RTS +0x2D18. Attempt `20261128-com21-2d12-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x2E54,0x2E76) is an exact 34-byte alias of the screened COM_10.P through COM_14.P and COM_20.P helper (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x0112 is BSR.W; the five-instruction body terminates at RTS +0x2E74. The prior cross-module scan found 31 exact COM bodies and 43 aligned signatures, with SRUN_A/M/X variants using different immediates. Attempt `20261128-com21-2e54-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. COM_10.P remains PARTIAL at park 1 for unresolved ownership; COM_21 adds no attribution evidence. Preserve without decompilation.

COM_21.P [0x2F7C,0x2F88) is an exact 12-byte alias of the screened COM_10.P through COM_14.P and COM_20.P status-poll helper and SRUN_A.P [0x42C4,0x42D0) (SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). All 46 executable-candidate inventory hashes/lengths match. Four callers were verified: +0x003C/+0x0050 JSR(PC) and +0x0170/+0x2DA2 BSR.W. BEQ.B +0x2F84 loops to +0x2F7C; RTS +0x2F86 exits. Attempt `20261128-com21-2f7c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x325C,0x3296) is an exact corrected 58-byte alias of the screened COM_10.P through COM_14.P and COM_20.P routine and SRUN_A.P [0x45A4,0x45DE) (SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x3BC6 is BSR.W; BNE.W +0x3266 reaches +0x3270 within the body; RTS +0x3294 ends the routine. Attempt `20261128-com21-325c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x3784,0x3826) is an exact 162-byte alias of the screened COM_10.P through COM_14.P and COM_20.P dispatcher (SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x008C is JSR(PC); internal BSR.W +0x3804 reaches +0x3874 and +0x3818 reaches +0x3826. RTS exits are +0x3796 and +0x3824; conditional branches stay in range. Attempt `20261128-com21-3784-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x3826,0x386C) is an exact 70-byte alias of the screened COM_10.P through COM_14.P and COM_20.P table-walk helper and SRUN_A.P [0x4B6E,0x4BB4) (SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x3818 is BSR.W; BNE.W +0x3842 reaches +0x384A within the body; BSR.W +0x3846 calls adjacent +0x386C; RTS +0x386A ends this routine. Attempt `20261128-com21-3826-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x386C,0x3874) is an exact eight-byte alias of the screened COM_10.P through COM_14.P and COM_20.P helper and SRUN_A.P [0x4BB4,0x4BBC) (SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x3846 is BSR.W; the two MOVE.B instructions are followed by RTS +0x3872. Attempt `20261128-com21-386c-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x3874,0x39DA) is an exact 358-byte alias of the screened COM_10.P through COM_14.P and COM_20.P dispatcher, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA, and SRUN_X.P +0x332E (SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x3804 is BSR.W; 107 instructions include RTS exits +0x38B6/+0x3904/+0x39D8, all branch targets remain in range, and the body contains no BSR/JSR. Attempt `20261128-com21-3874-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x3B40,0x3B7E) is an exact 62-byte alias of the screened COM_10.P through COM_14.P and COM_20.P initializer and SRUN_A.P [0x30A6,0x30E4) (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). All 46 executable-candidate inventory hashes/lengths match. Callers +0x00B6/+0x0102/+0x017C are BSR.W; BNE.B +0x3B4C reaches +0x3B52 in range; RTS +0x3B7C ends the helper. Attempt `20261128-com21-3b40-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x3B7E,0x3BE8) is an exact 106-byte alias of the screened COM_10.P through COM_14.P and COM_20.P routine (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x0088 is JSR(PC); BNE +0x3B84 reaches +0x3BC6, DBRA +0x3BC2 loops to +0x3B9E, indirect JSR (A1) is +0x3BB6, and RTS +0x3BE6 ends the body. SRUN_A.P +0x30E4 is not byte-identical and remains a signature-only near-match. Attempt `20261128-com21-3b7e-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x9004,0x9036) is an exact 50-byte alias of the screened COM_10.P through COM_14.P and COM_20.P helper and SRUN_A.P [0x4D90,0x4DC2) (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). All 46 executable-candidate inventory hashes/lengths match. Absolute callers +0x0092/+0x00C6 target `$FF9004`, corresponding to file +0x9004 under overlay base `$FF0000`; caller +0x2D74 is BSR.W; RTS +0x9034 ends the body. Attempt `20261128-com21-9004-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x9054,0x906A) is an exact 22-byte alias of the screened COM_10.P through COM_14.P and COM_20.P trampoline and SRUN_A.P [0x4DE0,0x4DF6) (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x0116 is JSR $FF9054 and resolves to file +0x9054 under overlay base $FF0000. Internal JSR(PC) reaches +0x906A, followed by JSR $FFE010, LEA $A00008,A2 and tail JMP $FFE000. Attempt `20261128-com21-9054-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x906A,0x90A8) is an exact 62-byte alias of the screened COM_10.P through COM_14.P and COM_20.P polling helper (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x9054 is JSR(PC); internal JSR +0x9072 reaches +0x90A8; BTST +0x9076/BNE +0x907E form the poll loop; RTS +0x90A6 ends the body. SRUN_A/M/X share aligned signatures only, not exact bytes. Attempt `20261128-com21-906a-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.

COM_21.P [0x90A8,0x90D6) is an exact 46-byte alias of the screened COM_10.P through COM_14.P and COM_20.P reset helper and SRUN_A.P [0x4E34,0x4E62) (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). All 46 executable-candidate inventory hashes/lengths match. Caller +0x9072 is JSR(PC); RTS +0x90D4 ends the 17-instruction helper. Attempt `20261128-com21-90a8-luna6m-01` closed `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero. Ownership unresolved; preserve without decompilation.


2026-11-28 queue status: `COM_22.P [0x0102,0x0122)` was dispositioned `DEDUP_SKIPPED` after independent lead/helper verification. This does not increase the 17 game-authored function matches. All 46 executable-candidate hashes and lengths remain verified; ownership of the shared body is unresolved. The next generated candidate is `COM_22.P +0x0122` (caller +0x0040, zero parks).


2026-11-28 queue status: `COM_22.P [0x0122,0x01EE)` is `PARTIAL` after one park, not an authored match. Its body is an exact copy in COM_34.P and has a one-byte absolute-address operand variation from the widely shared initializer; attribution remains unresolved. The matched authored-function count remains 17. Next generated candidate: `COM_22.P +0x0224` (caller +0x004C; zero parks).


2026-11-28 queue status: `COM_22.P [0x0224,0x0242)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x157C` (caller +0x0178, zero parks).


2026-11-28 queue status: `COM_22.P [0x157C,0x15AA)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x15AA` (caller +0x0084, zero parks).


2026-11-28 queue status: `COM_22.P [0x15AA,0x15DE)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x2D12` (caller +0x000E, zero parks).


2026-11-28 queue status: `COM_22.P [0x2D12,0x2D1A)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x2E54` (caller +0x0112, zero parks).


2026-11-28 queue status: `COM_22.P [0x2E54,0x2E76)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x2F7C` (callers +0x003C/+0x0050/+0x0170/+0x2DA2, zero parks).


2026-11-28 queue status: `COM_22.P [0x2F7C,0x2F88)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x325C` (caller +0x3BC6, zero parks).


2026-11-28 queue status: `COM_22.P [0x325C,0x3296)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x3784` (caller +0x008C, zero parks).


2026-11-28 queue status: `COM_22.P [0x3784,0x3826)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x3826` (caller +0x3818, zero parks).


2026-11-28 queue status: `COM_22.P [0x3826,0x386C)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x386C` (caller +0x3846, zero parks).


2026-11-28 queue status: `COM_22.P [0x386C,0x3874)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x3874` (caller +0x3804, zero parks).


2026-11-28 queue status: `COM_22.P [0x3874,0x39DA)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x3B40` (callers +0x00B6/+0x0102/+0x017C, zero parks).


2026-11-28 queue status: `COM_22.P [0x3B40,0x3B7E)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x3B7E` (caller +0x0088, zero parks).


2026-11-28 queue status: `COM_22.P [0x3B7E,0x3BE8)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x9004` (callers +0x0092/+0x00C6/+0x2D74, zero parks).


2026-11-28 queue status: `COM_22.P [0x9004,0x9036)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x9054` (caller +0x0116, zero parks).


2026-11-28 queue status: `COM_22.P [0x9054,0x906A)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x906A` (caller +0x9054, zero parks).


2026-11-28 queue status: `COM_22.P [0x906A,0x90A8)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_22.P +0x90A8` (caller +0x9072, zero parks).


2026-11-28 queue status: `COM_22.P [0x90A8,0x90D6)` was dispositioned `DEDUP_SKIPPED` from prior exact-alias evidence; zero parks. This does not change the 17 game-authored matches. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x00AC` (callers +0x0054/+0x0132/+0x353C, zero parks).


2026-11-28 queue status: `COM_23.P [0x00AC,0x00C8)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x00C8` (caller +0x0030, zero parks).


2026-11-28 queue status: `COM_23.P [0x00C8,0x00E8)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x00E8` (caller +0x0040, zero parks).


2026-11-28 queue status: `COM_23.P [0x00E8,0x0184)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x01BA` (caller +0x017E, zero parks).


2026-11-29 queue status: `COM_23.P [0x01BA,0x01E8)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x01E8` (callers +0x004C/+0x012A/+0x350E/+0x3512/+0x3516/+0x351A/+0x3534/+0x3558, zero parks).


2026-11-29 queue status: `COM_23.P [0x01E8,0x01F8)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x17F6` (caller +0x0136, zero parks).


2026-11-29 queue status: `COM_23.P [0x17F6,0x1824)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x1824` (caller +0x0064, zero parks).


2026-11-29 queue status: `COM_23.P [0x1824,0x1858)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x2FE6` (callers +0x00C8/+0x013A, zero parks).


2026-11-29 queue status: `COM_23.P [0x2FE6,0x3010)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x3010` (caller +0x0068, zero parks).


2026-11-29 queue status: `COM_23.P [0x3010,0x3064)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x34A8` (caller +0x000E, zero parks).


2026-11-29 queue status: `COM_23.P [0x34A8,0x34B0)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x35EA` (caller +0x00D8, zero parks).


2026-11-29 queue status: `COM_23.P [0x35EA,0x360C)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x36C2` (callers +0x003C/+0x0050/+0x012E/+0x3538, zero parks).


2026-11-29 queue status: `COM_23.P [0x36C2,0x36CE)` closed `DEDUP_SKIPPED`; zero parks. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x3980` (caller +0x3042, zero parks).


2026-11-29 queue status: `COM_23.P [0x3980,0x39BA)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x3EBA` (caller +0x006C, zero parks).


2026-11-29 queue status: `COM_23.P [0x3EBA,0x3F36)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x3F36` (caller +0x3F28, zero parks).


2026-11-29 queue status: `COM_23.P [0x3F36,0x3F7C)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x3F7C` (caller +0x3F56, zero parks).


2026-11-29 queue status: `COM_23.P [0x3F7C,0x3F84)` closed `DEDUP_SKIPPED`; zero parks. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x3F84` (caller +0x3F14, zero parks).


2026-11-29 queue status: `COM_23.P [0x3F84,0x4078)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x88C4` (callers +0x0072/+0x350A, zero parks).


2026-11-29 queue status: `COM_23.P [0x88C4,0x88F6)` closed `PARTIAL`; park count 1 for this identity. No source-level match or ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x8942` (caller +0x00DC, zero parks).


2026-11-29 queue status: `COM_23.P [0x8942,0x8958)` closed `DEDUP_SKIPPED`; zero parks. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x8958` (caller +0x8942, zero parks).


2026-11-29 queue status: `COM_23.P [0x8958,0x8996)` closed `PARTIAL`; park count 1 for this identity. No source-level match or confirmed ownership attribution was established, so game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_23.P +0x8996` (caller +0x8960, zero parks).


2026-11-29 queue status: `COM_23.P [0x8996,0x89C4)` closed `DEDUP_SKIPPED`; zero parks. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_24.P +0x00AC` (callers +0x0054/+0x0132/+0x353C, zero parks).


2026-11-29 queue status: `COM_24.P [0x00AC,0x00C8)` closed `DEDUP_SKIPPED`; zero parks. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_24.P +0x00C8` (caller +0x0030, zero parks).


2026-11-29 queue status: `COM_24.P [0x00C8,0x00E8)` closed `DEDUP_SKIPPED`; zero parks. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths are verified. Next generated candidate: `COM_24.P +0x00E8` (caller +0x0040, zero parks).

2026-11-29 queue status: `COM_24.P [0x00E8,0x0184)` closed `DEDUP_SKIPPED`; zero parks. Exact alias and prior scan coverage verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x01BA` (caller +0x017E, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x01BA,0x01E8)` closed `DEDUP_SKIPPED`; zero parks. Exact alias and prior scan coverage verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x01E8` (eight recorded callers, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x01E8,0x01F8)` closed `DEDUP_SKIPPED`; zero parks. Exact alias, prior scan coverage and eight callers verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x17F6` (caller +0x0136, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x17F6,0x1824)` closed `DEDUP_SKIPPED`; zero parks. Exact alias and prior scan coverage verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x1824` (caller +0x0064, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x1824,0x1858)` closed `DEDUP_SKIPPED`; zero parks. Exact alias, prior scan, both RTS exits and table boundary verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x2FE6` (callers +0x00C8/+0x013A, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x2FE6,0x3010)` closed `DEDUP_SKIPPED`; zero parks. Exact eight-location body and both callers verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x3010` (caller +0x0068, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x3010,0x3064)` closed `DEDUP_SKIPPED`; zero parks. Exact alias and caller verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x34A8` (caller +0x000E, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x34A8,0x34B0)` closed `DEDUP_SKIPPED`; zero parks. Exact eight-overlay alias and caller verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x35EA` (caller +0x00D8, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x35EA,0x360C)` closed `DEDUP_SKIPPED`; zero parks. Exact alias and caller verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x36C2` (four recorded callers, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x36C2,0x36CE)` closed `DEDUP_SKIPPED`; zero parks. Exact alias, four callers and prior 43-copy scan verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x3980` (caller +0x3042, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x3980,0x39BA)` closed `DEDUP_SKIPPED`; zero parks. Exact alias and prior scan verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x3EBA` (caller +0x006C, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x3EBA,0x3F36)` closed `DEDUP_SKIPPED`; zero parks. Exact alias, caller and RTS exits verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x3F36` (caller +0x3F28, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x3F36,0x3F7C)` closed `DEDUP_SKIPPED`; zero parks. Exact alias, caller and prior signature scope verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x3F7C` (caller +0x3F56, zero parks); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x3F84,0x4078)` closed `DEDUP_SKIPPED`; zero parks. Prior exact-body/signature evidence already included COM_24; caller verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x88C4` (callers +0x0072/+0x350A); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x88C4,0x88F6)` closed `DEDUP_SKIPPED`; zero parks. Prior exact-body/signature evidence included COM_24; both callers verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x8942` (caller +0x00DC); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x8942,0x8958)` closed `DEDUP_SKIPPED`; zero parks. Exact body also aliases COM_22 and SRUN_A; caller verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x8958` (caller +0x8942); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x8958,0x8996)` closed `DEDUP_SKIPPED`; zero parks. Prior body/signature evidence included COM_24 and SRUN_A/M/X; caller verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_24.P +0x8996` (caller +0x8960); check dated logs before claiming.

2026-11-29 queue status: `COM_24.P [0x8996,0x89C4)` closed `DEDUP_SKIPPED`; zero parks. Exact reset-helper aliases and caller verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x0102` (caller +0x0030); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x0102,0x0122)` closed `DEDUP_SKIPPED`; zero parks. Exact COM aliases and caller verified; BIOS check did not identify source; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x0122` (caller +0x0040); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x0122,0x01EE)` closed `DEDUP_SKIPPED`; zero parks. Exact initializer alias, caller and boundary verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x0224` (eight direct callers); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x0224,0x0242)` closed `DEDUP_SKIPPED`; zero parks. Exact status-loop aliases, eight callers and boundary verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x157C` (caller +0x0178); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x157C,0x15AA)` closed `DEDUP_SKIPPED`; zero parks. Exact state-copy aliases, caller and RTS verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x15AA` (caller +0x0084); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x15AA,0x15DE)` closed `DEDUP_SKIPPED`; zero parks. Exact dispatcher aliases, caller and branch/return paths verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x2D12` (caller +0x000E); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x2D12,0x2D1A)` closed `DEDUP_SKIPPED`; zero parks. Exact helper aliases, caller and RTS verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x2E54` (caller +0x0112); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x2E54,0x2E76)` closed `DEDUP_SKIPPED`; zero parks. Exact COM setup aliases, caller and RTS verified; game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x2F7C` (four direct callers); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x2F7C,0x2F88)` closed `DEDUP_SKIPPED`; zero parks. Exact 12-byte polling-helper alias, four callers and RTS verified; game-authored matches remain 17. The prior 43-copy scan applies; ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x325C` (caller +0x3BC6); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x325C,0x3296)` closed `DEDUP_SKIPPED`; zero parks. Exact 58-byte alias, caller +0x3BC6, 18 instructions and RTS verified; game-authored matches remain 17. The prior seven-input scan applies and ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x3784` (caller +0x008C); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x3784,0x3826)` closed `DEDUP_SKIPPED`; zero parks. Exact 162-byte dispatcher alias, caller +0x008C, internal calls, branches and RTS exits verified; game-authored matches remain 17. Prior 34-copy scan applies and ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x3826` (caller +0x3818); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x3826,0x386C)` closed `DEDUP_SKIPPED`; zero parks. Exact 70-byte COM/SRUN_A alias, caller +0x3818, branch/internal-call paths and RTS verified; game-authored matches remain 17. The prior 35-copy scan applies and ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x386C` (caller +0x3846); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x386C,0x3874)` closed `DEDUP_SKIPPED`; zero parks. Exact 8-byte COM/SRUN_A alias, caller +0x3846, two MOVE.B instructions and RTS verified; game-authored matches remain 17. The prior all-46 inventory scan applies; ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x3874` (caller +0x3804); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x3874,0x39DA)` closed `DEDUP_SKIPPED`; zero parks. Exact 358-byte COM/SRUN_A/M/X alias, caller +0x3804, no internal BSR/JSR and all RTS exits verified; game-authored matches remain 17. Prior 34-copy scan applies; ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x3B40` (three callers); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x3B40,0x3B7E)` closed `DEDUP_SKIPPED`; zero parks. Exact 62-byte COM/SRUN_A alias, three callers, branch and RTS verified; game-authored matches remain 17. Prior 34-copy scan applies; ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x3B7E` (caller +0x0088); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x3B7E,0x3BE8)` closed `DEDUP_SKIPPED`; zero parks. Exact 106-byte COM alias and control flow verified; SRUN_A +0x30E4 is similar but not byte-identical. Game-authored matches remain 17. The prior COM scan applies; ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x9004` (three callers); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x9004,0x9036)` closed `DEDUP_SKIPPED`; zero parks. Exact 50-byte COM/SRUN_A alias, absolute/relative callers, overlay mapping and RTS verified; game-authored matches remain 17. Prior 35-body/43-signature scan applies; ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x9054` (caller +0x0116); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x9054,0x906A)` closed `DEDUP_SKIPPED`; zero parks. Exact 22-byte COM/SRUN_A trampoline, caller +0x0116 and absolute overlay mapping, internal transfers, and inventory identity verified; game-authored matches remain 17. Prior alias scan applies; ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x906A` (caller +0x9054); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x906A,0x90A8)` closed `DEDUP_SKIPPED`; zero parks. Exact 62-byte COM helper, caller +0x9054, internal JSR, poll loop, and RTS verified; SRUN_A/M/X are signature-only. Game-authored matches remain 17. Prior COM scan applies. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_30.P +0x90A8` (caller +0x9072); check dated logs before claiming.

2026-11-29 queue status: `COM_30.P [0x90A8,0x90D6)` closed `DEDUP_SKIPPED`; zero parks. Exact 46-byte COM/SRUN_A reset-helper alias, caller +0x9072, 17 instructions, RTS and inventory verified; game-authored matches remain 17. Prior COM scan applies; ownership evidence did not change. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: `COM_31.P +0x0102` (caller +0x0030); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks. The exact handler alias, caller, seven-instruction boundary, and inventory were verified; the prior COM scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x0122 (caller +0x0040); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks. The exact 204-byte COM initializer alias, caller, return boundary, and inventory were verified; prior 26-body/31-signature scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x0224 (eight callers); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks. Exact 30-byte COM/SRUN_A aliases, eight callers, branch loop, RTS, and inventory were verified; prior 34-location evidence applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x157C (caller +0x0178); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks. Exact 46-byte COM/SRUN_A aliases, caller, DBRA loop, RTS, and inventory were verified; the prior 33-copy scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x15AA (caller +0x0084); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks. The exact 52-byte dispatcher alias, caller, branch/return paths, and inventory were verified; prior 35-body/43-signature evidence applies. Authorship remains unresolved, consistent with the earlier COM_10 PARTIAL. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x2D12 (caller +0x000E); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks. Exact 8-byte COM/SRUN_A aliases, caller, MOVE.L/RTS body, and inventory were verified; prior 35-copy scan applies. Corrected a queue parser false positive: prose mentioning a previous PARTIAL is no longer counted as this function's outcome. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x2E54 (caller +0x0112); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks. The exact 34-byte COM setup alias, caller, hardware writes, RTS, and inventory were verified; prior 31-body/43-signature scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x2F7C (four callers); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks. Exact 12-byte status-helper aliases, four callers, BTST/BEQ loop, RTS, and inventory were verified; prior 43-copy scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x325C (caller +0x3BC6); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks. Exact 58-byte COM_20/30 aliases, caller, 18-instruction extent, RTS, and inventory were verified; prior scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x3784 (caller +0x008C); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks. Exact 162-byte COM_20/21/22 aliases, caller, internal calls, branch/loop paths, RTS exits, and inventory were verified; prior 34-copy scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x3826 (caller +0x3818); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks. Exact 70-byte COM_20/30 and SRUN_A aliases, caller, 18-instruction body, branch/internal-call targets, RTS, and inventory were verified; prior 35-copy scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x386C (caller +0x3846); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks. Exact 8-byte COM_10/20/21/22/30 and SRUN_A aliases, caller, indexed-byte copy body, RTS, and inventory were verified; prior 43-copy/45-template scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x3874 (caller +0x3804); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks. Exact 358-byte COM_10/20/30 and SRUN_A/M/X aliases, caller, 107-instruction extent, RTS exits, and inventory were verified; prior 34-copy scan applies. COM_10 remains PARTIAL with authorship/supplier unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x3B40 (callers +0x00B6/+0x0102/+0x017C); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks. Exact 62-byte COM_10/20/30 and SRUN_A alias, all three callers, branch target, RTS, and inventory were verified; prior 34-copy/35-signature scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x3B7E (caller +0x0088); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks. Exact 106-byte COM_10/20/30 aliases, caller, branch/call/loop paths, RTS, and inventory were verified; SRUN_A.P +0x30E4 is signature-similar but not byte-identical. Prior scan found 30 exact bodies/34 aligned signatures. COM_10 remains PARTIAL with authorship/supplier unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x9004 (callers +0x0092/+0x00C6/+0x2D74); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks. Exact 50-byte COM_20/30 and SRUN_A aliases, three caller mappings, 8-instruction body, RTS, and inventory were verified; prior 35-body/43-signature scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x9054 (caller +0x0116); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks. Exact 22-byte COM_20/30 and SRUN_A aliases, caller +0x0116 absolute JSR mapping, body calls, tail JMP, and inventory were verified; prior scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x906A (caller +0x9054); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks. Exact 62-byte COM_20/30 aliases, caller, internal call, poll loop, RTS, and inventory were verified; SRUN_A/M/X are signature-only matches, and the prior 30-body/43-signature scan applies. COM_10 remains PARTIAL with authorship/supplier unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_31.P +0x90A8 (caller +0x9072); check dated logs before claiming.

2026-11-29 queue status: COM_31.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks. Exact 46-byte COM_10/20/30 and SRUN_A aliases, caller, 17-instruction body, RTS, and inventory were verified; prior cross-image scan applies and ownership remains unresolved. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_32.P +0x0102 (caller +0x0030); check dated logs before claiming.

2026-11-29 queue status: COM_32.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks. Exact 32-byte COM_10/31 alias, caller, seven-instruction body, internal calls, RTS, and inventory were verified; prior scan found 30 exact COM bodies and 40 aligned templates, with no SRUN occurrence. Game-authored matches remain 17. All 46 executable-candidate hashes/lengths verify. The generated candidate catalog has 948 entries, including 17 accepted coverage entries. Next: COM_32.P +0x0122 (caller +0x0040); check dated logs before claiming.


2026-11-29 queue status: COM_32.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks. The 204-byte body (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903) exactly matches COM_10/30/31.P +0x0122. Caller +0x0040, 31-instruction decode, RTS +0x01EC, and full file inventory identity were verified by lead and GPT-6 Luna medium helper. COM_22 retains a distinct operand variant and its prior PARTIAL disposition. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x0224, callers +0x004C/+0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks. Its 30-byte body (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12) exactly matches the screened COM poll loop and SRUN_A.P +0x053A, SRUN_X.P +0x0302 and SRUN_M.PRG +0x05F6. Caller +0x004C is JSR(PC), seven BSR.W callers were verified, BEQ +0x0236 returns to +0x0230 and RTS is +0x0240. COM_32 full file identity matches inventory; helper and lead independently verified. The prior 34-location scan applies; no ownership evidence changed. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x157C, caller +0x0178; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks. The 46-byte body (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31) exactly matches screened COM_30/31.P +0x157C and SRUN_A.P [0x1910,0x193E). Caller +0x0178 is BSR.W; nine instructions include DBRA +0x158E to +0x158C and RTS +0x15A8. COM_32 full file hash/length match inventory; helper and lead independently verified. Prior 33-copy scan applies and ownership remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x15AA, caller +0x0084; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks. Its 52-byte body (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c) exactly matches screened COM_30/31.P +0x15AA and SRUN_A.P [0x193E,0x1972). Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 bypasses RTS +0x15B4, BEQ.B +0x15DA loops to +0x15BC and terminal RTS is +0x15DC. COM_32 full file hash/length match inventory; helper and lead independently verified. Prior 35-body/43-signature evidence applies; COM_10 authorship remains PARTIAL and unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x2D12, caller +0x000E; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks. Its eight bytes (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e) exactly match screened COM_30/31.P +0x2D12 and SRUN_A.P [0x405A,0x4062). Caller +0x000E is JSR(PC); MOVE.L #$BD00,D0; RTS +0x2D18. COM_32 full file hash/length match inventory; helper and lead verified. Prior 35-copy scan applies; source remains unattributed. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x2E54, caller +0x0112; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks. Its 34-byte body (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909) exactly matches screened COM_10/30/31.P +0x2E54. Caller +0x0112 is BSR.W; five instructions write $FFFD0E/$FFFD08 and $A12006 before RTS +0x2E74. COM_32 full file hash/length match inventory; helper and lead independently verified. Prior 31-body/43-signature scan applies; ownership remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x2F7C, callers +0x003C/+0x0050/+0x0170/+0x2DA2; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks. Its 12-byte body (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa) exactly matches screened COM_30/31.P +0x2F7C and existing COM/SRUN aliases. Callers +0x003C/+0x0050 are JSR(PC); +0x0170/+0x2DA2 are BSR.W. BTST.B #0,$A12003 and BEQ.B +0x2F84 loop to +0x2F7C; RTS +0x2F86. COM_32 full file identity matches inventory; helper and lead verified. Prior 43-copy scan applies; game-authored matches remain 17. Catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x325C, caller +0x3BC6; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks. Its 58-byte body (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b) exactly matches screened COM_20/30/31.P +0x325C. Caller +0x3BC6 is BSR.W; 18 instructions end at RTS +0x3294. COM_32 full file hash/length match inventory; helper and lead verified. Existing COM_20/30 alias evidence applies; ownership remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x3784, caller +0x008C; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks. The 162-byte body (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136) exactly matches screened COM_20/21/22/30/31.P +0x3784. Caller +0x008C is JSR(PC); 37 instructions include BSR.W +0x3804 to +0x3874 and +0x3818 to +0x3826; RTS exits +0x3796/+0x3824. COM_32 file identity matches inventory; helper and lead verified. Prior 34-copy scan applies; ownership remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x3826, caller +0x3818; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks. The 70-byte body (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc) exactly matches screened COM_20/30/31.P +0x3826 and SRUN_A.P [0x4B6E,0x4BB4). Caller +0x3818 is BSR.W; 18 instructions include BNE.W +0x3842 to +0x384A, BSR.W +0x3846 to +0x386C and RTS +0x386A. COM_32 file identity matches inventory; helper and lead verified. Prior 35-copy scan applies; ownership remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x386C, caller +0x3846; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks. Its eight-byte body (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b) exactly matches screened COM_10/20/30/31.P +0x386C and SRUN_A.P [0x4BB4,0x4BBC). Caller +0x3846 is BSR.W; body is MOVE.B D2,(A1,D3.W), MOVE.B D3,D2 and RTS +0x3872. COM_32 full file identity matches inventory; helper and lead verified. Prior 43-copy/45-template scan applies; ownership remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x3874, caller +0x3804; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks. Its 358-byte body (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370) exactly matches screened COM_10/20/30/31.P +0x3874, SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E. Caller +0x3804 is BSR.W; 107 instructions contain no internal BSR/JSR; RTS exits are +0x38B6/+0x3904/+0x39D8. COM_32 full file identity matches inventory; helper and lead verified. Prior 34-copy scan applies; COM_10 ownership remains PARTIAL/unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x3B40, callers +0x00B6/+0x0102/+0x017C; check dated logs before claim.


2026-11-29 queue status: COM_32.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks. Its 62-byte body (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121) exactly matches screened COM_10/20/30/31.P +0x3B40 and SRUN_A.P [0x30A6,0x30E4). Callers +0x00B6/+0x0102/+0x017C are BSR.W; BNE.B +0x3B4C targets +0x3B52; RTS +0x3B7C. COM_32 full file identity matches inventory; helper and lead verified. Prior 34-copy/35-signature scan applies; ownership remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x3B7E, caller +0x0088; check dated logs before claim.

2026-11-29 queue status: COM_32.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks. Its 106-byte body (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a) exactly matches screened COM_10/20/21/22/30/31.P +0x3B7E. SRUN_A.P +0x30E4 is similar but byte-different (same-length SHA-256 4531993a529c944e7d2351fa9d1734468d58c9e7694891221ac8a4ed0a37d970). Caller +0x0088 is JSR(PC); BNE +0x3B84 to +0x3BC6; DBRA +0x3BC2 to +0x3B9E; indirect JSR +0x3BB6; BSR.W +0x3BC6 to +0x325C; RTS +0x3BE6. COM_32 full file identity matches inventory; helper and lead verified. COM_10 ownership remains PARTIAL/unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x9004, callers +0x0092/+0x00C6/+0x2D74; check dated logs before claim.

2026-11-29 queue status: COM_32.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks. Its 50-byte body (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88) exactly matches COM_30/31.P +0x9004 and SRUN_A.P [0x4D90,0x4DC2). Eight instructions end with RTS +0x9034. Callers +0x0092/+0x00C6 are absolute JSRs to 0xFF9004, mapping to file +0x9004 under overlay base 0xFF0000; +0x2D74 is BSR.W to +0x9004. COM_32 full file identity matches inventory; GPT-6 Luna medium helper and lead independently verified; the prior 35-body/43-signature scan applies. No supplier attribution was added. The initial close log omitted the numeric caller target/base because of shell interpolation; a same-attempt corrected CLOSE event was appended, retaining the original audit event. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x9054, caller +0x0116; check dated logs before claim.

2026-11-29 queue status: COM_32.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks. Its 22-byte body (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682) exactly matches COM_20/21/22/30/31.P +0x9054 and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x0116 is absolute JSR 0xFF9054, mapped to file +0x9054 under overlay base 0xFF0000. The body calls +0x906A and 0xFFE010, loads 0xA00008 into A2, then jumps to 0xFFE000. COM_32 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior exact-copy evidence applies. No supplier attribution was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x906A, caller +0x9054; check dated logs before claim.

2026-11-29 queue status: COM_32.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks. Its 62-byte body (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011) exactly matches screened COM_20/21/22/30/31.P +0x906A. Caller +0x9054 is JSR(PC); internal JSR +0x9072 reaches +0x90A8; the helper polls 0xA11100 and copies 8 bytes from 0xFF90D6 and 0x1FF8 bytes from 0x220000 before RTS +0x90A6. COM_32 full file identity matches inventory; GPT-6 Luna medium helper and lead independently verified; prior 30-body/43-signature scan applies. SRUN_A/M/X remain signature-only, and COM_10 ownership is unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_32.P +0x90A8, caller +0x9072; check dated logs before claim.

2026-11-29 queue status: COM_32.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks. Its 46-byte body (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170) exactly matches COM_10/20/21/22/30/31.P +0x90A8 and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072 is JSR(PC). The helper writes 0 to 0xA11200, waits through 14 NOPs, writes 0x0100, then returns at +0x90D4. COM_32 full file identity matches inventory; GPT-6 Luna medium helper and lead independently verified; prior cross-image alias scan applies. Ownership remains unresolved and no supplier attribution was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x0102, caller +0x0030; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks. Its 32-byte body (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90) exactly matches COM_10/11/12/13/14/20/21/22/30/31.P +0x0102. Caller +0x0030 is BSR.W; body calls +0x3B40 and +0x2E54, then returns at +0x0120. COM_33 full length/hash match inventory; GPT-6 Luna medium helper and lead verified. The prior COM survey found 30 exact bodies and 40 aligned templates, with no SRUN_A/M/S/X occurrence. No source attribution was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x0122, caller +0x0040; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks. Its 204-byte body (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903) exactly matches screened COM_10/11/12/13/14/20/21/30/31.P +0x0122. Caller +0x0040 is BSR.W; DBRA +0x01BC branches to +0x01BA; RTS +0x01EC. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified. Prior scan found 26 exact COM bodies and 31 aligned signatures; COM_22's operand variant remains separate. No new source attribution. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x0224, callers +0x004C/+0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks. Its 30-byte body (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12) exactly matches screened COM_10/11/12/13/14/20/21/22/30/31.P +0x0224 and SRUN_A.P +0x053A. Caller +0x004C is JSR(PC); seven BSR.W callers are +0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2. BEQ +0x0236 loops to +0x0230; RTS +0x0240. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified. Prior scan found 34 exact/template locations; no ownership or supplier attribution was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x157C, caller +0x0178; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks. Its 46-byte body (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31) exactly matches screened COM_10/11/12/13/14/20/21/22/30/31.P +0x157C and SRUN_A.P [0x1910,0x193E). Caller +0x0178 is BSR.W; the body copies ten longwords to state memory, clears two state bytes, loops with DBRA +0x158E to +0x158C, and returns at +0x15A8. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior scan found 33 exact copies. No source attribution was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x15AA, caller +0x0084; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks. Its 52-byte body (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c) exactly matches COM_10/11/12/13/14/20/21/22/30/31.P +0x15AA and SRUN_A.P [0x193E,0x1972). Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 to +0x15B6 bypasses RTS +0x15B4, BEQ.B +0x15DA loops to +0x15BC, indirect dispatch uses table +0x15DE, and final RTS is +0x15DC. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior scan found 35 exact bodies/43 signatures. COM_10 ownership remains PARTIAL/unresolved; no supplier evidence was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x2D12, caller +0x000E; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks. Its eight-byte body (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e) exactly matches COM_10/11/12/13/14/20/21/22/30/31.P +0x2D12 and SRUN_A.P [0x405A,0x4062). Caller +0x000E is JSR(PC); body loads 0xBD00 into D0 and returns at +0x2D18. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior scan found 35 exact copies. No new ownership or source attribution. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x2E54, caller +0x0112; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks. Its 34-byte body (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909) exactly matches screened COM_10/11/12/13/14/20/21/22/30/31/32.P +0x2E54. Caller +0x0112 is BSR.W; five instructions end at RTS +0x2E74. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified. Prior scan found 31 exact bodies and 43 aligned signatures; no authorship evidence was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x2F7C, callers +0x003C/+0x0050/+0x0170/+0x2DA2; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks. Its 12-byte polling helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa) exactly matches screened COM_31/32.P +0x2F7C and SRUN_A.P [0x42C4,0x42D0). Callers +0x003C/+0x0050 are JSR(PC); +0x0170/+0x2DA2 are BSR.W; BTST.B #0,0xA12003 loops on BEQ and RTS is +0x2F86. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior scan found 43 copies. No source attribution was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x325C, caller +0x3BC6; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks. Its 58-byte seed-mix helper (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b) exactly matches screened COM_31/32.P +0x325C and SRUN_A.P [0x45A4,0x45DE). Caller +0x3BC6 is BSR.W; 18 instructions restore D1 and end at RTS +0x3294. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior scan found 35 exact bodies. Supplier ownership remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x3784, caller +0x008C; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks. Its 162-byte dispatcher/scanner body (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136) exactly matches COM_10/20/21/22/30/31/32.P +0x3784 and previously identified SRUN_A.P +0x4ACC, SRUN_M.PRG +0x60DA, and SRUN_X.P +0x323E copies. Caller +0x008C is JSR(PC); internal BSR targets are +0x3874/+0x3826; RTS exits +0x3796/+0x3824. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior screen found 34 exact/template locations. Supplier attribution remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x3826, caller +0x3818; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks. Its 70-byte helper (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc) exactly matches screened COM_30/31/32.P +0x3826 and SRUN_A.P [0x4B6E,0x4BB4). Caller +0x3818 is BSR.W; internal BSR.W +0x3846 reaches +0x386C; RTS is +0x386A. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior scan found 35 exact copies. No new attribution. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x386C, caller +0x3846; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks. Its eight-byte helper (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b) exactly matches screened COM_10/20/30/31/32.P +0x386C and SRUN_A.P [0x4BB4,0x4BBC). Caller +0x3846 is BSR.W; two byte moves are followed by RTS +0x3872. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior scan found 43 exact copies and 45 aligned templates. No new attribution. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x3874, caller +0x3804; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks. Its 358-byte routine (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370) exactly matches screened COM overlays and SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA, SRUN_X.P +0x332E. Caller +0x3804 is BSR.W; 107 instructions, no internal calls; RTS exits +0x38B6/+0x3904/+0x39D8. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior cross-image scan applies. No provenance was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x3B40, callers +0x00B6/+0x0102/+0x017C; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks. Its 62-byte initializer (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121) exactly matches screened COM overlays and SRUN_A.P [0x30A6,0x30E4). Callers +0x00B6/+0x0102/+0x017C are BSR.W; BNE.B +0x3B4C targets +0x3B52; RTS +0x3B7C. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior cross-image screens apply. No provenance was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x3B7E, caller +0x0088; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks. Its 106-byte routine (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a) exactly matches screened COM overlays; SRUN_A.P +0x30E4 remains similar but byte-different. Caller +0x0088 is JSR(PC); 27 instructions include the loop, indirect JSR and BSR.W to +0x325C, then RTS +0x3BE6. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior COM scan applies. No new attribution. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x9004, callers +0x0092/+0x00C6/+0x2D74; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks. Its 50-byte helper (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88) exactly matches screened COM overlays and SRUN_A.P [0x4D90,0x4DC2). Eight instructions end RTS +0x9034; callers +0x0092/+0x00C6 map absolute 0xFF9004 to overlay file +0x9004, and +0x2D74 is BSR.W. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior cross-image screens apply. No provenance added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x9054, caller +0x0116; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks. Its 22-byte trampoline (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682) exactly matches screened COM overlays and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x0116 is absolute JSR 0xFF9054, mapped to file +0x9054 under overlay base 0xFF0000. The body calls +0x906A and 0xFFE010, sets A2 to 0xA00008, and jumps to 0xFFE000. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior cross-image screens apply. No new provenance. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x906A, caller +0x9054; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks. Its 62-byte Z80 load helper (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011) exactly matches screened COM overlays; SRUN_A/M/X remain signature-only. Caller +0x9054 is JSR(PC); internal JSR +0x9072 targets +0x90A8; the routine polls A11100 and transfers data before RTS +0x90A6. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior scan found 30 exact bodies and 43 aligned signatures. No ownership evidence was added. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_33.P +0x90A8, caller +0x9072; check dated logs before claim.

2026-11-29 queue status: COM_33.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks. Its 46-byte Z80 reset helper (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170) exactly matches screened COM overlays and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072 is JSR(PC); 17 instructions write 0 then 0x0100 to A11200 with 14 NOPs and RTS +0x90D4. COM_33 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior cross-image screens apply. No new provenance. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x0102, caller +0x0030; check dated logs before claim.

2026-11-29 queue status: COM_34.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks. Its 32-byte startup handler (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90) exactly matches screened COM overlays. Caller +0x0030 is BSR.W; seven instructions call +0x3B40/+0x2E54 and return at +0x0120. COM_34 full file identity matches inventory; GPT-6 Luna medium helper and lead verified; prior survey found 30 exact bodies/40 aligned templates with no SRUN occurrence. No new provenance. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x0122, caller +0x0040; check dated logs before claim.

2026-11-29 queue status: COM_34.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks. It is a 204-byte exact copy of the COM_22 operand variant (SHA-256 41f10cbfdd3fb55d9f031793e598dee00d9e7e9f6df83756c33f005d83552897), already identified by COM_22's 46-input audit; one address operand at +0x0141 differs from the common COM body. Caller +0x0040 is BSR.W; 31 instructions end RTS +0x01EC. COM_34 inventory identity matches. Helper dispatch was skipped under the equivalent-attempt rule; source ownership remains unresolved. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x0224, callers +0x004C/+0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks. Its 30-byte poll helper (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12) exactly matches screened COM_30/31/32/33 and SRUN_A.P +0x053A. Eight callers, the BEQ loop, RTS and inventory identity were verified by a GPT-6 Luna medium helper and lead. The prior 34-location scan applies; no new source attribution. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x157C, caller +0x0178; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks. Its 46-byte routine (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31) exactly matches screened COM_30/31/33.P and SRUN_A.P [0x1910,0x193E). Caller +0x0178, DBRA loop, RTS and inventory identity were verified by a GPT-6 Luna medium helper and lead. The earlier 33-body scan applies; no new authorship evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x15AA, 84 callers; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks. Its 52-byte dispatcher (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c) exactly matches screened COM_10/11/12/13/14.P and SRUN_A.P [0x193E,0x1972). Caller, both branch/return paths and inventory identity were checked against the prior full 46-input scan; no new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x2D12, caller +0x000E; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks. Its 8-byte constant-return helper (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e) exactly matches screened COM overlays and SRUN_A.P [0x405A,0x4062). Caller, immediate load, RTS and inventory identity match prior evidence; the 46-input scan found 35 copies. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x2E54, caller +0x0112; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks. Its 34-byte setup helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909) exactly matches COM_33.P +0x2E54 and the previously scanned COM body. The aligned 5-instruction signature occurs in 43 locations across 46 verified inputs; SRUN_A/M/X variants have different immediates. Caller, writes and RTS were confirmed; COM_34 inventory identity matches. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x2F7C, callers +0x003C/+0x0050/+0x0170/+0x2DA2; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks. Its 12-byte VBlank polling helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa) exactly matches screened COM copies and SRUN_A.P [0x42C4,0x42D0). Four callers, BTST/BEQ loop, RTS and inventory identity were verified against the prior 43-copy scan. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x325C, caller +0x3BC6; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks. Its 58-byte seed-mix helper (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b) matches screened COM copies and SRUN_A.P [0x45A4,0x45DE). Caller +0x3BC6, 18-instruction body, RTS and inventory identity were verified; prior scans found 35 exact bodies. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x3784, caller +0x008C; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks. Its 162-byte state-dispatch routine (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417833f967d503032bb420d136) exactly matches the previously screened COM/SRUN bodies. Caller, 37 instructions, internal calls, DBRA loop, RTS exits and inventory identity were verified; the prior scan found 34 exact bodies/signatures. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x3826, caller +0x3818; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks. Its 70-byte table-walk helper (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc) matches screened COM copies and SRUN_A.P [0x4B6E,0x4BB4). Caller, 18 instructions, branch, nested call, RTS and inventory identity were verified against the prior 35-copy scan. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x386C, caller +0x3846; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks. Its 8-byte indexed-byte-copy helper (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b) exactly matches screened COM copies and SRUN_A.P [0x4BB4,0x4BBC). Caller +0x3846, copy instructions, RTS and inventory identity were verified; prior scan found 43 exact copies and 45 templates. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x3874, caller +0x3804; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks. Its 358-byte dispatcher (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370) matches screened COM/SRUN_A/M/X copies. Caller, 107 instructions, lack of internal calls, three RTS exits and inventory identity were verified; prior scans found 34 exact bodies/signatures. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x3B40, callers +0x00B6/+0x0102/+0x017C; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks. Its 62-byte state initializer (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121) matches screened COM copies and SRUN_A.P [0x30A6,0x30E4). Three callers, BNE branch, RTS and inventory identity were verified; prior scan found 34 exact bodies/35 aligned signatures. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x3B7E, caller +0x0088; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks. Its 106-byte dispatcher (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a) exactly matches screened COM bodies; SRUN_A.P +0x30E4 is similar but not byte-identical. Caller, 27 instructions, loop, indirect call, nested BSR, RTS and inventory identity were verified; prior scan found 30 exact COM bodies and 34 aligned signatures. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17; all 46 executable-candidate hashes/lengths verify. Next: COM_34.P +0x9004, callers +0x0092/+0x00C6/+0x2D74; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks. Its 50-byte setup helper (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88) is an exact screened COM/SRUN_A alias. Two absolute overlay callers, one relative caller, RTS and inventory identity were verified; the prior screen covered 35 exact bodies across 46 executable candidates. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_34.P +0x9054, caller +0x0116; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks. Its 22-byte load trampoline (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682) exactly matches screened COM/SRUN_A copies. Absolute caller, transfer targets and inventory identity were verified against the previous cross-image scan. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_34.P +0x906A, caller +0x9054; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks. Its 62-byte Z80 loader (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011) exactly matches previously screened COM copies. Caller, body boundary, RTS and inventory identity were verified against the earlier scan. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_34.P +0x90A8, caller +0x9072; check dated logs before claim.


2026-11-29 queue status: COM_34.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks. Its 46-byte Z80 reset helper (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170) matches screened COM/SRUN_A copies. Caller, reset writes, NOP delay, RTS and inventory identity were verified against the prior scan. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x0102, caller +0x0030; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks. Its 32-byte handler (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90) exactly matches screened COM overlays. Caller, seven instructions, RTS and inventory were verified; the earlier BIOS comparison remains inconclusive because only a five-byte prefix overlaps. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x0122, caller +0x0040; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks. Its 204-byte initializer (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903) exactly matches the screened COM_31/COM_10 body. Caller, DBRA loop, RTS and inventory identity were verified; COM_22's operand variant is separately tracked. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x0224, eight callers; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks. Its 30-byte polling helper (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12) matches previously screened COM copies. Eight callers, loop, RTS and inventory identity were verified by GPT-6 Luna medium and lead; prior scan found 34 exact/template locations. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x157C, caller +0x0178; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks. Its 46-byte state-copy helper (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31) exactly matches prior COM/SRUN_A copies. Caller, DBRA loop, RTS and inventory were verified by GPT-6 Luna medium and lead; prior cross-image scan already covered the routine. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x15AA, caller +0x0084; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks. Its 52-byte dispatcher (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c) matches screened COM/SRUN_A copies. Caller, branches, indirect dispatch, RTS exits and inventory were verified by GPT-6 Luna medium and lead; prior scan found 35 bodies/43 signatures. COM_10 provenance remains PARTIAL. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x2D12, caller +0x000E; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks. Its eight-byte constant helper (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e) matches previously screened COM/SRUN_A copies. Caller, MOVE.L immediate, RTS and inventory were verified by GPT-6 Luna medium and lead; prior scan found 35 exact copies across 46 inputs. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x2E54, caller +0x0112; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks. Its 34-byte setup helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909) matches screened COM copies; SRUN occurrences are immediate-operand variants, not exact aliases. Caller, hardware writes, RTS and inventory were verified by GPT-6 Luna medium and lead; prior scan found 31 COM bodies/43 signatures. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x2F7C, four callers; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks. Its 12-byte VBlank poll helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa) matches screened COM/SRUN_A copies. Four callers, branch loop, RTS and inventory were verified by GPT-6 Luna medium and lead; prior scan found 43 exact copies. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x325C, caller +0x3BC6; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks. Its 58-byte seed-mix helper (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b) matches screened COM and SRUN_A copies. Caller, 18-instruction body, RTS and inventory were verified by GPT-6 Luna medium and lead; prior scan found 35 exact bodies. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x3784, caller +0x008C; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks. Its 162-byte state dispatcher (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136) matches screened COM copies. Caller, branches, DBRA, internal BSRs, RTS exits and inventory were verified by GPT-6 Luna medium and lead; prior scan found 34 exact bodies/signatures. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x3826, caller +0x3818; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks. Its 70-byte table-walk helper (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc) matches screened COM/SRUN_A copies. Caller, branches, nested call, DBRA loops, RTS and inventory were verified by GPT-6 Luna medium and lead; prior scan found 35 exact copies. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x386C, caller +0x3846; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks. Its 8-byte indexed-copy helper (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b) matches screened COM/SRUN_A copies. Caller, two copy instructions, RTS and inventory were verified by GPT-6 Luna medium and lead; prior scan found 43 exact copies/45 templates. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x3874, caller +0x3804; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks. Its 358-byte dispatcher (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370) matches screened COM and SRUN_A/M/X copies. Caller, 107-instruction extent, lack of internal calls, three RTS exits and inventory were verified by GPT-6 Luna medium and lead; prior scan found 34 exact bodies/signatures. COM_10 provenance remains PARTIAL. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x3B40, three callers; check dated logs before claim.


2026-11-29 queue status: COM_35.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks. Its 62-byte memory initializer (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121) matches screened COM/SRUN_A copies. Three callers, branch, two DBRA loops, RTS and inventory were verified by GPT-6 Luna medium and lead; prior scan found 34 exact bodies/35 signatures. No new ownership evidence. Game-authored matches remain 17; catalog entries 948, accepted coverage entries 17. Next: COM_35.P +0x3B7E, caller +0x0088; check dated logs before claim.

COM_35.P [0x3B7E,0x3BE8) is an exact 106-byte alias of the screened COM handler (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`), matching COM_10/30/31/33/34.P. Caller +0x0088 is JSR(PC); 27 instructions include BNE/DBRA loops, an indirect JSR, BSR.W to +0x325C and RTS +0x3BE6. The SRUN_A.P +0x30E4 routine is similar but not byte-identical. GPT-6 Luna medium attempt `20261129-com35-3b7e-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership and COM_10 provenance remain unresolved; preserve without decompilation. Next queue candidate: COM_35.P +0x9004, callers +0x0092/+0x00C6/+0x2D74.

COM_35.P [0x9004,0x9036) is an exact 50-byte alias of the screened COM setup helper (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`), matching COM_30/31/33/34.P. Callers +0x0092/+0x00C6 are absolute JSR $FF9004 resolved through overlay base $FF0000; +0x2D74 is BSR.W. Eight instructions end at RTS +0x9034. GPT-6 Luna medium attempt `20261129-com35-9004-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_35.P +0x9054, caller +0x0116.

COM_35.P [0x9054,0x906A) is an exact 22-byte alias of the screened load trampoline (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`), matching COM_30/31/33/34.P and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x0116 is absolute JSR $FF9054 resolved through overlay base $FF0000. Its four instructions call +0x906A, call $FFE010, load $A00008 into A2 and jump to $FFE000. GPT-6 Luna medium attempt `20261129-com35-9054-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_35.P +0x906A, caller +0x9054.

COM_35.P [0x906A,0x90A8) is an exact 62-byte alias of the screened Z80 loader (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`), matching COM_10/30/31/33/34.P. Caller +0x9054 is JSR(PC); internal JSR +0x9072 reaches +0x90A8; BTST/BNE polls the bus; copy loops and RTS +0x90A6 were verified. GPT-6 Luna medium attempt `20261129-com35-906a-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_35.P +0x90A8, caller +0x9072.

COM_35.P [0x90A8,0x90D6) is an exact 46-byte alias of the screened Z80 reset helper (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`), matching COM_30/31/32/33/34.P and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072 is JSR(PC); 17 instructions write 0 and then $0100 to $A11200 with a 14-NOP delay, ending RTS +0x90D4. GPT-6 Luna medium attempt `20261129-com35-90a8-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x0102, caller +0x0030.

COM_40.P [0x0102,0x0122) is an exact 32-byte alias of the screened startup handler (SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`), matching COM_10/11/12/13/14/20/21/22/30/31/32/33/34.P. Caller +0x0030 is BSR.W; seven instructions call +0x3B40/+0x2E54/$FF9054, restore SR and end at RTS +0x0120. GPT-6 Luna medium attempt `20261129-com40-0102-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x0122, caller +0x0040.

COM_40.P [0x0122,0x01EE) is the common 204-byte setup-body variant (SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`), exactly matching COM_10/30. COM_22/34 contain a distinct operand variant with one byte difference at +0x0141. Caller +0x0040 is BSR.W; 31 instructions end at RTS +0x01EC. GPT-6 Luna medium attempt `20261129-com40-0122-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x0224, eight callers.

COM_40.P [0x0224,0x0242) is an exact 30-byte alias of the screened polling helper (SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`), matching COM_30/31/33/34 and SRUN_A. Eight callers, the $FFC3F4 compare/BEQ loop, RTS +0x0240 and inventory were verified. GPT-6 Luna medium attempt `20261129-com40-0224-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x157C, caller +0x0178.

COM_40.P [0x157C,0x15AA) is an exact 46-byte alias of the screened state-copy helper (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`), matching COM_30/31/33/34.P and SRUN_A.P [0x1910,0x193E). Caller +0x0178 is BSR.W; the routine copies ten longwords from $210000 to $FFCE82, stores a pointer, clears state, loops with DBRA and returns at +0x15A8. GPT-6 Luna medium attempt `20261129-com40-157c-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x15AA, caller +0x0084.

COM_40.P [0x15AA,0x15DE) is an exact 52-byte alias of the screened state dispatcher (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`), matching COM_30/31/33/34 and SRUN_A.P [0x193E,0x1972). Caller +0x0084 is JSR(PC); conditional exits, loop, indirect dispatch table and RTS +0x15DC were verified. GPT-6 Luna medium attempt `20261129-com40-15aa-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x2D12, caller +0x000E.

COM_40.P [0x2D12,0x2D1A) is an exact eight-byte alias of the screened constant helper (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`), matching COM_10/11/12/13/14/20/21/22/30/31/34.P and SRUN_A.P [0x405A,0x4062). Caller +0x000E is JSR(PC); the helper returns $BD00 and ends at RTS +0x2D18. GPT-6 Luna medium attempt `20261129-com40-2d12-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x2E54, caller +0x0112.

COM_40.P [0x2E54,0x2E76) is an exact 34-byte alias of the screened COM setup helper (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`), matching COM_10/30/33/34. Caller +0x0112 is BSR.W; five instructions write to $FFFD0E/$FFFD08/$A12006 and end with RTS +0x2E74. SRUN_A/M/X have immediate-value variants only. GPT-6 Luna medium attempt `20261129-com40-2e54-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x2F7C, four callers.

COM_40.P [0x2F7C,0x2F88) is an exact 12-byte alias of the screened VBlank polling helper (SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`), matching COM_33/34 and SRUN_A.P [0x42C4,0x42D0). Four callers, the BTST/BEQ loop on $A12003, RTS +0x2F86 and inventory were verified. GPT-6 Luna medium attempt `20261129-com40-2f7c-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x325C, caller +0x3BC6.

COM_40.P [0x325C,0x3296) is an exact 58-byte alias of the screened seed-mix helper (SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`), matching COM_33/34/35 and SRUN_A.P [0x45A4,0x45DE). Caller +0x3BC6 is BSR.W; 18 instructions mix state and $FFC3F4 and return at +0x3294. GPT-6 Luna medium attempt `20261129-com40-325c-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x3784, caller +0x008C.

COM_40.P [0x3784,0x3826) is an exact 162-byte alias of the screened state dispatcher (SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`), matching COM_34/35.P. Caller +0x008C is JSR(PC); internal calls, DBRA loop, in-range branches and RTS exits +0x3796/+0x3824 were checked. GPT-6 Luna medium attempt `20261129-com40-3784-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next queue candidate: COM_40.P +0x3826, caller +0x3818.

COM_40.P [0x3826,0x386C) is an exact 70-byte alias of the screened table-walk helper (SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`), matching COM_33/34 and SRUN_A.P [0x4B6E,0x4BB4). Caller +0x3818 is BSR.W; the branch, nested call, DBRA loops and RTS +0x386A were verified. GPT-6 Luna medium attempt `20261129-com40-3826-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the queue candidate and review its dated log.

COM_40.P [0x386C,0x3874) is an exact eight-byte alias of the screened indexed-copy helper (SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`), covered by the prior 43-copy/45-template scan. Caller +0x3846 is BSR.W; the two MOVE.B instructions and RTS +0x3872 were verified. GPT-6 Luna medium attempt `20261129-com40-386c-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_40.P [0x3874,0x39DA) is an exact 358-byte alias of the screened shared state dispatcher (SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`), matching COM_34/35 and SRUN_A/M/X aliases. Caller +0x3804, all 107 instructions, no internal calls, RTS exits +0x38B6/+0x3904/+0x39D8, and COM_40 inventory were verified. GPT-6 Luna medium attempt `20261129-com40-3874-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_40.P [0x3B40,0x3B7E) is an exact 62-byte alias of the screened memory initializer (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`), matching COM_10/20/30/31/33/34/35 and SRUN_A.P [0x30A6,0x30E4). All three BSR.W callers, the BNE/DBRA loops, RTS +0x3B7C and COM_40 inventory were verified. GPT-6 Luna medium attempt `20261129-com40-3b40-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_40.P [0x3B7E,0x3BE8) is an exact 106-byte alias of the screened COM handler (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`), matching COM_10/20/30/31/33/34/35. SRUN_A.P +0x30E4 is similar but not byte-identical. Caller +0x88, branches/loops, indirect JSR, internal BSR.W +0x3BC6 and RTS +0x3BE6 were verified along with COM_40 inventory. GPT-6 Luna medium attempt `20261129-com40-3b7e-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_40.P [0x9004,0x9036) is an exact 50-byte alias of the screened overlay state helper (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`), matching COM_30/31/33/34/35 and SRUN_A.P [0x4D90,0x4DC2). Absolute JSR callers +0x92/+0xC6 map through $FF0000 to file +0x9004; BSR.W caller +0x2D74, eight instructions and RTS +0x9034 were verified with inventory. GPT-6 Luna medium attempt `20261129-com40-9004-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_40.P [0x9054,0x906A) is an exact 22-byte alias of the screened load trampoline (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`), matching COM_30/31/33/34/35 and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x116 is absolute JSR $FF9054 mapped through overlay base $FF0000; the four instructions target +0x906A, $FFE010, $A00008 and $FFE000. Inventory was verified. GPT-6 Luna medium attempt `20261129-com40-9054-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_40.P [0x906A,0x90A8) is an exact 62-byte alias of the screened Z80 loader (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`), matching COM_10/20/30/31/32/33/34/35. Caller +0x9054, internal JSR +0x9072, polling loop, copy loops, RTS +0x90A6 and inventory were verified. GPT-6 Luna medium attempt `20261129-com40-906a-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_40.P [0x90A8,0x90D6) is an exact 46-byte alias of the screened Z80 reset helper (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`), matching COM_10/20/30/31/32/33/34/35 and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072, writes to $A11200, fourteen-NOP delay, RTS +0x90D4 and inventory were verified. GPT-6 Luna medium attempt `20261129-com40-90a8-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_41.P [0x0102,0x0122) is an exact 32-byte alias of the screened startup handler (SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`), matching COM_10/11/12/13/14/20/21/22/30/31/32/33/34/35/40. Caller +0x0030, internal calls, SR restoration, $FFC3D2 write, RTS +0x0120 and COM_41 inventory were verified. GPT-6 Luna medium attempt `20261129-com41-0102-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_41.P [0x0122,0x01EE) is an exact 204-byte alias of COM_10/30/40.P (SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`); COM_22/34 use a distinct operand variant with hash `41f10cbfdd3fb55d9f031793e598dee00d9e7e9f6df83756c33f005d83552897`. Caller +0x0040, 31 instructions, RTS +0x01EC and inventory were verified. GPT-6 Luna medium attempt `20261129-com41-0122-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_41.P [0x0224,0x0242) is an exact 30-byte alias of the screened polling helper (SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`), matching COM_30/31/33/34/40 and SRUN_A.P +0x053A. Caller +0x004C and seven BSR.W callers, poll loop, RTS +0x0240 and inventory were verified. GPT-6 Luna medium attempt `20261129-com41-0224-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_41.P [0x157C,0x15AA) is an exact 46-byte alias of the screened state-copy helper (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`), matching COM_30/31/33/34/40 and SRUN_A.P [0x1910,0x193E). Caller +0x0178, ten-longword copy, pointer/state writes, DBRA, RTS +0x15A8 and inventory were verified. GPT-6 Luna medium attempt `20261129-com41-157c-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_41.P [0x15AA,0x15DE) is an exact 52-byte alias of the screened state dispatcher (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`), matching COM_30/31/33/34/40 and SRUN_A.P [0x193E,0x1972). Caller +0x0084, both branch paths, indirect table boundary +0x15DE, RTS exits and inventory were verified. GPT-6 Luna medium attempt `20261129-com41-15aa-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_41.P [0x2D12,0x2D1A) is an exact eight-byte alias of the screened constant helper (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`), matching COM_10/11/12/13/14/20/21/22/30/31/34/40 and SRUN_A.P [0x405A,0x4062). Caller +0x000E, MOVE.L #$BD00,D0, RTS +0x2D18 and inventory were verified. GPT-6 Luna medium attempt `20261129-com41-2d12-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_41.P [0x2E54,0x2E76) is an exact 34-byte alias of the screened COM setup helper (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`), matching COM_10/30/33/34/40. Caller +0x0112, five hardware writes and RTS +0x2E74 were verified; SRUN_A/M/X have immediate-value variants only. GPT-6 Luna medium attempt `20261129-com41-2e54-luna6m-01` closed DEDUP_SKIPPED; zero parks; game-authored match count remains 17. Ownership unresolved; preserve without decompilation. Next action after sync: select the next queue candidate and check its dated log.

COM_41.P [0x2F7C,0x2F88) is an exact 12-byte alias of the screened V-blank polling helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa), matching COM_10/30/33/34/40 and SRUN_A.P [0x42C4,0x42D0). Four direct callers, the bit-0 poll loop, RTS at +0x2F86, and the 48,384-byte COM_41 inventory were verified. GPT-6 Luna medium attempt 20261129-com41-2f7c-luna6m-01 closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17 of 948 catalog entries. Ownership remains unresolved; preserve without decompilation. Next after sync: select the next queue candidate and check its dated log.
