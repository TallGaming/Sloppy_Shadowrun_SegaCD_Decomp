# Handoff

## Current checkpoint

As of 2026-11-30, there are **146 total authored matches**: the historical 734-byte pilot plus 145 post-pilot assembly units. Total authored coverage is 13,992 bytes.

The static whole-disc gate passed for 146 assembled ranges including the pilot (145 manifest assembly units), preserving 190,415,192 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0b6cadd90e96b2. Receipt SHA-256: c96970ae130e65eb4dc2220d7da0a2dfe6cf8938b5b56a43b813506d0ba6792da. Runtime execution of the new functions remains unobserved.

The pre-Ghidra 5,861-entry candidate queue had 895 journal closures (691 DEDUP_SKIPPED, 114 MATCH, 63 BLOCKED, 27 PARTIAL). The refreshed candidate inventory has 21,480 entries and the authoritative queue has 1,601 closed identities (1,369 DEDUP_SKIPPED, 139 MATCH, 66 BLOCKED, 27 PARTIAL), with 0 active claims. These are candidates, not a complete-function denominator.

Recent Tier 1 additions include SRUN_A.P +0x7DB4 (14 bytes), +0x7AC8 (16 bytes), +0x564A (20 bytes), +0x5CAE (26 bytes), +0x7A14 (26 bytes), +0x132A (28 bytes), +0x7D98 (28 bytes), +0x0E68 (36 bytes), +0x0E8C (36 bytes), +0x6D52 (36 bytes), +0x799A (36 bytes), +0xAD04 (38 bytes), +0x79BE (42 bytes), +0x6826 (44 bytes), +0x0E3A (46 bytes), +0xAE92 (46 bytes), +0x701E (52 bytes), +0x7E1E (52 bytes), +0x73CA (54 bytes), +0x7E62 (58 bytes), +0x6440 (62 bytes), and +0x7826 (62 bytes), +0x70B8 (66 bytes), +0x7D22 (66 bytes), +0x0EB0 (68 bytes).

SRUN_A.P +0x7826 `[0x7826,0x7864)` is now a matched 62-byte Tier 1 local handler-state setup. Seven overlay-local branches supply A2/D2/D3/D4. It registers callback entry +0x7864 through preserved allocator +0x314E, fills record fields +$34/+$3C/+$1E/+$20, sets $FFC415/$FFC414 and calls preserved setup +0x2D04. Ownership is inferred from the local callback/record path; field meanings and runtime remain unknown. See [MATCHING.md](MATCHING.md).

SRUN_A.P +0x70B8 [0x70B8,0x70FA) is a matched 66-byte Tier 1 selection-panel state setup. Registered callback +0x6AF2 selects $8D1A and calls it at +0x6AFE. It clears $21AB10/$21AB12, calls matched +0x719C, loops across three $100-spaced D5 positions using $21AB0C and adjacent +0x728E, then calls matched +0x70FA. Ownership is inferred from the local callback/render path; state meanings and runtime remain unknown. See MATCHING.md.

SRUN_A.P +0x7D22 is a matched 66-byte Tier 1 selection-row VDP pattern writer. The matched +0x7CA4 row renderer calls it at +0x7D0A after setting FFCF88 to 0x17 or 0x11, pointing A2 into the local resource at 0x237400, and setting D5 to 0xC510. The routine performs two DBRA word-transfer passes from (A2)+ to VDP port 0x00C00000, calling preserved +0x4016 before each and advancing D5 by 0x80 after each. Exact bytes and complete signature occur once across 46 verified executables. Ownership is inferred from the matched local selection-row/resource path; resource and VDP semantics and runtime remain unknown. See docs/MATCHING.md.

SRUN_A.P +0x0EB0 is a matched 68-byte Tier 1 record-byte callback setup. Matched +0x0E3A calls it at +0x0E58 for each non-FF byte, passing the byte in D0 and the slot index in D1. It registers callback +0x0EF4 through preserved allocator +0x314E, writes record type 0x0400 and D1/D0 at offsets +0x48/+0x4A, copies the slot's two-word entry from local table +0x17DE into offsets +0x0A/+0x0E and +0x1E/+0x20, then calls matched +0x0E8C. Exact bytes and aligned signature each occur once across 46 verified executables. Ownership is inferred from the matched local caller/table/transfer path; record and table meanings and runtime remain unknown. See docs/MATCHING.md.

Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.

SRUN_A.P +0x132A is now a matched 28-byte Tier 1 high-byte lookup. It compares D1's high byte with eight bytes at $FFCF9A, returns a zero-based index on a match, and returns zero on no match; the caller uses D0 at $FFC8A0. The game-specific classification is an inference from the local caller/data path. See [MATCHING.md](MATCHING.md).

User goal remains active: match as many eligible game-authored functions as possible overnight. The current Codex lead continues under the user-authorized model exception and the 10-minute base cap in definitions revision 6.

SRUN_A.P +0x7D98 is now a matched 28-byte Tier 1 carry-return comparison. All eight direct callers test carry with BCC; SRUN_M.PRG +0x0436 initializes $FFBD28 and adjacent SRUN_A routines +0x7DB4/+0x7DC2 adjust and read it. The local cross-overlay state flow supports game-specific ownership as an inference. The value meaning and runtime behavior remain unknown; see [MATCHING.md](MATCHING.md).

SRUN_A.P +0x0E68 is now a matched 36-byte Tier 1 indexed eight-byte record copy. It reads $FFBD34, selects an eight-byte row from $FFBF5E, and copies two longwords to $FFCF9A. Three direct callers include matched +0x13C8; the local buffer path supports game-specific ownership as an inference. Runtime behavior and field meaning remain unknown; see [MATCHING.md](MATCHING.md).

SRUN_A.P +0x0E8C is a matched 36-byte Tier 1 descriptor-transfer setup ending in a tail branch to preserved helper +0x3536. Its two callers include matched +0x13C8; the local descriptor flow supports game-specific ownership as an inference. Descriptor and helper meanings remain unknown; see [MATCHING.md](MATCHING.md).

SRUN_A.P +0x6D52 is a matched 36-byte Tier 1 helper-derived flag setter. Its caller lies in an executable block outside Ghidra’s exported body ranges, so the caller root and reachability remain open; see [MATCHING.md](MATCHING.md).

SRUN_A.P +0x799A is now a matched 36-byte Tier 1 selection-record value loader. Its direct caller supplies an indexed record base and stride; the normal path loads row word +$12 into $21AB00 for the matched +0x7A2E stager. The selector-2 path tail-branches to preserved +0x79BE and returns a carry result consumed by the caller. Related matched +0x7CA4 and +0x719C routines support inferred game-specific ownership. The selector and record meanings remain unnamed; see [MATCHING.md](MATCHING.md).

SRUN_A.P +0xAD04 is now a matched 38-byte Tier 1 callback-continuation dispatcher. It saves the popped BSR continuation at A0+$38, calls preserved +0xAD2A with D0=1, waits through +0x3250, then either returns on A0+$2C or restores the continuation at A0+$02 and jumps through it. The local +0xABF0 caller path and matched +0xADBE text-stream handler support inferred game-specific ownership. Caller-block root and object-field meanings remain unknown; see [MATCHING.md](MATCHING.md).

SRUN_A.P +0x79BE is now a matched 42-byte Tier 1 state-byte comparison gate. The selector-2 path from matched +0x799A reaches it; it preserves D0-D1/A4, calls preserved +0xB8EC, compares $FFC039 with $21AB04, and returns carry set on mismatch or clear on equality. The caller tests carry and skips the row on mismatch. Helper/field meanings remain unknown; see [MATCHING.md](MATCHING.md).

SRUN_A.P +0x6826 is now a matched 44-byte Tier 1 state-table byte-index lookup. It scans bytes at $FFCDE2 for the selector at $FFC038 and writes the matching index at A0+$40, or clears A0+$42 on the $FF sentinel. Its direct caller is in callback block +0x67A2, which is passed to helper +0x314E from the pointer-table-rooted +0x66EC path. Table and record meanings remain unknown; see [MATCHING.md](MATCHING.md).

SRUN_A.P +0x0E3A is now a matched 46-byte Tier 1 sentinel-gated record-byte dispatcher. It loads the 8-byte buffer through matched +0x0E68, scans all eight positions at $FFCF9A, and calls +0x0EB0 for each byte other than $FF while preserving loop state. Its incoming tail branch is from +0x2DCA, a function reached through pointer table +0x1AC6; local callback state supports inferred game-specific ownership. Marker meanings remain unknown; see [MATCHING.md](MATCHING.md).

SRUN_A.P +0xAE92 is now a matched 46-byte Tier 1 page copy/fill helper. Its sole caller is matched +0xADBE on the $26 page-control path. It copies 160 bytes from $237780 to $237740, then writes 32 longwords of $80008000 at $237840. This supports inferred game-specific ownership; Word RAM layout, pattern meaning and runtime remain unknown; see MATCHING.md.

SRUN_A.P +0x7E1E is now a matched 52-byte Tier 1 decimal digit-pair VDP writer. The two calls are from +0x7DE2, which divides by ten and indexes a local four-byte table at +0x7E9C; it writes the selected two-word record to the VDP data port. This local path supports inferred game-specific ownership. Exact bytes and aligned signature each occur once across 46 verified executables; runtime and glyph/VRAM meanings remain unknown. See MATCHING.md.

SRUN_A.P +0x73CA is now a matched 54-byte Tier 1 two-row VDP pattern-run writer. Its two callers at +0x7366/+0x7370 are in a local render loop that reads per-record bytes and advances A1/D5 by fixed strides. The routine emits repeated tile words $20D5/$20DB through the VDP data port and advances the destination by row stride $80. The local path supports inferred game-specific ownership; caller-root and tile meanings remain unknown. Exact bytes and the complete aligned signature each occur once across 46 verified executables. See MATCHING.md.

SRUN_A.P +0x7E62 is now a matched 58-byte Tier 1 byte-indexed VDP tile-pair writer. Its four incoming references are at +0x69D2, +0x71D2, +0x7CA0 and +0x7E58; the +0x719C panel renderer and nearby table/render paths support inferred game-specific ownership. It maps D0 to $21E1 + 2*(D0&$FF), writes two consecutive words through $C00000, and advances D5 by $80 between writes. The +0x69D2 root and tile meanings remain unknown. Exact bytes and the complete aligned signature each occur once across 46 verified executables. See MATCHING.md.

## Discovery checkpoint

Discovery v6 covers runtime pointer tables in all 44 game executables: 222 pointer tables, 6,065 validated pointer targets, 71 new table-target candidates, 9 code-gap candidates, and 21,483 queue entries. New gaps require 3+ clean instructions ending RTS/RTE/JMP, explicit incoming call/table-root evidence, and zero overlap with a Ghidra body range; see DISCOVERY.md.

Ghidra 12.2 and Temurin JDK 25.0.5.1 are installed outside Git in Ubuntu WSL. The ignored config/local.paths.json points to the WSL analyzeHeadless wrapper, and all scratch projects and reports are under ignored build/scratch/ghidra/. The headless candidate pass covered all 44 game executables, exporting 21,479 functions and 59,684 incoming XREFs; it added 20,487 Ghidra-derived queue candidates. The two suspected vendor modules were excluded from candidate generation. Exact-byte and complete instruction-signature uniqueness still compares all 46 files. The comparison-only vendor pass found 12 MSCDM and 5 MSCDS functions, 0 full-span matches, and 32 complete signature matches, all recurring 14-byte COM shapes. This supports shared-template classification only, not supplier attribution. Discovery v6 retains 9 independently rooted code-gap candidates; the current candidate inventory contains 21,483 entries across 44 game executables, and local boundary and ownership review remains required.

The 2026-11-30 schema-2 census run (`20261130-110315-7cc3f6d2`) exported exact body ranges for all 21,479 entries. Capstone strict M68000 decoding accepted 21,479/21,479 entries and complete bodies, covering 338,277 decoded instructions, with no missing ranges or body/count disagreements. Exact-byte grouping produced 3,320 groups, of which 1,546 recur (18,159 instances beyond each group's first). The current manifest contains 142 assembly units and 143 total authored matches including the pilot; this is separate from the audited Ghidra-body inventory, not a complete authored-function denominator. Entry-root/residual-code and ownership reconciliation remain open. See [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md) and [function_census.json](../reference/function_census.json).

## Screened COM_10–COM_41 shared overlay skeleton


These 19 exact body hashes summarize the screened shared offsets. They identify byte reuse only; they do not prove Sega, Compile, or third-party ownership. Preserve the canonical bytes and do not decompile these routines.

| Offset | Bytes | SHA-256 |
|---:|---:|---|
| `0x0102` | 32 | `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90` |
| `0x0122` | 204 | `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903` |
| `0x0224` | 30 | `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12` |
| `0x157C` | 46 | `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31` |
| `0x15AA` | 52 | `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c` |
| `0x2D12` | 8 | `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e` |
| `0x2E54` | 34 | `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909` |
| `0x2F7C` | 12 | `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa` |
| `0x325C` | 58 | `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b` |
| `0x3784` | 162 | `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136` |
| `0x3826` | 70 | `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc` |
| `0x386C` | 8 | `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b` |
| `0x3874` | 358 | `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370` |
| `0x3B40` | 62 | `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121` |
| `0x3B7E` | 106 | `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a` |
| `0x9004` | 50 | `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88` |
| `0x9054` | 22 | `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682` |
| `0x906A` | 62 | `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011` |
| `0x90A8` | 46 | `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170` |

## Next three tasks

1. Post-match reconciliation found 91 exact anchors, 0 reopenings, and 0 planned exact dedupes.
2. Next ranked target: SRUN_A.P +0x5172, Tier 1, 68 bytes, one incoming XREF; verify boundary, attempt history and game-specific provenance before claim.
3. Continue eligible Tier 1/Tier 2 work while reconciling function roots and residual code/data coverage; preserve vendor modules and shared templates.

## Fixed paths and session references

- Canonical checkout: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Authoritative queue: `C:\Users\Yellow\Documents\Codex\ShadowrunAgentWorkspace`
- Immutable dump and append-only backups: parent workspace, `Shadowrun (1996)(Compile)(NTSC)(JP)[!]` and `_backups/`.
- Procedures and ledger index: [agent.md](../agent.md), [WORKFLOW.md](WORKFLOW.md), [definitions.md](definitions.md).

## Pipeline tooling checkpoint

The allowlisted sync manages 170 files; the final `--check` verified 170/170 and preserved queue journals/state and Git metadata.
