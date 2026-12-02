# Stuck and unresolved

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

| Item | State | Evidence needed | Next safe action |
|---|---|---|---|
| `COM_66.P [0xA506,0xA524)` provenance | Unique 30-byte wrapper, table entry 5 at +0xA4CC; passes local RTS-only callback +0xA524 to +0x3BE8 and invokes +0x43AC/+0x4EAC/+0x4E6A/+0x3EFA. No distinguishing game-specific state protocol or supplier/source boundary was established. BLOCKED in `20261201-com-66-a506-codex-01`, zero parks; no source authored. | Attributable source/library boundaries or a reviewed game-specific input/output protocol for this initialization | Preserve wrapper, empty callback and helpers; recheck only after provenance changes. |
| `COM_51.P [0xA4F2,0xA526)` provenance | Unique 52-byte default record setup, table entry 4 at +0xA4C8. Registers common callback address +0x8AD2, initializes record words and points at +0x9EFC; a 16-byte prefix at that address repeats across 32 corpus files. No distinguishing game-specific producer or supplier boundary was established. BLOCKED in `20261201-com-51-a4f2-codex-01`, zero parks; no source authored. | Attributable source/library boundaries or reviewed game-specific producer/state evidence for this default setup | Preserve wrapper, callback and payload; recheck only when provenance changes. |
| `COM_50.P [0xA8BE,0xA930)` provenance | Unique 114-byte indexed buffer renderer with 21-by-15 iterations; sole incoming transfer is BRA +0xA7DA from blocked +0xA7CE, and it calls blocked +0xA930. No game-specific producer or supplier boundary was established. BLOCKED in `20261201-com-50-a8be-codex-01`, zero parks; no source authored. | Attributable source boundaries or reviewed rooted producers for its map/pattern buffers and geometry | Preserve it; recheck $21C010/$228000 data flow only after new provenance evidence. |
| `COM_50.P [0x3A7C,0x3AC2)` provenance | Unique 70-byte two-stage word stream to $C00000; uses counts $21ABBE/$21ABC0 and preserved +0x0F36. Raw BSR encodings occur at +0x3A48/+0x3A68 outside exported caller bodies; no independent caller root or maintained coverage was established. BLOCKED in `20261201-com-50-3a7c-codex-01`, zero parks; no source authored. | Rooted caller/resource evidence or supplier/source boundaries distinguishing game logic from generic display support | Preserve it; recheck its count producers and the two candidate call sites only after provenance changes. |
| `COM_50.P [0xA930,0xA968)` provenance | Unique 56-byte four-word indexed expander, called only at +0xA90A in preserved renderer +0xA8BE. Masks the low index to 11 bits, reads four words from A4 and ORs $8000 before placing them in two rows at A3. BLOCKED in `20261201-com-50-a930-codex-01`, zero parks; no source authored. | Attributable source/supplier boundaries or rooted resource/interface evidence distinguishing game-authored behavior from generic rendering support | Preserve it and its caller; recheck the +0xA7CE -> +0xA8BE -> +0xA930 path only after provenance changes. |
| `COM_50.P [0xA7CE,0xA7E0)` provenance | Complete 18-byte conditional rendering wrapper, seven call XREFs and unique bytes/signature. Calls preserved +0xA7E0, tests word $21AD8C and tail-branches to preserved +0xA8BE only on zero. No maintained caller or attributable game-specific producer was established. BLOCKED in `20261201-com-50-a7ce-codex-01`, zero parks; no source authored. | Supplier/source boundaries or a rooted resource/state producer distinguishing game-authored logic from generic rendering support | Preserve wrapper/helpers; recheck $21AD8C producer references near +0x3A14/+0x3AD8 and caller/table context only after material new provenance evidence. |
| `SRUN_X.P [0x03F6,0x0422)` provenance | Generic sixteen-word hardware-port writer; BSR +0x03DC in the four-group buffer pass +0x03C2, itself called at +0x0350. Both byte/signature shapes are unique; no maintained caller coverage or game-specific producer attribution was established. BLOCKED in `20261201-srun-x-03f6-codex-01`, zero parks; no source authored. | Attributable source boundaries or reviewed producer/consumer evidence distinguishing game-authored behavior from generic/vendor display-runtime code | Preserve the helper/caller; recheck buffers $FFC8A8/$FFC8B0 and the caller chain only after new provenance evidence. |
| `SRUN_A.P +0x5966` disjoint body | Confirmed table root +0x4F86 via +0x1F8C; three body ranges total 466 bytes inside a 478-byte envelope. The two six-byte gaps are outside the exported body. Attempt `20261201-srun-a-5966-codex-01` is BLOCKED, zero parks; no source authored. | One-function disjoint source/manifest/insertion support preserving gaps, or evidence assigning both gaps to that maintained unit | Preserve gaps; recheck [0x5966,0x5AA6), [0x5AAC,0x5B0A), [0x5B10,0x5B44), counting rules and static gate only after support/evidence changes. |
| `SRUN_A.P [0x68DC,0x694C)` boundary | Tier 1 112-byte decoded block; sole entry is BEQ.B +0x68CA within +0x66EC and uses the A1 pointer prepared at +0x68B2. No independent static call/pointer found in the reviewed corpus. BLOCKED at zero parks in `20261201-srun-a-68dc-codex-01`; no source authored. | Independent call, pointer or observed entry with supported ABI, or corrected enclosing CFG/body segmentation | Preserve bytes; recheck catalog XREFs and strict parent CFG only after that evidence changes. Static absence does not establish runtime absence. |
| `MSCDM.BIN` provenance | A complete 168-byte routine and corresponding gated call sites match Robo Aleste; a 27-byte numeric run matches Final Fight CD, but supplier and whole-module origin remain unknown | Attributable original source or independently established driver provenance and boundaries | Preserve entire module; cross-title reuse does not prove supplier |
| `MSCDS.BIN` provenance | Exact cross-title runs include a 120-byte decoded sample and a 444-byte suffix match in Robo Aleste; supplier unknown | Attributable source or independently established driver provenance and boundaries | Preserve entire module; do not infer supplier from reuse alone |
| `COM_10.P [0x122,0x1EE)` ownership | 204-byte initialization routine, RTS at +0x1EC; caller +0x40. Exact body repeats at +0x122 in 26 COM overlays; aligned 31-instruction mnemonic/size sequence occurs in 31. All 46 executable inputs match inventory hashes. Attempt `20261128-com10-0122-luna6m-01`, zero parks. | Independent authorship/supplier evidence or caller/runtime context that distinguishes game-specific behavior | Preserve bytes as suspected shared COM overlay support; supplier is unconfirmed. No decompilation. Revisit only when attribution evidence becomes available. |
| `COM_10.P [0x102,0x122)` ownership | 32-byte handler called from +0x30; exact bytes recur in 30 COM overlays and the full seven-instruction template appears 40 times. Absent from SRUN_A/M/S/X. Hash `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`. BIOS attempt `20261128-com10-0102-luna6m-01` was PARTIAL; one park. Exact body and six-byte tail absent from qualified 131072-byte Japanese BIOS (SHA-256 `923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f`). Longest overlap is five bytes at target +0x1A / BIOS 0x44AC; only four bytes form the common `andi.w #$f8ff,sr`, followed by different instructions. | Independent source/library attribution or wider caller/runtime evidence distinguishing game logic from shared COM support | Preserve without decompilation. Resume at park 1 after new provenance evidence; do not repeat the exact BIOS scan based on the same bytes. |
| `SRUN_A.P [0x53A,0x558)` ownership | 30-byte status busy-wait loop, SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`; its complete bytes and six-instruction signature occur at COM overlay +0x224 (31 overlays), SRUN_M.PRG +0x5F6, and SRUN_X.P +0x302. BLOCKED on provenance in attempt `20261128-srun-a-053a-luna6m-01`; zero parks. The `COM_10.P [0x224,0x242)` queue identity was `DEDUP_SKIPPED` in `20261128-com10-0224-dedup-01`; it is closed until new evidence. | Evidence distinguishing game-authored code from a shared runtime/library routine | Preserve the bytes; retry only after independent supplier evidence, wider interface evidence, or execution context becomes available. |
| `SRUN_A.P [0x1910,0x193E)` ownership | 46-byte startup-copy routine, SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`; exact sequence repeats at 33 locations across COM overlays, SRUN_M.PRG +0x1C7E and SRUN_X.P +0x1660. BLOCKED in attempt `20261128-srun-a-1910-luna6m-01`; zero parks. | Independent evidence distinguishing game-authored startup logic from shared overlay code | Preserve it; retry when attributable source or distinctive wider interface/runtime evidence is available. |
| `SRUN_A.P [0x30A6,0x30E4)` ownership | 62-byte initialization routine, SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`; exact bytes occur 34 times, with its instruction-size signature at 35 locations across COM overlays and SRUN modules. BLOCKED in attempt `20261128-srun-a-30a6-luna6m-01`; zero parks. | Independent evidence distinguishing game-specific initialization from shared overlay code | Preserve it; retry when attributable source, a distinctive wider interface, or discriminating execution context is available. |
| `SRUN_A.P [0x30E4,0x314E)` ownership | 106-byte record-walk routine, SHA-256 `4531993a529c944e7d2351fa9d1734468d58c9e7694891221ac8a4ed0a37d970`; exact body remains unique. Corrected aligned 27-instruction signature occurs at 34 locations: 30 COM overlays +0x3B7E, COM_50.P +0x3BCE, SRUN_A.P +0x30E4, SRUN_M.PRG +0x51C8 and SRUN_X.P +0x232C. Original attempt `20261127-srun-a-30e4-terra56m-01` remains BLOCKED at zero parks; its earlier 29-instruction/32-overlay count is superseded by the 2026-11-28 correction. | Attribute the shared template or distinguish game-specific callback use from common COM support | Preserve the bytes; retry only after attributable source or materially new callback/runtime evidence.
| `SRUN_A.P [0x4016,0x403E)` ownership | 40-byte VDP-write helper, SHA-256 `ecd7d1fb9b05a9398f2b0326cd290adb472ca7539367bd872d5186b477604a2a`; exact body and instruction-size signature recur at 43 locations across COM overlays, SRUN_M.PRG and SRUN_X.P. BLOCKED in attempt `20261128-srun-a-4016-luna6m-01`; zero parks. | Evidence distinguishing game logic from shared VDP support | Preserve it; retry when authoritative source or discriminating wider interface/context evidence arrives. |
| `SRUN_A.P [0x405A,0x4062)` ownership | Eight-byte constant-return helper, SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`; exact body occurs at 35 offsets, including COM overlays. BLOCKED in attempt `20261128-srun-a-405a-luna6m-01`; zero parks. | Independent attribution for the helper or evidence distinguishing its role | Preserve it; retry when authoritative source or distinct interface evidence is available. |
| `SRUN_A.P [0x4062,0x4140)` ownership | 222-byte callback routine, SHA-256 `a4de4487aaede77fdd53bb5978a95213fd91dde886e6add08bac6c1b0bb807e0`. Correctly aligned scan found the complete instruction signature at 43 offsets: 40 COM overlays, SRUN_A.P, SRUN_M.PRG and SRUN_X.P. Reconfirmed BLOCKED under corrected attempt `20261128-srun-a-4062-luna6m-02`; zero parks. | Independent attribution or discriminating caller/runtime evidence | Preserve it; retry only when new provenance evidence is available. |
| `SRUN_A.P [0x419C,0x41BE)` ownership | 34-byte gate-configuration routine, SHA-256 `114c5368fa871686e9b6fed3791f4db90fe34178ccd33023a9200101e315fb3e`. Correctly aligned even-offset scan validated its complete five-instruction template at 43 locations (40 COM overlays plus SRUN_A.P, SRUN_M.PRG and SRUN_X.P); exact bytes occur only at the target. BLOCKED in corrected attempt `20261128-srun-a-419c-luna6m-02`; zero parks. Attempt -01 used an unaligned whole-file scan and its signature evidence is superseded by -02. | Independent evidence distinguishing game-specific setup from shared overlay code | Preserve the range; retry only with authoritative source, distinctive wider interface evidence, or discriminating execution context. |
| `SRUN_A.P [0x42C4,0x42D0)` ownership | 12-byte CD-register busy-wait routine, SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`; exact sequence occurs at 43 offsets in the executable candidates. BLOCKED in attempt `20261128-srun-a-42c4-luna6m-01`; zero parks. | Independent attribution distinguishing game code from shared CD-register support | Preserve it; retry when attributable source or unique wider interface/runtime evidence appears. |
| `SRUN_A.P [0x4312,0x4320)` ownership | 14-byte interrupt-mask wrapper, SHA-256 `e2bed1921ad88f005810722239bff0fc41004ce8469d37d8451a865467c8f10e`; exact sequence recurs 129 times across COM overlays and SRUN modules. BLOCKED in attempt `20261128-srun-a-4312-luna6m-01`; zero parks. | Independent attribution for the shared interrupt wrapper | Preserve it; retry when source attribution or discriminating wider execution/interface evidence appears. |
| `SRUN_A.P [0x4320,0x4436)` ownership | 278-byte VDP data-transfer routine, SHA-256 `993d7b2985d45aa5ac19e6d36fab4881098e04daf85a8817714959a374d4728a`; exact copies occur in 34 modules and the 85-instruction-size signature recurs at 43 locations. BLOCKED in attempt `20261128-srun-a-4320-luna6m-01`; zero parks. | Independent attribution of the shared VDP transfer routine | Preserve it; retry when authoritative source or discriminating broader interface/runtime evidence appears. |
| `SRUN_A.P [0x45A4,0x45DE)` ownership | 58-byte seed-mix/hash helper, SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`; exact body occurs at 35 locations, including COM overlays, SRUN_M.PRG +0x5BB2 and SRUN_X.P +0x2D16. BLOCKED in attempt `20261128-srun-a-45a4-luna6m-01`; zero parks. | Independent identification of the helper and its supplier | Preserve it; retry when attributable source or distinctive wider interface/runtime evidence is available. |
| `SRUN_A.P [0x4B6E,0x4BB4)` ownership | 70-byte table-walk routine, SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`; exact copies occur at 35 offsets, including SRUN_M.PRG +0x617C and SRUN_X.P +0x32E0. BLOCKED in attempt `20261128-srun-a-4b6e-luna6m-01`; zero parks. | Independent evidence identifying the shared routine's owner | Preserve it; retry when attributable source or distinctive broader interface/runtime context becomes available. |
| `SRUN_A.P [0x4BB4,0x4BBC)` ownership | Eight-byte indexed-byte-copy helper, SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`; exact body occurs at 43 locations and its instruction-size template at 45. BLOCKED in attempt `20261128-srun-a-4bb4-luna6m-01`; zero parks. | Independent evidence identifying the common helper's owner | Preserve it; retry when attributable source or unique wider interface/runtime context becomes available. |
| `SRUN_A.P [0x4BBC,0x4D22)` ownership | 358-byte shared routine, SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`; branch +0x4BC4 reaches +0x4C00 past the earlier RTS +0x4BFE, and the function ends at RTS +0x4D20. Exact body and aligned 107-instruction signature occur at 34 locations. Original attempt `20261128-srun-a-4bbc-luna6m-01` remains BLOCKED at zero parks; the old 68-byte extent was only a prefix. | Independent evidence identifying the supplier or distinguishing game-authored code from shared support | Preserve bytes; retry only after attributable source/library evidence or materially new caller/runtime evidence.
| `SRUN_A.P [0x4D6E,0x4D90)` ownership | 34-byte gate-register setup routine, SHA-256 `ead13a3d8e1e95e990eeb89ab3ea82eb0b6647d337f58d39611961eb0682df4a`; exact bytes occur at 35 locations and the correctly aligned six-instruction size template at 43 locations across COM overlays and SRUN modules. Direct callers are +0xDC/+0x216. BLOCKED in attempt `20261128-srun-a-4d6e-luna6m-01`; zero parks. Reuse suggests common support/library code, but Sega/Compile/third-party supplier and authorship are unconfirmed. | Attributable source/library provenance or distinctive wider interface/runtime evidence | Preserve the bytes as suspected shared support; do not decompile until ownership is resolved. |
| `SRUN_A.P [0x4D90,0x4DC2)` ownership | 50-byte gate-register setup routine, final SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`; actual range ends at RTS +0x4DC0. Exact body occurs at 35 locations and the aligned eight-instruction size template at 43 locations across COM overlays and SRUN modules. Direct callers are +0x11A, +0x15A, +0x1FE, +0x28A and +0x40BC. BLOCKED in attempt `20261128-srun-a-4d90-luna6m-01`; zero parks. Reuse suggests common support/library code, but supplier/authorship are unconfirmed. The provisional 80-byte claim window/hash was corrected to the 50-byte function hash. | Attributable source/library provenance or evidence distinguishing common support from game-authored setup | Preserve the bytes as suspected shared support; do not decompile until ownership is resolved. |
| `SRUN_A.P [0x4DE0,0x4DF6)` ownership | 22-byte BIOS trampoline, SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`; tail-jumps at +0x4DF0. Its exact body and aligned four-instruction size signature occur at 43 locations across COM overlays and SRUN_A/M/X. Called from +0x338 and the accepted pilot at +0x32C. BLOCKED in attempt `20261128-srun-a-4de0-luna6m-01`; zero parks. This is suspected shared runtime/vendor support; supplier is unconfirmed. | Authoritative library/source attribution or evidence distinguishing this game wrapper from common vendor support | Preserve the bytes as suspected support; do not decompile until ownership is resolved. |
| `SRUN_A.P [0x4DF6,0x4E34)` ownership | 62-byte Z80 driver-loader routine, SHA-256 `7bda934a0a5e339a63aa3c065ee4dbacf76b45138dd5d2c05f42864fb65fbdbf`; RTS at +0x4E32. Exact bytes occur only here, but the aligned 14-instruction size template appears at 43 locations in COM overlays and SRUN_A/M/X. Called by +0x4DE0, a shared BIOS trampoline. BLOCKED in attempt `20261128-srun-a-4df6-luna6m-01`; zero parks. Suspected common runtime/vendor support, supplier unconfirmed. | Authoritative source/library attribution or evidence distinguishing game-specific sound loading from common support | Preserve the bytes as suspected support; do not decompile until ownership is resolved. |
| `SRUN_A.P [0x4E34,0x4E62)` ownership | 46-byte Z80 reset helper, final SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`; RTS at +0x4E60. Exact body and aligned 17-instruction size template occur at 43 locations across COM overlays and SRUN_A/M/X. Called from +0x4DFE by the suspected shared sound-loader routine. BLOCKED in attempt `20261128-srun-a-4e34-luna6m-01`; zero parks. The provisional EOF tail was corrected to the 46-byte boundary. | Authoritative source/library attribution or evidence distinguishing common Z80 support from game-authored code | Preserve the bytes as suspected shared support; do not decompile until ownership is resolved. |
| `COM_10.P [0x15AA,0x15DE)` ownership | 52-byte state dispatcher, SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`; exact alias of `SRUN_A.P [0x193E,0x1972)`, called from COM_10.P +0x84. Exact body at 35 locations; aligned 14-instruction signature at 43 locations in the refreshed inventory. PARTIAL in attempt `20261128-com10-15aa-luna6m-01`; park 1. Prior attempt `20261127-srun-a-193e-terra56m-01` already found the COM alias; current attempt adds the caller context and aligned count. Not confirmed Sega; ownership/supplier unresolved. | Independent source/library provenance or caller/runtime evidence distinguishing the shared dispatcher from game-specific code | Preserve bytes; do not decompile; retry at park 1 only with new attribution evidence. |
| `COM_10.P [0x2E54,0x2E76)` ownership | 34-byte overlay setup routine, SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`; exact body occurs at +0x2E54 in 31 COM overlays; aligned five-instruction signature at 43 locations, including SRUN templates with differing immediate constants. PARTIAL in attempt `20261128-com10-2e54-luna6m-01`; park 1. Authorship/supplier unresolved, not confirmed Sega. | Attributable source/library provenance or caller/runtime evidence distinguishing shared COM setup from game-specific code | Preserve bytes; do not decompile; retry at park 1 only with new attribution evidence. |
| `COM_10.P [0x3784,0x3826)` ownership | 162-byte state-dispatch routine, SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`; exact body and full aligned 37-instruction signature at 34 locations, including SRUN_A/M/X copies. PARTIAL in attempt `20261128-com10-3784-luna6m-01`; park 1. Caller +0x8C and DBRA loop verified. Shared COM/SRUN support is indicated; supplier/authorship unresolved. | Attributable source or caller/runtime evidence distinguishing shared support from game-specific code | Preserve bytes; do not decompile; retry at park 1 only with new evidence. |
| `COM_10.P [0x3B7E,0x3BE8)` ownership | 106-byte callback/table routine, SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`; JSR caller +0x88. Exact body occurs in 30 COM overlays; aligned 27-instruction signature occurs at 34 locations, including SRUN_A/M/X. PARTIAL in attempt `20261128-com10-3b7e-luna6m-01`; park 1. Likely shared COM support, but supplier/authorship are unresolved and Sega attribution is unconfirmed. | Identify the supplier or obtain caller/runtime evidence that distinguishes game-specific use | Preserve bytes; do not decompile; retry at park 1 only with new attribution evidence.
| `COM_10.P [0x906A,0x90A8)` ownership | 62-byte polling/copy routine, SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`; caller +0x9054. Exact body occurs in 30 COM overlays; aligned 14-instruction signature at 43 locations, including SRUN_A/M/X support routines. PARTIAL in attempt `20261128-com10-906a-luna6m-01`; park 1. Likely shared sound/Z80 loader support, but supplier/authorship are unresolved and Sega attribution unconfirmed. | Independent source provenance or caller/runtime evidence distinguishing shared support from game-authored code | Preserve bytes; do not decompile; retry only when new attribution evidence appears.
| `COM_10.P [0x3874,0x39DA)` ownership | 358-byte routine, SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`; called from +0x3804, with three reachable RTS exits. Exact body and aligned 107-instruction signature occur at 34 locations across 31 COM overlays and SRUN_A/M/X. PARTIAL in attempt `20261128-com10-3874-luna6m-01`; park 1. Ownership/supplier unresolved; not confirmed Sega. | Attributable source/library provenance or caller/runtime evidence distinguishing shared support from game-specific code | Preserve bytes; do not decompile; retry at park 1 only when new attribution evidence arrives.
| Original toolchain | Unknown | Compiler/assembler signatures or build artifacts | Keep current matching vasm distinct from any provenance claim |
| Raw-disc provenance | Unresolved | Authoritative dump-chain evidence | Keep supplied files canonical; do not overclaim |
| Embedded runtime/vendor ranges | Helper has no 24-byte match in the tested BIOS or Robo Aleste, Shining Force, Final Fight, and After Burner III data tracks; supplier and larger boundary remain unresolved | Cross-title byte identity or authoritative source to distinguish Sega, Compile, or other supplier; broader bounded comparisons | Preserve shared helper and suspected vendor bytes; within-disc reuse alone is not supplier proof |
| BlastEm BIOS RET scheduling | Natural BlastEm run retains RET; reset MMIO caused false progress. Alternate Genesis Plus GX verified game boot and pilot execution | BlastEm cause remains unknown; GX proof does not explain its scheduling | Preserve the GX proof; never use the reset-time wrap artifact to force progress |

Alias disposition (2026-11-28): `COM_10.P [0x157C,0x15AA)` is byte-identical to `SRUN_A.P [0x1910,0x193E)` (46 bytes; SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`) and was closed `DEDUP_SKIPPED` with zero parks in attempt `20261128-com10-157c-dedup-01`. See the dated pre-park ledger.
Alias disposition (2026-11-28): `COM_10.P [0x2D12,0x2D1A)` is byte-identical to `SRUN_A.P [0x405A,0x4062)` (8 bytes; SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`) and was closed `DEDUP_SKIPPED` with zero parks in attempt `20261128-com10-2d12-luna6m-01`. The prior exact-body inventory already included this COM offset. See the dated pre-park ledger.
Alias disposition (2026-11-28): `COM_10.P [0x2F7C,0x2F88)` is byte-identical to `SRUN_A.P [0x42C4,0x42D0)` (12 bytes; SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`) and was closed `DEDUP_SKIPPED` with zero parks in attempt `20261128-com10-2f7c-luna6m-01`. See the dated pre-park ledger.
Alias disposition (2026-11-28): `COM_10.P [0x325C,0x3296)` is byte-identical to `SRUN_A.P [0x45A4,0x45DE)` (58 bytes; SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`) and was closed `DEDUP_SKIPPED` with zero parks in attempt `20261128-com10-325c-luna6m-01`. See the dated pre-park ledger.
Alias disposition (2026-11-28): `COM_10.P [0x3826,0x386C)` is byte-identical to `SRUN_A.P [0x4B6E,0x4BB4)` (70 bytes; SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`) and was closed `DEDUP_SKIPPED` with zero parks in attempt `20261128-com10-3826-dedup-01`. See the dated pre-park ledger.
Alias disposition (2026-11-28): `COM_10.P [0x386C,0x3874)` is byte-identical to `SRUN_A.P [0x4BB4,0x4BBC)` (8 bytes; SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`) and was closed `DEDUP_SKIPPED` with zero parks in attempt `20261128-com10-386c-dedup-01`. See the dated pre-park ledger.

Alias disposition (2026-11-28): `COM_10.P [0x3B40,0x3B7E)` is byte-identical to `SRUN_A.P [0x30A6,0x30E4)` (62 bytes; SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). Attempt `20261128-com10-3b40-luna6m-01` closed DEDUP_SKIPPED with zero parks; ownership remains unresolved as recorded for the SRUN_A routine. See the dated ledger.

Alias disposition (2026-11-28): `COM_10.P [0x9004,0x9036)` is byte-identical to `SRUN_A.P [0x4D90,0x4DC2)` (50 bytes; SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). Attempt `20261128-com10-9004-luna6m-01` closed DEDUP_SKIPPED with zero parks. Absolute `$FF9004` callers resolve to the overlay offset using base `$FF0000`; supplier remains unresolved. See the dated ledger.

Alias disposition (2026-11-28): `COM_10.P [0x9054,0x906A)` is byte-identical to `SRUN_A.P [0x4DE0,0x4DF6)` (22 bytes; SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). Attempt `20261128-com10-9054-luna6m-01` closed DEDUP_SKIPPED with zero parks; the earlier 43-location scan remains the evidence, and ownership is unresolved. See the dated ledger.

Alias disposition (2026-11-28): `COM_10.P [0x90A8,0x90D6)` is byte-identical to `SRUN_A.P [0x4E34,0x4E62)` (46 bytes; SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). Attempt `20261128-com10-90a8-luna6m-01` closed DEDUP_SKIPPED with zero parks; ownership remains unresolved as recorded for the SRUN_A helper. See the dated ledger.

Alias disposition (2026-11-28): `COM_11.P [0x0102,0x0122)` is byte-identical to `COM_10.P [0x0102,0x0122)` (32 bytes; SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`). Attempt `20261128-com11-0102-luna6m-01` closed DEDUP_SKIPPED with zero parks; ownership remains unresolved as recorded for COM_10. See the dated ledger.

Alias disposition (2026-11-28): `COM_11.P [0x0122,0x01EE)` is byte-identical to `COM_10.P [0x0122,0x01EE)` (204 bytes; SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`). Attempt `20261128-com11-0122-luna6m-01` closed DEDUP_SKIPPED with zero parks; ownership remains unresolved as recorded for COM_10. See the dated ledger.


Alias disposition (2026-11-28): `COM_11.P [0x0224,0x0242)` is byte-identical to `COM_10.P [0x0224,0x0242)` and `SRUN_A.P [0x053A,0x0558)` (30 bytes; SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`). Attempt `20261128-com11-0224-luna6m-01` closed DEDUP_SKIPPED with zero parks; ownership remains unresolved as recorded for the prior shared handler. See the dated ledger.


Alias disposition (2026-11-28): `COM_11.P [0x157C,0x15AA)` is byte-identical to `COM_10.P [0x157C,0x15AA)` and `SRUN_A.P [0x1910,0x193E)` (46 bytes; SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`). Attempt `20261128-com11-157c-luna6m-01` closed DEDUP_SKIPPED with zero parks; ownership remains unresolved as recorded for SRUN_A. See the dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x15AA,0x15DE)` is byte-identical to `COM_10.P [0x15AA,0x15DE)` and `SRUN_A.P [0x193E,0x1972)` (52 bytes; SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`). Attempt `20261128-com11-15aa-luna6m-01` closed DEDUP_SKIPPED with zero parks; ownership remains unresolved as recorded for the prior shared routine. See the dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x2E54,0x2E76)` is byte-identical to `COM_10.P [0x2E54,0x2E76)` (34 bytes; SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`). Attempt `20261128-com11-2e54-luna6m-01` closed DEDUP_SKIPPED with zero parks; see the prior COM_10 ownership record and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x2F7C,0x2F88)` is byte-identical to `COM_10.P [0x2F7C,0x2F88)` and `SRUN_A.P [0x42C4,0x42D0)` (12 bytes; SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). Attempt `20261128-com11-2f7c-luna6m-01` closed DEDUP_SKIPPED with zero parks; see the prior shared-helper record and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x325C,0x3296)` is byte-identical to `COM_10.P [0x325C,0x3296)` and `SRUN_A.P [0x45A4,0x45DE)` (58 bytes; SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`). Attempt `20261128-com11-325c-luna6m-01` closed DEDUP_SKIPPED with zero parks; see the prior ownership record and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x3784,0x3826)` is byte-identical to `COM_10.P [0x3784,0x3826)` (162 bytes; SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`). Attempt `20261128-com11-3784-luna6m-01` closed DEDUP_SKIPPED with zero parks; ownership remains unresolved as recorded for COM_10. See dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x3826,0x386C)` is byte-identical to `COM_10.P [0x3826,0x386C)` and `SRUN_A.P [0x4B6E,0x4BB4)` (70 bytes; SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`). Attempt `20261128-com11-3826-luna6m-01` closed DEDUP_SKIPPED with zero parks; see prior ownership record and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x386C,0x3874)` is byte-identical to `COM_10.P [0x386C,0x3874)` and `SRUN_A.P [0x4BB4,0x4BBC)` (8 bytes; SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`). Attempt `20261128-com11-386c-luna6m-01` closed DEDUP_SKIPPED with zero parks; see prior ownership record and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x3874,0x39DA)` is byte-identical to `COM_10.P [0x3874,0x39DA)` and `SRUN_A.P [0x4BBC,0x4D22)` (358 bytes; SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`). Attempt `20261128-com11-3874-luna6m-01` closed DEDUP_SKIPPED with zero parks; see prior boundary/ownership records and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x3B40,0x3B7E)` is byte-identical to `COM_10.P [0x3B40,0x3B7E)` and `SRUN_A.P [0x30A6,0x30E4)` (62 bytes; SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). Attempt `20261128-com11-3b40-luna6m-01` closed DEDUP_SKIPPED with zero parks; see prior ownership record and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x3B7E,0x3BE8)` is byte-identical to `COM_10.P [0x3B7E,0x3BE8)` (106 bytes; SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`). Attempt `20261128-com11-3b7e-luna6m-01` closed DEDUP_SKIPPED with zero parks; see COM_10 ownership record and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x9004,0x9036)` is byte-identical to `COM_10.P [0x9004,0x9036)` and `SRUN_A.P [0x4D90,0x4DC2)` (50 bytes; SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). Attempt `20261128-com11-9004-luna6m-01` closed DEDUP_SKIPPED with zero parks; see overlay mapping in LAYOUT and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x9054,0x906A)` is byte-identical to `COM_10.P [0x9054,0x906A)` and `SRUN_A.P [0x4DE0,0x4DF6)` (22 bytes; SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). Attempt `20261128-com11-9054-luna6m-01` closed DEDUP_SKIPPED with zero parks; see LAYOUT overlay mapping and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x906A,0x90A8)` is byte-identical to `COM_10.P [0x906A,0x90A8)` (62 bytes; SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`). Attempt `20261128-com11-906a-luna6m-01` closed DEDUP_SKIPPED with zero parks; see prior ownership record and dated ledger.



Alias disposition (2026-11-28): `COM_11.P [0x90A8,0x90D6)` is byte-identical to `COM_10.P [0x90A8,0x90D6)` and `SRUN_A.P [0x4E34,0x4E62)` (46 bytes; SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). Attempt `20261128-com11-90a8-luna6m-01` closed DEDUP_SKIPPED with zero parks; see prior ownership record and dated ledger.

Alias disposition (2026-11-28): COM_12.P [0x0102,0x0122) is byte-identical to COM_10.P and COM_11.P at the same range (32 bytes; SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Attempt 20261128-com12-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x0122,0x01EE) is byte-identical to COM_10.P and COM_11.P at the same range (204 bytes; SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). Attempt 20261128-com12-0122-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x0224,0x0242) is byte-identical to COM_10.P and COM_11.P at the same range (30 bytes; SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). Attempt 20261128-com12-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x157C,0x15AA) is byte-identical to COM_10.P [0x157C,0x15AA) and SRUN_A.P [0x1910,0x193E) (46 bytes; SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). Attempt 20261128-com12-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x15AA,0x15DE) is byte-identical to COM_10.P and COM_11.P at the same range and SRUN_A.P [0x193E,0x1972) (52 bytes; SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). Attempt 20261128-com12-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x2D12,0x2D1A) is byte-identical to COM_10.P and COM_11.P at that range and SRUN_A.P [0x405A,0x4062) (8 bytes; SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). Attempt 20261128-com12-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x2E54,0x2E76) is byte-identical to COM_10.P and COM_11.P at the same range (34 bytes; SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Attempt 20261128-com12-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x2F7C,0x2F88) is byte-identical to COM_10.P and COM_11.P at the same range and SRUN_A.P [0x42C4,0x42D0) (12 bytes; SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). Attempt 20261128-com12-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x325C,0x3296) is byte-identical to COM_10.P, COM_11.P at the same range and SRUN_A.P [0x45A4,0x45DE) (58 bytes; SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Attempt 20261128-com12-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x3784,0x3826) is byte-identical to COM_10.P and COM_11.P at the same range (162 bytes; SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). Attempt 20261128-com12-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x3B40,0x3B7E) is byte-identical to COM_10.P and COM_11.P at the same range and SRUN_A.P [0x30A6,0x30E4) (62 bytes; SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Attempt 20261128-com12-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x3B7E,0x3BE8) is byte-identical to COM_10.P and COM_11.P (106 bytes; SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a). Its aligned 27-instruction signature occurs at 34 locations, but its exact body is not equal to SRUN_A.P +0x30E4. Attempt 20261128-com12-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x9004,0x9036) is byte-identical to COM_10.P, COM_11.P and SRUN_A.P [0x4D90,0x4DC2) (50 bytes; SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). Absolute callers +0x92/+0xC6 target `$FF9004` within overlay base `$FF0000`; BSR.W +0x2D74 also targets the function. Attempt 20261128-com12-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks.

Alias disposition (2026-11-28): COM_12.P [0x906A,0x90A8) is byte-identical to COM_10.P and COM_11.P (62 bytes; SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011). Caller +0x9054, polling loop and RTS +0x90A6 were verified. Attempt 20261128-com12-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.

Alias disposition (2026-11-28): COM_12.P [0x90A8,0x90D6) is byte-identical to COM_10.P, COM_11.P and SRUN_A.P [0x4E34,0x4E62) (46 bytes; SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170). Caller +0x9072 and RTS +0x90D4 were verified. Attempt 20261128-com12-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_13.P [0x0102,0x0122) is byte-identical to COM_10.P, COM_11.P and COM_12.P at that range (32 bytes; SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Attempt 20261128-com13-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_13.P [0x0122,0x01EE) is byte-identical to COM_10.P, COM_11.P and COM_12.P at the same range (204 bytes; SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). Caller +0x0040, DBRA loop and RTS +0x01EC were verified. Attempt 20261128-com13-0122-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_13.P [0x0224,0x0242) is byte-identical to COM_10.P, COM_11.P, COM_12.P and SRUN_A.P [0x053A,0x0558) (30 bytes; SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). All eight callers, loop and RTS +0x0240 were verified. Attempt 20261128-com13-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_13.P [0x157C,0x15AA) is byte-identical to COM_10.P, COM_11.P, COM_12.P and SRUN_A.P [0x1910,0x193E) (46 bytes; SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). Caller +0x0178 and RTS +0x15A8 were verified. Attempt 20261128-com13-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_13.P [0x15AA,0x15DE) is byte-identical to COM_10.P, COM_11.P, COM_12.P and SRUN_A.P [0x193E,0x1972) (52 bytes; SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). BEQ.W +0x15B0 bypasses RTS +0x15B4; final RTS +0x15DC and caller +0x0084 were verified. Attempt 20261128-com13-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks.

Alias disposition (2026-11-28): COM_13.P [0x2D12,0x2D1A) is byte-identical to COM_10.P, COM_11.P, COM_12.P and SRUN_A.P [0x405A,0x4062) (8 bytes; SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). Caller +0x000E and RTS +0x2D18 were verified. Attempt 20261128-com13-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_13.P [0x2E54,0x2E76) is byte-identical to COM_10.P, COM_11.P and COM_12.P at that range (34 bytes; SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Caller +0x0112 and RTS +0x2E74 were verified. Attempt 20261128-com13-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x2F7C,0x2F88) is byte-identical to COM_10.P, COM_11.P and COM_12.P at +0x2F7C and SRUN_A.P [0x42C4,0x42D0) (12 bytes; SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). BEQ.B +0x2F84 loops back; RTS +0x2F86 and all four callers were verified. Attempt 20261128-com13-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x325C,0x3296) is byte-identical to COM_10.P, COM_11.P, COM_12.P at +0x325C and SRUN_A.P [0x45A4,0x45DE) (58 bytes; SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Its 18-instruction decode ends with RTS +0x3294; caller +0x3BC6 is BSR.W to the entry. Attempt 20261128-com13-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x3784,0x3826) is byte-identical to COM_10.P, COM_11.P and COM_12.P at the same range (162 bytes; SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). Its 37-instruction decode has RTS exits at +0x3796 and +0x3824, in-range conditional branches and calls to adjacent +0x3874/+0x3826; caller +0x008C is JSR PC-relative. Attempt 20261128-com13-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x386C,0x3874) is byte-identical to COM_10.P, COM_11.P and COM_12.P at +0x386C and SRUN_A.P [0x4BB4,0x4BBC) (8 bytes; SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). It decodes MOVE.B, MOVE.B, RTS +0x3872; caller +0x3846 is BSR.W to the helper. Attempt 20261128-com13-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x3874,0x39DA) is byte-identical to COM_10.P/COM_11.P/COM_12.P at +0x3874, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (358 bytes; SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). The 107-instruction decode has RTS exits +0x38B6/+0x3904/+0x39D8; branches stay in range, +0x39DA begins another routine, and caller +0x3804 is BSR.W. Attempt 20261128-com13-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x3B40,0x3B7E) is byte-identical to COM_10.P, COM_11.P and COM_12.P at +0x3B40 and SRUN_A.P [0x30A6,0x30E4) (62 bytes; SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Its 15-instruction decode has BNE.B +0x3B4C to +0x3B52 in range and RTS +0x3B7C; callers +0xB6/+0x102/+0x17C are BSR.W. Attempt 20261128-com13-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x3B7E,0x3BE8) is byte-identical to COM_10.P, COM_11.P and COM_12.P at +0x3B7E (106 bytes; SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a), but not to SRUN_A.P [0x30E4,0x314E), whose body hash is 4531993a529c944e7d2351fa9d1734468d58c9e7694891221ac8a4ed0a37d970. Its 27-instruction body has BNE.B +0x3B84 to +0x3BC6, DBRA +0x3BC2 to +0x3B9E, and RTS +0x3BE6; caller +0x0088 is JSR PC-relative. Attempt 20261128-com13-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x9004,0x9036) is byte-identical to COM_10.P, COM_11.P and COM_12.P at +0x9004 and SRUN_A.P [0x4D90,0x4DC2) (50 bytes; SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). Absolute callers +0x92/+0xC6 resolve from `$FF9004` through base `$FF0000`; caller +0x2D74 is BSR.W; RTS +0x9034. Attempt 20261128-com13-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x9054,0x906A) is byte-identical to COM_10.P, COM_11.P, COM_12.P at +0x9054 and SRUN_A.P [0x4DE0,0x4DF6) (22 bytes; SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682). Caller +0x0116 is JSR `$FF9054` mapped by overlay base `$FF0000`; tail JMP `$FFE000` is at +0x9064. Attempt 20261128-com13-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x906A,0x90A8) is byte-identical to COM_10.P, COM_11.P and COM_12.P at the same range (62 bytes; SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011). JSR +0x9072 calls adjacent +0x90A8; BTST.B +0x9076 and BNE.B +0x907E form a poll; RTS +0x90A6; caller +0x9054 is JSR PC-relative. Attempt 20261128-com13-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-28): COM_13.P [0x90A8,0x90D6) is byte-identical to COM_10.P, COM_11.P, COM_12.P at +0x90A8 and SRUN_A.P [0x4E34,0x4E62) (46 bytes; SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170). Its 17-instruction decode ends at RTS +0x90D4; caller +0x9072 is JSR PC-relative. Attempt 20261128-com13-90a8-luna6m-01 corrected the larger EOF window and closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_14.P [0x0102,0x0122) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at the same range (32 bytes; SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Caller +0x0030 is BSR.W; terminal RTS is +0x0120. Attempt 20261128-com14-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-28): COM_14.P [0x0122,0x01EE) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at the same range (204 bytes; SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). Caller +0x0040 is BSR.W; DBRA +0x01BC targets +0x01BA; RTS +0x01EC ends the routine. Attempt 20261128-com14-0122-luna6m-01 corrected the provisional span and closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-28): COM_14.P [0x0224,0x0242) is byte-identical to COM_10.P, COM_11.P, COM_12.P, COM_13.P at +0x0224 and SRUN_A.P [0x053A,0x0558) (30 bytes; SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). Caller +0x004C is JSR(PC); seven other BSR.W callers were verified. BEQ.B +0x0236 loops to +0x0230; RTS +0x0240. Attempt 20261128-com14-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_14.P [0x157C,0x15AA) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at +0x157C and SRUN_A.P [0x1910,0x193E) (46 bytes; SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). Caller +0x0178 is BSR.W; nine-instruction routine ends RTS +0x15A8. Attempt 20261128-com14-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_14.P [0x15AA,0x15DE) is byte-identical to COM_10.P, COM_11.P, COM_12.P, COM_13.P at +0x15AA and SRUN_A.P [0x193E,0x1972) (52 bytes; SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 bypasses RTS +0x15B4 and terminal RTS is +0x15DC. Attempt 20261128-com14-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance unresolved.

Alias disposition (2026-11-28): COM_14.P [0x2D12,0x2D1A) is byte-identical to COM_10.P, COM_11.P, COM_12.P, COM_13.P at +0x2D12 and SRUN_A.P [0x405A,0x4062) (8 bytes; SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). MOVE.L #$BD00,D0; RTS +0x2D18; caller +0x000E is JSR(PC). Attempt 20261128-com14-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership unresolved.

Alias disposition (2026-11-28): COM_14.P [0x2E54,0x2E76) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at +0x2E54 (34 bytes; SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Caller +0x0112 is BSR.W; five instructions end RTS +0x2E74. Attempt 20261128-com14-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-28): COM_14.P [0x2F7C,0x2F88) is byte-identical to COM_10.P, COM_11.P, COM_12.P, COM_13.P at +0x2F7C and SRUN_A.P [0x42C4,0x42D0) (12 bytes; SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). Four callers verified; BEQ.B +0x2F84 returns to entry and RTS +0x2F86 ends it. Attempt 20261128-com14-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance unresolved.

Alias disposition (2026-11-28): COM_14.P [0x325C,0x3296) is byte-identical to COM_10.P, COM_11.P, COM_12.P, COM_13.P at +0x325C and SRUN_A.P [0x45A4,0x45DE) (58 bytes; SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Caller +0x3BC6 is BSR.W; 18 instructions end RTS +0x3294. Attempt 20261128-com14-325c-luna6m-01 corrected the candidate span and closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_14.P [0x3784,0x3826) is byte-identical to COM_10.P, COM_11.P and COM_12.P at the same range (162 bytes; SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). Caller +0x008C is JSR(PC); RTS exits +0x3796/+0x3824; internal BSR.W calls +0x3804/+0x3818. Attempt 20261128-com14-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_14.P [0x3826,0x386C) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at the same range and SRUN_A.P [0x4B6E,0x4BB4) (70 bytes; SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc). Caller +0x3818 is BSR.W; RTS +0x386A; BSR.W +0x3846 calls adjacent +0x386C. Attempt 20261128-com14-3826-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_14.P [0x386C,0x3874) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at +0x386C and SRUN_A.P [0x4BB4,0x4BBC) (8 bytes; SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). Caller +0x3846 is BSR.W; MOVE.B d2,(a1,d3.w), MOVE.B d3,d2; RTS +0x3872. Attempt 20261128-com14-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved. Helper verification preceded the formal claim; no attempt budget was charged.


Alias disposition (2026-11-28): COM_14.P [0x3874,0x39DA) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at the same range, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (358 bytes; SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). Caller +0x3804 is BSR.W; returns at +0x38B6/+0x3904/+0x39D8. Attempt 20261128-com14-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-28): COM_14.P [0x3B40,0x3B7E) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at +0x3B40 and SRUN_A.P [0x30A6,0x30E4) (62 bytes; SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Three callers are BSR.W; RTS +0x3B7C ends the function. Attempt 20261128-com14-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-28): COM_14.P [0x3B7E,0x3BE8) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at +0x3B7E (106 bytes; SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a). Caller +0x0088 is JSR(PC); BNE +0x3B84 to +0x3BC6, DBRA +0x3BC2 to +0x3B9E, and RTS +0x3BE6. SRUN_A.P +0x30E4 shares only an aligned signature, not exact bytes. Attempt 20261128-com14-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-28): COM_14.P [0x9004,0x9036) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at +0x9004 and SRUN_A.P [0x4D90,0x4DC2) (50 bytes; SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). Absolute JSRs at +0x92/+0xC6 map to the overlay under base $FF0000; BSR.W +0x2D74 is also a caller; RTS +0x9034 ends the helper. Attempt 20261128-com14-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier remains unresolved.


Alias disposition (2026-11-28): COM_14.P [0x9054,0x906A) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at +0x9054 and SRUN_A.P [0x4DE0,0x4DF6) (22 bytes; SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682). Caller +0x0116 maps through overlay base $FF0000; tail JMP $FFE000 exits the trampoline. Attempt 20261128-com14-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier remains unresolved.


Alias disposition (2026-11-28): COM_14.P [0x906A,0x90A8) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at +0x906A (62 bytes; SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011). Caller +0x9054 is JSR(PC); internal JSR +0x9072 calls +0x90A8, BNE +0x907E loops to BTST +0x9076, RTS +0x90A6. SRUN_A/M/X have aligned signature only. Attempt 20261128-com14-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-28): COM_14.P [0x90A8,0x90D6) is byte-identical to COM_10.P, COM_11.P, COM_12.P and COM_13.P at +0x90A8 and SRUN_A.P [0x4E34,0x4E62) (46 bytes; SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170). Caller +0x9072 is JSR(PC); RTS +0x90D4 ends the helper. Attempt 20261128-com14-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x0102,0x0122) is byte-identical to COM_10.P, COM_11.P, COM_12.P, COM_13.P and COM_14.P at +0x0102 (32 bytes; SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Caller +0x0030 is BSR.W; internal BSR.W calls +0x3B40; RTS +0x0120. Attempt 20261128-com20-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x0122,0x01EE) is byte-identical to COM_10.P, COM_11.P, COM_12.P, COM_13.P and COM_14.P at +0x0122 (204 bytes; SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). Caller +0x0040 is BSR.W; DBRA +0x01BC loops to +0x01BA; RTS +0x01EC ends the routine. Attempt 20261128-com20-0122-luna6m-01 corrected its provisional boundary and closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x0224,0x0242) is byte-identical to COM_10.P through COM_14.P +0x0224 and SRUN_A.P [0x053A,0x0558) (30 bytes; SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). All seven inventory records match; eight callers, the polling branch, and RTS +0x0240 were checked. Attempt 20261128-com20-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x157C,0x15AA) is byte-identical to COM_10.P through COM_14.P +0x157C and SRUN_A.P [0x1910,0x193E) (46 bytes; SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). All seven inventory records match; caller +0x0178, DBRA loop and RTS +0x15A8 were checked. Attempt 20261128-com20-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x15AA,0x15DE) is byte-identical to COM_10.P through COM_14.P +0x15AA and SRUN_A.P [0x193E,0x1972) (52 bytes; SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). All seven inventory records match; caller +0x0084, BEQ.W bypass and both RTS paths were checked. Attempt 20261128-com20-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x2D12,0x2D1A) is byte-identical to COM_10.P through COM_14.P +0x2D12 and SRUN_A.P [0x405A,0x4062) (8 bytes; SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). All six COM inventory records match; caller +0x000E, `MOVE.L #$BD00,D0` and RTS +0x2D18 were checked. Attempt 20261128-com20-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x2E54,0x2E76) is byte-identical to COM_10.P through COM_14.P +0x2E54 (34 bytes; SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). All six COM inventory records match; caller +0x0112, five instructions and RTS +0x2E74 were checked. Attempt 20261128-com20-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x2F7C,0x2F88) is byte-identical to COM_10.P through COM_14.P +0x2F7C and SRUN_A.P [0x42C4,0x42D0) (12 bytes; SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). All seven inventory records match; four callers, the BEQ.B poll and RTS +0x2F86 were checked. Attempt 20261128-com20-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x325C,0x3296) is byte-identical to COM_10.P through COM_14.P +0x325C and SRUN_A.P [0x45A4,0x45DE) (58 bytes; SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). All seven inventory records match; caller +0x3BC6, 18 decoded instructions and RTS +0x3294 were checked. Attempt 20261128-com20-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x3784,0x3826) is byte-identical to COM_10.P through COM_14.P +0x3784 (162 bytes; SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). All six COM inventory records match; caller +0x008C, internal BSR targets, two RTS exits and 37 instructions were checked. Attempt 20261128-com20-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x3826,0x386C) is byte-identical to COM_10.P through COM_14.P +0x3826 and SRUN_A.P [0x4B6E,0x4BB4) (70 bytes; SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc). All seven inventory records match; caller +0x3818, BNE.W, adjacent BSR.W and RTS +0x386A were checked. Attempt 20261128-com20-3826-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x386C,0x3874) is byte-identical to COM_10.P through COM_14.P +0x386C and SRUN_A.P [0x4BB4,0x4BBC) (8 bytes; SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). All seven inventory records match; caller +0x3846, both MOVE.B operations and RTS +0x3872 were checked. Attempt 20261128-com20-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x3874,0x39DA) is byte-identical to COM_10.P through COM_14.P, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (358 bytes; SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). All nine inventory records match; caller +0x3804, 107 instructions, in-range branches and three RTS exits were checked. Attempt 20261128-com20-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x3B40,0x3B7E) is byte-identical to COM_10.P through COM_14.P +0x3B40 and SRUN_A.P [0x30A6,0x30E4) (62 bytes; SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). All seven inventory records match; three callers, BNE.B target +0x3B52 and RTS +0x3B7C were checked. Attempt 20261128-com20-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x3B7E,0x3BE8) is byte-identical to COM_10.P through COM_14.P at +0x3B7E (106 bytes; SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a). All six COM inventory records match; SRUN_A.P +0x30E4 differs. Caller +0x0088, BNE/DBRA paths, indirect JSR +0x3BB6 and RTS +0x3BE6 were checked. Attempt 20261128-com20-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x9004,0x9036) is byte-identical to COM_10.P through COM_14.P +0x9004 and SRUN_A.P [0x4D90,0x4DC2) (50 bytes; SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). All seven inventory records match; absolute callers +0x0092/+0x00C6 map from `$FF9004` through base `$FF0000`, BSR.W +0x2D74 and RTS +0x9034 were checked. Attempt 20261128-com20-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x9054,0x906A) is byte-identical to COM_10.P through COM_14.P +0x9054 and SRUN_A.P [0x4DE0,0x4DF6) (22 bytes; SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682). All seven inventory records match; caller +0x0116 maps from `$FF9054` through overlay base `$FF0000`; JSR `$FFE010`, LEA `$A00008,A2` and tail JMP `$FFE000` were checked. Attempt 20261128-com20-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x906A,0x90A8) is byte-identical to COM_10.P through COM_14.P +0x906A (62 bytes; SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011). All six COM inventory records match; caller +0x9054, internal JSR +0x9072, polling loop and RTS +0x90A6 were checked. SRUN_A/M/X have aligned signatures only. Attempt 20261128-com20-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_20.P [0x90A8,0x90D6) is byte-identical to COM_10.P through COM_14.P +0x90A8 and SRUN_A.P [0x4E34,0x4E62) (46 bytes; SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170). All seven inventory records match; caller +0x9072 and RTS +0x90D4 were checked. Attempt 20261128-com20-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.


Alias disposition (2026-11-28): COM_21.P [0x0102,0x0122) is byte-identical to COM_10.P through COM_14.P and COM_20.P at +0x0102 (32 bytes; SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). All seven COM inventory records match; caller +0x0030, internal BSR.W to +0x3B40 and RTS +0x0120 were checked. Attempt 20261128-com21-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_21.P [0x0122,0x01EE) is byte-identical to COM_10.P through COM_14.P and COM_20.P at +0x0122 (204 bytes; SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). All seven COM inventory records match; caller +0x0040, DBRA +0x01BC→+0x01BA and RTS +0x01EC were checked. Attempt 20261128-com21-0122-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.


Alias disposition (2026-11-28): COM_21.P [0x0224,0x0242) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x0224, plus SRUN_A.P [0x053A,0x0558) (30 bytes; SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). All eight inventory records match; eight callers, BEQ.B loop and RTS +0x0240 were checked. Attempt 20261128-com21-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x157C,0x15AA) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x157C, plus SRUN_A.P [0x1910,0x193E) (46 bytes; SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`). All eight inventory records match; caller +0x0178, DBRA +0x158E→+0x158C and RTS +0x15A8 were checked. Attempt `20261128-com21-157c-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x15AA,0x15DE) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x15AA, plus SRUN_A.P [0x193E,0x1972) (52 bytes; SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`). All eight inventory records match; caller +0x0084, BEQ.W and BEQ.B paths, skipped RTS +0x15B4 and terminal RTS +0x15DC were checked. Attempt `20261128-com21-15aa-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x2D12,0x2D1A) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x2D12, plus SRUN_A.P [0x405A,0x4062) (eight bytes; SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`). All eight inventory records match; caller +0x000E, MOVE.L #$BD00,D0 and RTS +0x2D18 were checked. Attempt `20261128-com21-2d12-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x2E54,0x2E76) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x2E54 (34 bytes; SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`). All 46 executable-candidate inventories match; caller +0x0112, the five-instruction body and RTS +0x2E74 were checked. Prior aligned screening found 31 exact bodies and 43 signatures. Attempt `20261128-com21-2e54-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x2F7C,0x2F88) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x2F7C, plus SRUN_A.P [0x42C4,0x42D0) (12 bytes; SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). All 46 executable-candidate inventories match; four callers, BEQ.B loop and RTS +0x2F86 were checked. Prior scan found 43 copies. Attempt `20261128-com21-2f7c-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x325C,0x3296) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x325C, plus SRUN_A.P [0x45A4,0x45DE) (58 bytes; SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`). All 46 executable-candidate inventories match; caller +0x3BC6, in-range BNE.W and RTS +0x3294 were checked. Prior 35-copy scan reused. Attempt `20261128-com21-325c-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x3784,0x3826) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x3784 (162 bytes; SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`). All 46 executable-candidate inventories match; caller +0x008C, internal BSR.W targets +0x3874/+0x3826 and RTS exits +0x3796/+0x3824 were checked. Prior 34-copy scan reused. Attempt `20261128-com21-3784-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x3826,0x386C) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x3826, plus SRUN_A.P [0x4B6E,0x4BB4) (70 bytes; SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`). All 46 executable-candidate inventories match; caller +0x3818, internal BSR.W targets and RTS +0x386A were checked. Prior 35-copy scan reused. Attempt `20261128-com21-3826-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x386C,0x3874) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x386C, plus SRUN_A.P [0x4BB4,0x4BBC) (eight bytes; SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`). All 46 executable-candidate inventories match; caller +0x3846, both MOVE.B operations and RTS +0x3872 were checked. Attempt `20261128-com21-386c-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x3874,0x39DA) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x3874, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (358 bytes; SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`). All 46 executable-candidate inventories match; caller +0x3804, three RTS exits and in-range branches were checked. Attempt `20261128-com21-3874-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x3B40,0x3B7E) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x3B40, plus SRUN_A.P [0x30A6,0x30E4) (62 bytes; SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). All 46 executable-candidate inventories match; three callers, in-range BNE.B and RTS +0x3B7C were checked. Attempt `20261128-com21-3b40-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x3B7E,0x3BE8) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x3B7E (106 bytes; SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`). All 46 executable-candidate inventories match; caller +0x0088, BNE/DBRA flow, indirect JSR +0x3BB6 and RTS +0x3BE6 were checked. SRUN_A.P +0x30E4 is signature-only and not byte-identical. Attempt `20261128-com21-3b7e-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x9004,0x9036) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x9004, plus SRUN_A.P [0x4D90,0x4DC2) (50 bytes; SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). All 46 executable-candidate inventories match; absolute overlay callers +0x0092/+0x00C6, relative caller +0x2D74 and RTS +0x9034 were checked. Attempt `20261128-com21-9004-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x9054,0x906A) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x9054, plus SRUN_A.P [0x4DE0,0x4DF6) (22 bytes; SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). All 46 executable-candidate inventories match; caller +0x0116 absolute JSR mapping, internal JSR/LEA, and tail JMP were checked. Attempt `20261128-com21-9054-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x906A,0x90A8) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x906A (62 bytes; SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`). All 46 executable-candidate inventories match; caller +0x9054, internal JSR +0x9072, poll loop and RTS +0x90A6 were checked. SRUN_A/M/X are signature-only. Attempt `20261128-com21-906a-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.

Alias disposition (2026-11-28): COM_21.P [0x90A8,0x90D6) is byte-identical to COM_10.P through COM_14.P and COM_20.P +0x90A8, plus SRUN_A.P [0x4E34,0x4E62) (46 bytes; SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). All 46 executable-candidate inventories match; caller +0x9072 and RTS +0x90D4 were checked. Attempt `20261128-com21-90a8-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship remains unresolved.


## 2026-11-28 — COM_22 +0x0102 ownership remains unresolved

`COM_22.P [0x0102,0x0122)` is byte-identical to screened COM_10.P through COM_14.P and COM_20.P/COM_21.P at the same offset. The bounded scan and all 46 candidate inventory checks reveal no new attribution evidence. It is recorded as `DEDUP_SKIPPED` with zero parks, not a game-authored match. Retry only with attributable supplier/source evidence or materially new caller/runtime evidence; retain the bytes unchanged.


## 2026-11-28 — COM_22 +0x0122 ownership unresolved after operand variant

The 204-byte function has the same 31-instruction shape as the common COM initializer but uses `$FFA4AE` at +0x0141 where COM_10/11/12/13/14/20/21 use `$FFA4A6`. The exact COM_22 body also occurs in COM_34.P. This useful operand-level difference does not prove source ownership. Park count is 1. Retry condition: obtain attributable source/supplier evidence or runtime/caller evidence that explains the address mapping; preserve bytes and do not decompile suspected shared code.


## 2026-11-28 — COM_22 +0x0224 shared helper attribution unresolved

This is an exact 30-byte alias of the previously screened COM polling helper in COM_10/11/12/13/14/20/21 and SRUN_A.P. The attempt is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only if attributable supplier/source or materially new runtime/caller evidence appears; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x157C shared state-copy helper attribution unresolved

This is an exact 46-byte alias of the screened COM state-copy helper and SRUN_A.P counterpart. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only if attributable supplier/source or materially new runtime/caller evidence appears; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x15AA shared dispatcher attribution unresolved

This is an exact 52-byte alias of the screened COM/SRUN_A dispatcher and has no new attribution evidence. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable supplier/source or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x2D12 shared constant helper attribution unresolved

This is an exact eight-byte alias of the screened COM/SRUN_A constant-return helper. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable supplier/source or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x2E54 shared helper attribution unresolved

This is an exact 34-byte alias of the screened COM helper. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable supplier/source or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x2F7C polling helper attribution unresolved

This is an exact 12-byte alias of the screened COM/SRUN_A status-poll helper. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x325C shared helper attribution unresolved

This is an exact 58-byte alias of the screened COM/SRUN_A helper. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x3784 shared dispatcher attribution unresolved

This is an exact 162-byte alias of the screened COM dispatcher. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable supplier/source or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x3826 table-walk helper attribution unresolved

This is an exact 70-byte alias of the screened COM/SRUN_A table-walk helper. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x386C shared byte helper attribution unresolved

This is an exact eight-byte alias of the screened COM/SRUN_A byte helper. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable supplier/source or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x3874 shared dispatcher attribution unresolved

This is an exact 358-byte alias of the screened COM/SRUN dispatcher body. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x3B40 initializer attribution unresolved

This is an exact 62-byte alias of the screened COM/SRUN_A initializer. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 — COM_22 +0x3B7E shared routine attribution unresolved

This is an exact 106-byte alias of the screened COM record-walk routine; the SRUN_A occurrence at +0x30E4 is signature-only. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 - COM_22 +0x9004 helper attribution unresolved

This is an exact 50-byte alias of the screened COM/SRUN_A overlay helper. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 - COM_22 +0x9054 trampoline attribution unresolved

This is an exact 22-byte alias of the screened COM/SRUN_A overlay trampoline. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 - COM_22 +0x906A loader attribution unresolved

This is an exact 62-byte alias of the screened COM overlay loader routine. SRUN_A/M/X occurrences are signature-only, not exact bodies. It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 - COM_22 +0x90A8 reset-helper attribution unresolved

This is an exact 46-byte alias of the screened COM reset helper and SRUN_A.P [0x4E34,0x4E62). It is `DEDUP_SKIPPED`, not a game-authored match; ownership remains unresolved. Revisit only with attributable source/supplier or materially new runtime/caller evidence; retain bytes unchanged.


## 2026-11-28 - COM_23 +0x00AC source attribution pending (park 1)

The verified 28-byte copy-and-clear helper occurs exactly in COM_23.P and COM_24.P; its aligned instruction-size signature appears nine times. No human-readable source match or attributable supplier was found. Do not repeat the aligned scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence; preserve the bytes pending that evidence.


## 2026-11-28 - COM_23 +0x00C8 source attribution pending (park 1)

The verified 32-byte routine manipulates SR/device state and calls three helpers; its exact body occurs in COM_23.P and COM_24.P, while the full instruction-size signature is a coarse match at 40 starts. No source-level match or attributable supplier was found. Do not repeat the aligned scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence; preserve the bytes pending that evidence.


## 2026-11-28 - COM_23 +0x00E8 initializer attribution pending (park 1)

The 156-byte linear initializer is exact only in COM_23.P and COM_24.P; its instruction-size signature appears eight times. No human-readable source match or attributable supplier was found. Do not repeat the aligned scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence; preserve the bytes pending that evidence.


## 2026-11-29 - COM_23 +0x01BA source attribution pending (park 1)

The verified 46-byte fixed-value helper occurs exactly in COM_23.P and COM_24.P; its aligned instruction-size signature appears at 40 starts. No human-readable source match or attributable supplier was found. Do not repeat the coarse signature scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence; preserve the bytes pending that evidence.


## 2026-11-29 - COM_23 +0x01E8 polling routine attribution pending (park 1)

The 16-byte value-poll routine is exact only in COM_23.P/COM_24.P; its generic four-instruction-size signature appears ten times, including a signature-only occurrence in SRUN_S.PRG. No source-level match or supplier attribution was found. Do not repeat the coarse signature scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence; preserve the bytes pending that evidence.


## 2026-11-29 - COM_23 +0x17F6 source attribution pending (park 1)

The verified 46-byte table-copy helper is exact only in COM_23.P and COM_24.P; its instruction-size signature appears at 43 starts, including signature-only SRUN_A/M/X instances. A prior SRUN_A +0x1910 attempt established the broad template, not this operand variant. No source-level match or attributable supplier was found. Do not repeat the coarse template scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence; preserve the bytes pending that evidence.


## 2026-11-29 - COM_23 +0x1824 dispatcher attribution pending (park 1)

The verified 52-byte indirect dispatcher is exact only in COM_23/COM_24; its full instruction-size signature appears at 43 starts, including signature-only SRUN_A/M/X occurrences. No source-level match or attributable supplier was found. Do not repeat the coarse signature scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence; preserve the bytes pending that evidence.


## 2026-11-29 - COM_23 +0x2FE6 memory-clear attribution pending (park 1)

The 42-byte clear helper is exact at eight COM overlay positions. No human-readable source match or attributable supplier was found. Preserve the helper and do not repeat its exact-copy scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 +0x3010 callback-walker attribution pending (park 1)

The 84-byte routine processes a callback table and is exact only in COM_23.P/COM_24.P. No human-readable source match or attributable supplier was found. Do not repeat the exact scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence; preserve the bytes pending that evidence.


## 2026-11-29 - COM_23 +0x34A8 constant-return helper attribution pending (park 1)

The verified eight-byte `MOVE.L #$B200,D0; RTS` body occurs at eight COM overlay positions. Its generic aligned instruction-size signature appears at 1,920 starts and provides no useful attribution. No source-level match or attributable supplier was found. Preserve the bytes and do not repeat the broad signature scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 +0x35EA initializer attribution pending (park 1)

The 34-byte hardware/system-register initializer is exact at eight COM overlay positions. Its aligned mnemonic/size signature appears at 43 starts, including SRUN_A/M/X. No source-level match or attributable supplier was found. Preserve the bytes and do not repeat the broad signature scan without new evidence. Retry on attributable source/supplier or materially new runtime/caller evidence.


Alias disposition (2026-11-29): `COM_23.P [0x36C2,0x36CE)` is byte-identical to the screened CD-register status-poll helper at COM_22.P +0x2F7C and SRUN_A.P +0x42C4 (12 bytes; SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). Its four callers were verified; no attribution was added. Attempt `20261129-com23-36c2-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


## 2026-11-29 - COM_23 +0x3980 seed-mixing helper attribution pending (park 1)

The 58-byte function at `[0x3980,0x39BA)` mixes `$FFB918`, substitutes `$2A6D365A` for a zero value, adds `$FFB8F4` and stores the result. Its exact body is only in COM_23/COM_24; aligned instruction-size signature appears at 43 starts including SRUN_A/M/X. An RNG-like purpose is inferred, not established. No source-level match or attributable supplier was found. Preserve the bytes; retry only with attributable source/supplier or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 +0x3EBA table-handler attribution pending (park 1)

The 124-byte handler checks state, iterates 48 records from `$FFC800` or `$FFDF80`, and calls +0x3F84/+0x3F36. Its exact body and full aligned instruction-size signature occur only in COM_23/COM_24. No source-level match or ownership attribution was found. Preserve the bytes; retry only on attributable source/supplier or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 +0x3F36 table-walker attribution pending (park 1)

The 70-byte routine uses nested loops to process table entries, calls +0x3F7C and returns at +0x3F7A. Its exact body occurs only in COM_23/COM_24, while its aligned instruction-size signature appears at 43 starts including SRUN_A/M/X. No source-level match or attributable supplier was found. Preserve the bytes; retry only on attributable source/supplier or materially new runtime/caller evidence.


Alias disposition (2026-11-29): `COM_23.P [0x3F7C,0x3F84)` is byte-identical to the screened COM_22.P helper `[0x386C,0x3874)` (8 bytes; SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`). Caller +0x3F56 BSR.W adds no provenance. Attempt `20261129-com23-3f7c-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


## 2026-11-29 - COM_23 +0x3F84 object-processing routine source pending (park 1)

The 244-byte routine processes per-object records, validates ranges, updates attributes/output, and has a sentinel return at +0x3FDC plus normal return at +0x4076. Its exact body and aligned signature occur only in COM_23/COM_24. Behavior appears game-specific, but no source-level match or ownership attribution was found. Preserve the bytes; retry on attributable source/supplier or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 +0x88C4 setup routine attribution pending (park 1)

The 50-byte routine masks interrupts, sets `$FFB842-$FFB845`, restores the mask, and writes `$FF` to `$FFB8D2`. Its exact body occurs only in COM_23/COM_24. A related instruction-size pattern appears broadly with different register operands. No source-level match or supplier attribution was found. Preserve the bytes; retry on attributable source/supplier or materially new runtime/caller evidence.


Alias disposition (2026-11-29): `COM_23.P [0x8942,0x8958)` is byte-identical to the screened 22-byte trampoline at COM_22.P +0x9054 and SRUN_A.P +0x4DE0 (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). Caller +0x00DC is absolute JSR `$FF8942` and maps to the overlay offset. Attempt `20261129-com23-8942-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


## 2026-11-29 - COM_23 +0x8958 suspected shared Z80 support (park 1)

The 62-byte routine requests the Z80 bus at `$A11100`, waits for readiness, copies 8 bytes from `$FF89C4` then 0x1FF8 bytes from `$220000` to `$A00000`, and returns. Exact body only in COM_23/COM_24; aligned signature at 43 starts across COM/SRUN. This suggests common support code, but supplier ownership is unconfirmed. Preserve without decompilation; retry only with attributable source/supplier or materially new runtime/caller evidence.


Alias disposition (2026-11-29): `COM_23.P [0x8996,0x89C4)` is byte-identical to the screened Z80-reset helper at COM_22.P `[0x90A8,0x90D6)` and SRUN_A.P `[0x4E34,0x4E62)` (46 bytes; SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). Caller +0x8960 is JSR(PC). Attempt `20261129-com23-8996-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x00AC,0x00C8)` is byte-identical to COM_23.P `[0x00AC,0x00C8)` (28 bytes; SHA-256 `3efb3c1c7adb8b7eda6c5fc7ba88aaef82dd9b472562485e1249b1463733f980`), screened in `20261128-com23-00ac-luna6m-01`. Callers +0x0054/+0x0132/+0x353C confirmed. Attempt `20261129-com24-00ac-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x00C8,0x00E8)` is byte-identical to COM_23.P `[0x00C8,0x00E8)` (32 bytes; SHA-256 `4ef610ddefb7d40a93ddb0c37df98c8b9d0900c5cde523c4297caefdb3071632`), screened in `20261128-com23-00c8-luna6m-01`. Caller +0x0030 is BSR.W. Attempt `20261129-com24-00c8-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x00E8,0x0184)` is byte-identical to `COM_23.P [0x00E8,0x0184)` (156 bytes; SHA-256 `7a5473df481811cf7fa53e54856c84920c6182706b84e4f8a11c9618363f5b4b`), screened in `20261128-com23-00e8-luna6m-01`. The prior eight-start aligned signature scan included COM_24; caller +0x0040 is BSR.W. Attempt `20261129-com24-00e8-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership and source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x01BA,0x01E8)` is byte-identical to `COM_23.P [0x01BA,0x01E8)` (46 bytes; SHA-256 `c10a72024a371ffe7bc7fea26c31b3478a595ca0e0d1aea2568c318d8c220f6c`), screened in `20261129-com23-01ba-luna6m-01`. The prior aligned six-instruction scan included COM_24; caller +0x017E is BSR.W. Attempt `20261129-com24-01ba-luna6m-02` closed `DEDUP_SKIPPED` with zero parks; ownership/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x01E8,0x01F8)` is byte-identical to `COM_23.P [0x01E8,0x01F8)` (16 bytes; SHA-256 `be14084aeee3b3ace94b41bf9443a9a1f3f37ade9caf67cf7d0cf76ea14c2ab8`), screened in `20261129-com23-01e8-luna6m-01`. The prior ten-start aligned four-instruction scan included COM_24 and SRUN_S.PRG +0x264; all eight callers were verified. Attempt `20261129-com24-01e8-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x17F6,0x1824)` is byte-identical to `COM_23.P [0x17F6,0x1824)` (46 bytes; SHA-256 `562f879be0eb77c50bd482d8dba95138ea587823f0f2f4667782294eb1520d10`), screened in `20261129-com23-17f6-luna6m-01`. The prior aligned signature scan included COM_24; caller +0x0136 is BSR.W. Attempt `20261129-com24-17f6-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x1824,0x1858)` is byte-identical to `COM_23.P [0x1824,0x1858)` (52 bytes; SHA-256 `fc7dffc03004d13f836bc167e9d421575243413dce7158c765772d2966c08eef`), screened in `20261129-com23-1824-luna6m-01`. The prior 43-start aligned signature scan included COM_24; caller +0x0064 is JSR(PC), RTS exits are +0x182E/+0x1856, and the table begins at +0x1858. Attempt `20261129-com24-1824-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x2FE6,0x3010)` is byte-identical to `COM_23.P [0x2FE6,0x3010)` (42 bytes; SHA-256 `6ab0d8b1f7865be6cdb6dbbe6cd481f2c682ab4dcb447abc06a99c77d6eaf481`), screened in `20261129-com23-2fe6-luna6m-01`. The previous scan found the same 11-instruction body at eight overlay offsets, including COM_24; callers +0x00C8/+0x013A are BSR.W. Attempt `20261129-com24-2fe6-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; shared ownership/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x3010,0x3064)` is byte-identical to `COM_23.P [0x3010,0x3064)` (84 bytes; SHA-256 `08b8c445d5fcd8b2e7dbcf7bccdf47d0bbc82f2cd94df81623d47b10f0a767f0`), screened in `20261129-com23-3010-luna6m-01`. The prior scan found the exact body and aligned signature only at COM_23/24 +0x3010; caller +0x0068 is JSR(PC). Attempt `20261129-com24-3010-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x34A8,0x34B0)` is byte-identical to `COM_23.P [0x34A8,0x34B0)` (8 bytes; SHA-256 `7ed9e4f6cd7021a551b5829ed08b75ecc23e1a1f40bd3232fe058f7954e4cc9d`), screened in `20261129-com23-34a8-luna6m-01`. Exact-body evidence already included eight COM overlays; the 1,920-start size-only signature was inconclusive. Caller +0x000E is JSR(PC). Attempt `20261129-com24-34a8-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x35EA,0x360C)` is byte-identical to `COM_23.P [0x35EA,0x360C)` (34 bytes; SHA-256 `0a4713f1c394b8dc2c793d2c1c544fd4c19af9507a4e65f1153dcb1a6b7f91ba`), screened in `20261129-com23-35ea-luna6m-01`. The prior scan included eight exact COM copies and a 43-start aligned signature. Caller +0x00D8 is BSR.W. Attempt `20261129-com24-35ea-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; supplier/ownership remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x36C2,0x36CE)` is byte-identical to `COM_22.P [0x2F7C,0x2F88)` (12 bytes; SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). COM_23 attempt `20261129-com23-36c2-luna6m-01` reused the earlier 43-copy scan; all four callers +0x003C/+0x0050/+0x012E/+0x3538 were verified. COM_24 attempt `20261129-com24-36c2-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; shared ownership remains unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x3980,0x39BA)` is byte-identical to `COM_23.P [0x3980,0x39BA)` (58 bytes; SHA-256 `2e175e80aa3619112e52c3a2b8912d8f5aeafd8c22d5f8d847090a6065932e81`), screened in `20261129-com23-3980-luna6m-01`. Prior evidence included 43 aligned 18-instruction signatures; caller +0x3042 is BSR.W. The RNG-like purpose is only an inference; attempt `20261129-com24-3980-luna6m-01` closed `DEDUP_SKIPPED` with zero parks and did not add ownership evidence.


Alias disposition (2026-11-29): `COM_24.P [0x3EBA,0x3F36)` is byte-identical to `COM_23.P [0x3EBA,0x3F36)` (124 bytes; SHA-256 `74f63b246fbe4eb70f2e2b651362341c7f3f7b669893e4352c535fb8945c25c5`), screened in `20261129-com23-3eba-luna6m-01`. The prior full aligned scan included COM_24; caller +0x006C is JSR(PC) and RTS exits +0x3ECC/+0x3F34. Attempt `20261129-com24-3eba-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; authorship/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x3F36,0x3F7C)` is byte-identical to `COM_23.P [0x3F36,0x3F7C)` (70 bytes; SHA-256 `034498408f9fa82830336b0b43d09d162c68b0b6f15e953a2b250064b7b99395`), screened in `20261129-com23-3f36-luna6m-01`. The prior 43-start aligned 18-instruction signature includes COM_24 and SRUN_A/M/X; caller +0x3F28 is BSR.W. Attempt `20261129-com24-3f36-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x3F84,0x4078)` is byte-identical to `COM_23.P [0x3F84,0x4078)` (244 bytes; SHA-256 `f91bb17b3705fb17cdc3a3a6cd2714b55ac00f78ecf13999262710c1fdca65a5`), screened in `20261129-com23-3f84-luna6m-01`. The prior exact-body/aligned-signature scan included COM_24 and only found the COM_23/24 bodies; caller +0x3F14 is BSR.W. Attempt `20261129-com24-3f84-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership/source attribution remain unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x88C4,0x88F6)` is byte-identical to `COM_23.P [0x88C4,0x88F6)` (50 bytes; SHA-256 `d54e992ecd6f6479635808286eda5c7d45686ae828fc70e084e0238774b01f34`), screened in `20261129-com23-88c4-luna6m-01`. The prior 43-start instruction-size scan included COM_24 and related register setup variants. Callers +0x0072 (absolute JSR) and +0x350A (BSR.W) were verified. Attempt `20261129-com24-88c4-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x8942,0x8958)` is byte-identical to COM_23.P and aliases `COM_22.P [0x9054,0x906A)` and `SRUN_A.P [0x4DE0,0x4DF6)` (22 bytes; SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`), screened in `20261129-com23-8942-luna6m-01`. Caller +0x00DC is absolute JSR `$FF8942`. Attempt `20261129-com24-8942-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x8958,0x8996)` is byte-identical to `COM_23.P [0x8958,0x8996)` (62 bytes; SHA-256 `35ce74ebe2b3d1e073765278cc15f57422bb16a74ecb6f72e0d559586ccbe597`), screened in `20261129-com23-8958-luna6m-01`. The prior scan included COM_24 and aligned signatures in SRUN_A/M/X. Caller +0x8942 is JSR(PC); the routine requests the Z80 bus and copies 0x2000 bytes into Word RAM. Attempt `20261129-com24-8958-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-29): `COM_24.P [0x8996,0x89C4)` is byte-identical to `COM_23.P [0x8996,0x89C4)` and aliases `COM_22.P [0x90A8,0x90D6)` and `SRUN_A.P [0x4E34,0x4E62)` (46 bytes; SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`), screened in `20261129-com23-8996-luna6m-01`. Caller +0x8960 is JSR(PC). Attempt `20261129-com24-8996-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x0102,0x0122)` is byte-identical to the previously screened handler in COM_10/11/12/13/14/20/21/22 at +0x0102 (32 bytes; SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`). Caller +0x0030 is BSR.W. The BIOS comparison found a common instruction prefix only, not source ownership. Attempt `20261129-com30-0102-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; preserve unresolved attribution.


Alias disposition (2026-11-29): `COM_30.P [0x0122,0x01EE)` is byte-identical to the screened COM_10/11/12/13/14/20/21 initializer at the same offset (204 bytes; SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`). Prior scanning found 26 exact COM bodies and 31 aligned signatures; caller +0x0040 is BSR.W; RTS +0x01EC. COM_22's operand variant is separate. Attempt `20261129-com30-0122-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; source ownership unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x0224,0x0242)` is byte-identical to screened COM_10/11/12/13/14/20/21/22 +0x0224 and `SRUN_A.P [0x053A,0x0558)` (30 bytes; SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`). Eight callers were verified; BEQ +0x0236 loops to +0x0230 and RTS +0x0240 ends the body. Attempt `20261129-com30-0224-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x157C,0x15AA)` is byte-identical to COM_10/11/12/13/14/20/21/22 +0x157C and `SRUN_A.P [0x1910,0x193E)` (46 bytes; SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`); prior scan found 33 copies including COM_30. Caller +0x0178 is BSR.W and RTS +0x15A8 ends the function. Attempt `20261129-com30-157c-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x15AA,0x15DE)` is byte-identical to the screened COM_10/11/12/13/14/20/21/22 dispatcher and `SRUN_A.P [0x193E,0x1972)` (52 bytes; SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`). Caller +0x0084, BEQ branch destinations, early RTS and terminal RTS were verified; prior scan covered 35 bodies/43 aligned signatures. Attempt `20261129-com30-15aa-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; supplier/authorship remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x2D12,0x2D1A)` is byte-identical to screened COM_10/11/12/13/14/20/21/22 +0x2D12 and `SRUN_A.P [0x405A,0x4062)` (8 bytes; SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`). Caller +0x000E is JSR(PC); `MOVE.L #$BD00,D0` returns at +0x2D18. Attempt `20261129-com30-2d12-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; source remains unattributed.


Alias disposition (2026-11-29): `COM_30.P [0x2E54,0x2E76)` is byte-identical to screened COM_10/11/12/13/14/20/21/22 +0x2E54 (34 bytes; SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`); prior scan found 31 exact COM bodies and 43 aligned signatures including COM_30. Caller +0x0112 is BSR.W; RTS +0x2E74 ends the function. Attempt `20261129-com30-2e54-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x2F7C,0x2F88)` is byte-identical to the screened 12-byte CD status-poll helper at COM_22.P +0x2F7C and COM_23/24.P +0x36C2 (SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). Callers +0x003C/+0x0050 are JSR(PC), +0x0170/+0x2DA2 are BSR.W; BEQ.B loops to +0x2F7C and RTS is +0x2F86. Attempt `20261129-com30-2f7c-luna6m-01` closed `DEDUP_SKIPPED` with zero parks, citing the prior 43-copy scan. Ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x325C,0x3296)` is byte-identical to screened `COM_20.P +0x325C` (58 bytes; SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`). Caller +0x3BC6 is BSR.W; the 18-instruction routine returns at +0x3294. Attempt `20261129-com30-325c-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; prior alias scan applies and ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x3784,0x3826)` is byte-identical to screened COM_20/21/22.P +0x3784 (162 bytes; SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`). Caller +0x008C is JSR(PC); internal BSR.W calls are +0x3804 to +0x3874 and +0x3818 to +0x3826; RTS exits +0x3796/+0x3824. Attempt `20261129-com30-3784-luna6m-01` closed `DEDUP_SKIPPED` with zero parks, citing the prior 34-copy scan. Ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x3826,0x386C)` is byte-identical to the screened table-walk helper in COM_20/21/22.P +0x3826 and SRUN_A.P [0x4B6E,0x4BB4) (70 bytes; SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`). Caller +0x3818 is BSR.W; BNE.W +0x3842 targets +0x384A, BSR.W +0x3846 targets +0x386C, and RTS is +0x386A. Attempt `20261129-com30-3826-luna6m-01` closed `DEDUP_SKIPPED` with zero parks, citing prior 35-copy evidence. Ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x386C,0x3874)` is byte-identical to screened COM_20/21/22.P +0x386C and SRUN_A.P [0x4BB4,0x4BBC) (8 bytes; SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`). Caller +0x3846 bytes `61 00 00 24` is BSR.W; instructions are MOVE.B D2,(A1,D3.W), MOVE.B D3,D2, and RTS +0x3872. Attempt `20261129-com30-386c-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x3874,0x39DA)` is byte-identical to screened COM_20.P +0x3874, SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA, and SRUN_X.P +0x332E (358 bytes; SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`). Caller +0x3804 is BSR.W; 107 instructions; no internal BSR/JSR; RTS exits +0x38B6/+0x3904/+0x39D8. Attempt `20261129-com30-3874-luna6m-01` closed `DEDUP_SKIPPED` with zero parks, citing prior 34-copy scan. Ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x3B40,0x3B7E)` is byte-identical to the screened initializer in COM_20/21/22.P +0x3B40 and SRUN_A.P [0x30A6,0x30E4) (62 bytes; SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). BSR.W callers are +0x00B6/+0x0102/+0x017C; BNE.B +0x3B4C targets +0x3B52; RTS +0x3B7C. Attempt `20261129-com30-3b40-luna6m-01` closed `DEDUP_SKIPPED` with zero parks. Ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x3B7E,0x3BE8)` is byte-identical to the screened COM_20/21/22 routine +0x3B7E (106 bytes; SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`). SRUN_A.P +0x30E4 is similar but not identical. Caller +0x0088 is JSR(PC); BNE +0x3B84, DBRA +0x3BC2, indirect JSR +0x3BB6, BSR.W +0x3BC6, RTS +0x3BE6. Attempt `20261129-com30-3b7e-luna6m-01` closed `DEDUP_SKIPPED` with zero parks. Ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x9004,0x9036)` is byte-identical to screened COM_20/21/22.P +0x9004 and SRUN_A.P [0x4D90,0x4DC2) (50 bytes; SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). Callers +0x0092/+0x00C6 are absolute JSR `$FF9004` mapped by base `$FF0000`; +0x2D74 is BSR.W; RTS +0x9034. Attempt `20261129-com30-9004-luna6m-01` closed `DEDUP_SKIPPED` with zero parks. Ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x9054,0x906A)` is byte-identical to the screened 22-byte trampoline in COM_20/21/22.P +0x9054 and SRUN_A.P [0x4DE0,0x4DF6) (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). Caller +0x0116 is JSR `$FF9054`, mapped to +0x9054 under base `$FF0000`; internal JSRs, LEA and tail JMP `$FFE000` verified. Attempt `20261129-com30-9054-luna6m-01` closed `DEDUP_SKIPPED` with zero parks. Ownership remains unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x906A,0x90A8)` is byte-identical to the screened COM_20/21/22 helper +0x906A (62 bytes; SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`). Caller +0x9054 is JSR(PC); internal JSR +0x9072 targets +0x90A8; BTST +0x9076/BNE +0x907E poll; RTS +0x90A6. SRUN_A/M/X occurrences are signature-only. Attempt `20261129-com30-906a-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership unresolved.


Alias disposition (2026-11-29): `COM_30.P [0x90A8,0x90D6)` is byte-identical to the screened reset helper at COM_20/21/22.P +0x90A8 and SRUN_A.P +0x4E34 (46 bytes; SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). Caller +0x9072 is JSR(PC); 17 instructions; RTS +0x90D4. Attempt `20261129-com30-90a8-luna6m-01` closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x0102,0x0122) is byte-identical to the screened COM_10/11/12/13/14/20/21/22 handler at +0x0102 (32 bytes; SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Caller +0x0030 is BSR.W; RTS +0x0120. Attempt 20261129-com31-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship and supplier remain unresolved.

Alias disposition (2026-11-29): COM_31.P [0x0122,0x01EE) is byte-identical to the screened 204-byte COM initializer in COM_10/11/12/13/14/20/21/30 (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). Caller +0x0040 is BSR.W; 31 instructions end in RTS +0x01EC. Attempt 20261129-com31-0122-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship and supplier remain unresolved.

Alias disposition (2026-11-29): COM_31.P [0x0224,0x0242) is byte-identical to the screened 30-byte status helper at COM_10/11/12/13/14/20/21/22/30.P +0x0224 and SRUN_A.P +0x053A (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). Eight callers were verified; RTS +0x0240. Attempt 20261129-com31-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x157C,0x15AA) is byte-identical to the screened 46-byte helper in COM_10/11/12/13/14/20/21/22/30.P +0x157C and SRUN_A.P [0x1910,0x193E) (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). Caller +0x0178 is BSR.W; RTS +0x15A8. Attempt 20261129-com31-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship and supplier remain unresolved.

Alias disposition (2026-11-29): COM_31.P [0x15AA,0x15DE) is byte-identical to the screened 52-byte dispatcher in COM_10/11/12/13/14/20/21/22/30.P +0x15AA and SRUN_A.P [0x193E,0x1972) (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). Caller +0x0084 is JSR(PC); the branch at +0x15B0 bypasses RTS +0x15B4; terminal RTS +0x15DC. Attempt 20261129-com31-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks; prior ownership uncertainty remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x2D12,0x2D1A) is byte-identical to the screened 8-byte constant helper at COM_10/11/12/13/14/20/21/22/30.P +0x2D12 and SRUN_A.P [0x405A,0x4062) (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). Caller +0x000E is JSR(PC); RTS +0x2D18. Attempt 20261129-com31-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x2E54,0x2E76) is byte-identical to the screened 34-byte COM setup routine at +0x2E54 (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Caller +0x0112 is BSR.W; five instructions end at RTS +0x2E74. Attempt 20261129-com31-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship and supplier remain unresolved.

Alias disposition (2026-11-29): COM_31.P [0x2F7C,0x2F88) is byte-identical to the screened 12-byte CD-status helper in COM_30.P +0x2F7C, COM_22.P +0x2F7C, and COM_23/24.P +0x36C2 (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). Four callers and RTS +0x2F86 were verified. Attempt 20261129-com31-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x325C,0x3296) is byte-identical to the screened 58-byte helper at COM_20/30.P +0x325C (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Caller +0x3BC6 is BSR.W; RTS +0x3294. Attempt 20261129-com31-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks; authorship remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x3784,0x3826) is byte-identical to the screened 162-byte dispatcher in COM_20/21/22.P +0x3784 (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). Caller +0x008C is JSR(PC); internal BSR.W calls +0x3804/+0x3818 target +0x3874/+0x3826; RTS exits +0x3796/+0x3824. Attempt 20261129-com31-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x3826,0x386C) is byte-identical to the screened 70-byte table-walk helper in COM_20/30.P +0x3826 and SRUN_A.P [0x4B6E,0x4BB4) (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc). Caller +0x3818 and RTS +0x386A were verified. Attempt 20261129-com31-3826-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x386C,0x3874) is byte-identical to the screened 8-byte indexed-byte helper in COM_10/20/21/22/30.P +0x386C and SRUN_A.P [0x4BB4,0x4BBC) (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). Caller +0x3846 and RTS +0x3872 were verified. Attempt 20261129-com31-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x3874,0x39DA) is byte-identical to the screened 358-byte dispatcher in COM_10/20/30.P +0x3874, SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA, and SRUN_X.P +0x332E (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). Caller +0x3804 and RTS exits +0x38B6/+0x3904/+0x39D8 were verified. Attempt 20261129-com31-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks; COM_10 ownership remains PARTIAL and unresolved.

Alias disposition (2026-11-29): COM_31.P [0x3B40,0x3B7E) is byte-identical to the screened 62-byte initializer in COM_10/20/30.P +0x3B40 and SRUN_A.P [0x30A6,0x30E4) (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Callers +0x00B6/+0x0102/+0x017C, branch +0x3B4C to +0x3B52, and RTS +0x3B7C were verified. Attempt 20261129-com31-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x3B7E,0x3BE8) is byte-identical to the screened 106-byte COM helper at +0x3B7E (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a). Caller +0x0088, BNE/DBRA paths, indirect JSR, BSR.W +0x3BC6 to +0x325C, and RTS +0x3BE6 were verified. SRUN_A.P +0x30E4 is only signature-similar, not byte-identical. Attempt 20261129-com31-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; COM_10 ownership remains PARTIAL and unresolved.

Alias disposition (2026-11-29): COM_31.P [0x9004,0x9036) is byte-identical to the screened 50-byte overlay handler in COM_20/30.P +0x9004 and SRUN_A.P [0x4D90,0x4DC2) (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). Callers +0x0092/+0x00C6 map absolute $FF9004 to file +0x9004 under overlay base $FF0000; +0x2D74 is BSR.W. RTS +0x9034 was verified. Attempt 20261129-com31-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x9054,0x906A) is byte-identical to the screened 22-byte wrapper in COM_20/30.P +0x9054 and SRUN_A.P [0x4DE0,0x4DF6) (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682). Caller +0x0116 is absolute JSR $FF9054 under overlay base $FF0000. The body invokes +0x906A and $FFE010, then jumps to $FFE000. Attempt 20261129-com31-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks; provenance remains unresolved.

Alias disposition (2026-11-29): COM_31.P [0x906A,0x90A8) is byte-identical to the screened 62-byte support helper in COM_20/30.P +0x906A (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011). Caller +0x9054, internal JSR +0x9072, BTST/BNE polling loop, and RTS +0x90A6 were verified. SRUN_A/M/X are signature-only; the prior 30-body/43-signature scan applies. Attempt 20261129-com31-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; COM_10 ownership remains PARTIAL and unresolved.

Alias disposition (2026-11-29): COM_31.P [0x90A8,0x90D6) is byte-identical to the screened 46-byte helper in COM_10/20/30.P +0x90A8 and SRUN_A.P [0x4E34,0x4E62) (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170). Caller +0x9072 and RTS +0x90D4 were verified. Attempt 20261129-com31-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_32.P [0x0102,0x0122) is byte-identical to the screened 32-byte COM handler at COM_10/31.P +0x0102 (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Caller +0x0030 is BSR.W; calls +0x3B40/+0x2E54 and RTS +0x0120 were verified. The prior survey found 30 exact COM bodies/40 aligned templates; no SRUN copy. Attempt 20261129-com32-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x0122,0x01EE) is byte-identical to the screened 204-byte common COM body at COM_10/30/31.P +0x0122 (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). Caller +0x0040 is BSR.W; the 31-instruction body ends in RTS +0x01EC. GPT-6 Luna medium helper and lead verified the body and COM_32 inventory identity. COM_22's distinct operand variant remains separate with its existing PARTIAL disposition. Attempt 20261129-com32-0122-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x0224,0x0242) is byte-identical to the screened 30-byte shared poll loop (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). It matches 31 COM overlays at +0x0224 and SRUN_A.P +0x053A, SRUN_X.P +0x0302 and SRUN_M.PRG +0x05F6. Caller +0x004C is JSR(PC), seven BSR.W callers were verified, BEQ +0x0236 loops to +0x0230 and RTS +0x0240 ends it. Attempt 20261129-com32-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x157C,0x15AA) is byte-identical to the screened 46-byte state-copy helper in COM_30/31.P +0x157C and SRUN_A.P [0x1910,0x193E) (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). Caller +0x0178 is BSR.W; DBRA +0x158E returns to +0x158C and RTS +0x15A8 ends the function. The prior 33-copy scan applies. Attempt 20261129-com32-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x15AA,0x15DE) is byte-identical to the screened 52-byte state dispatcher at COM_30/31.P +0x15AA and SRUN_A.P [0x193E,0x1972) (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 bypasses RTS +0x15B4; BEQ.B +0x15DA loops to +0x15BC; RTS +0x15DC terminates. Attempt 20261129-com32-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks. The COM_10 authorship result remains PARTIAL/unresolved; this copy adds no provenance.


Alias disposition (2026-11-29): COM_32.P [0x2D12,0x2D1A) is byte-identical to the screened eight-byte constant helper at COM_30/31.P +0x2D12 and SRUN_A.P [0x405A,0x4062) (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). Caller +0x000E is JSR(PC); MOVE.L #$BD00,D0 returns at RTS +0x2D18. Attempt 20261129-com32-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x2E54,0x2E76) is byte-identical to the screened 34-byte COM setup helper at COM_10/30/31.P +0x2E54 (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Caller +0x0112 is BSR.W; five instructions write $FFFD0E/$FFFD08 and $A12006, ending at RTS +0x2E74. Attempt 20261129-com32-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x2F7C,0x2F88) is byte-identical to the screened 12-byte CD-status polling helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa), matching COM_30/31.P +0x2F7C and previously screened COM/SRUN locations. JSR(PC) callers are +0x003C/+0x0050; BSR.W callers are +0x0170/+0x2DA2. BEQ.B +0x2F84 loops to +0x2F7C; RTS +0x2F86 ends the function. Attempt 20261129-com32-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x325C,0x3296) is byte-identical to the screened 58-byte routine at COM_20/30/31.P +0x325C (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Caller +0x3BC6 is BSR.W; the 18-instruction body ends at RTS +0x3294. Attempt 20261129-com32-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x3784,0x3826) is byte-identical to the screened 162-byte dispatcher in COM_20/21/22/30/31.P +0x3784 (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). Caller +0x008C is JSR(PC); internal BSR.W calls +0x3804/+0x3818 target +0x3874/+0x3826; RTS exits +0x3796/+0x3824. Attempt 20261129-com32-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x3826,0x386C) is byte-identical to the screened 70-byte table-walk helper in COM_20/30/31.P +0x3826 and SRUN_A.P [0x4B6E,0x4BB4) (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc). Caller +0x3818 is BSR.W; BNE.W +0x3842 targets +0x384A; BSR.W +0x3846 targets +0x386C; RTS +0x386A. Attempt 20261129-com32-3826-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x386C,0x3874) is byte-identical to the screened eight-byte indexed-byte helper in COM_10/20/30/31.P +0x386C and SRUN_A.P [0x4BB4,0x4BBC) (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). Caller +0x3846 is BSR.W; instructions are MOVE.B D2,(A1,D3.W), MOVE.B D3,D2 and RTS +0x3872. Attempt 20261129-com32-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x3874,0x39DA) is byte-identical to the screened 358-byte dispatcher in COM_10/20/30/31.P +0x3874, SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). Caller +0x3804 is BSR.W; 107 instructions, no internal BSR/JSR; RTS exits +0x38B6/+0x3904/+0x39D8. Attempt 20261129-com32-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks. COM_10 ownership remains PARTIAL/unresolved; this alias adds no provenance.


Alias disposition (2026-11-29): COM_32.P [0x3B40,0x3B7E) is byte-identical to the screened 62-byte initializer in COM_10/20/30/31.P +0x3B40 and SRUN_A.P [0x30A6,0x30E4) (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Callers +0x00B6/+0x0102/+0x017C are BSR.W; BNE.B +0x3B4C targets +0x3B52; RTS +0x3B7C. Attempt 20261129-com32-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x3B7E,0x3BE8) is byte-identical to the screened 106-byte routine in COM_10/20/21/22/30/31.P +0x3B7E (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a). SRUN_A.P +0x30E4 is similar but not byte-identical. Caller +0x0088 is JSR(PC); branches, DBRA loop, indirect call, BSR.W and RTS paths were verified. Attempt 20261129-com32-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; COM_10 ownership remains PARTIAL/unresolved.


Alias disposition (2026-11-29): COM_32.P [0x9004,0x9036) is byte-identical to the screened 50-byte helper in COM_30/31.P +0x9004 and SRUN_A.P [0x4D90,0x4DC2) (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). Callers +0x0092/+0x00C6 are absolute JSRs to 0xFF9004 mapped to +0x9004 under overlay base 0xFF0000; +0x2D74 is BSR.W; RTS is +0x9034. Attempt 20261129-com32-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; it adds no supplier attribution.


Alias disposition (2026-11-29): COM_32.P [0x9054,0x906A) is byte-identical to the screened 22-byte trampoline in COM_20/21/22/30/31.P +0x9054 and SRUN_A.P [0x4DE0,0x4DF6) (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682). Caller +0x0116 is absolute JSR 0xFF9054 mapped to +0x9054 under overlay base 0xFF0000; body calls +0x906A and 0xFFE010, loads 0xA00008 into A2 and jumps to 0xFFE000. Attempt 20261129-com32-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks and no new supplier attribution.


Alias disposition (2026-11-29): COM_32.P [0x906A,0x90A8) is byte-identical to the screened 62-byte COM polling/copy helper in COM_20/21/22/30/31.P +0x906A (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011). Caller +0x9054 is JSR(PC); internal JSR +0x9072, 0xA11100 polling loop, byte-copy loops and RTS +0x90A6 were verified. SRUN_A/M/X are signature-only, not exact copies. Attempt 20261129-com32-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; COM_10 ownership remains unresolved.


Alias disposition (2026-11-29): COM_32.P [0x90A8,0x90D6) is byte-identical to the screened 46-byte Z80 reset helper in COM_10/20/21/22/30/31.P +0x90A8 and SRUN_A.P [0x4E34,0x4E62) (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170). Caller +0x9072 is JSR(PC); it writes 0 and then 0x0100 to 0xA11200 with 14 NOPs between, and returns at +0x90D4. Attempt 20261129-com32-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; this adds no supplier attribution.


Alias disposition (2026-11-29): COM_33.P [0x0102,0x0122) is byte-identical to the screened 32-byte startup handler in COM_10/11/12/13/14/20/21/22/30/31.P +0x0102 (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Caller +0x0030 is BSR.W; body calls +0x3B40 and +0x2E54 and returns at +0x0120. Attempt 20261129-com33-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; current alias adds no source attribution.


Alias disposition (2026-11-29): COM_33.P [0x0122,0x01EE) is byte-identical to the screened 204-byte COM initializer in COM_10/11/12/13/14/20/21/30/31.P +0x0122 (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). Caller +0x0040 is BSR.W; DBRA +0x01BC loops to +0x01BA; RTS +0x01EC. COM_22 retains its separately documented operand variant. Attempt 20261129-com33-0122-luna6m-01 closed DEDUP_SKIPPED with zero parks; no supplier attribution was added.


Alias disposition (2026-11-29): COM_33.P [0x0224,0x0242) is byte-identical to the screened 30-byte polling helper in COM_10/11/12/13/14/20/21/22/30/31.P +0x0224 and SRUN_A.P +0x053A (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). Eight callers are verified; BEQ +0x0236 loops to +0x0230 and RTS is +0x0240. Attempt 20261129-com33-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new ownership evidence.


Alias disposition (2026-11-29): COM_33.P [0x157C,0x15AA) is byte-identical to the screened 46-byte state-copy helper in COM_10/11/12/13/14/20/21/22/30/31.P +0x157C and SRUN_A.P [0x1910,0x193E) (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). Caller +0x0178 is BSR.W; nine instructions include a ten-longword copy, DBRA +0x158E to +0x158C and RTS +0x15A8. Attempt 20261129-com33-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks and no new attribution.


Alias disposition (2026-11-29): COM_33.P [0x15AA,0x15DE) is byte-identical to the screened 52-byte state dispatcher in COM_10/11/12/13/14/20/21/22/30/31.P +0x15AA and SRUN_A.P [0x193E,0x1972) (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). Caller +0x0084 is JSR(PC); BEQ.W bypass and BEQ.B polling branch were verified along with table dispatch via +0x15DE and RTS +0x15DC. Attempt 20261129-com33-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_33.P [0x2D12,0x2D1A) is byte-identical to the screened eight-byte constant helper in COM_10/11/12/13/14/20/21/22/30/31.P +0x2D12 and SRUN_A.P [0x405A,0x4062) (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). Caller +0x000E is JSR(PC); body is MOVE.L #0xBD00,D0 and RTS +0x2D18. Attempt 20261129-com33-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; no supplier attribution was added.


Alias disposition (2026-11-29): COM_33.P [0x2E54,0x2E76) is byte-identical to the screened 34-byte COM setup helper in COM_10/11/12/13/14/20/21/22/30/31/32.P +0x2E54 (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Caller +0x0112 is BSR.W; five instructions terminate at RTS +0x2E74. Attempt 20261129-com33-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks and no new attribution.


Alias disposition (2026-11-29): COM_33.P [0x2F7C,0x2F88) is byte-identical to the screened 12-byte polling helper in COM_31/32.P +0x2F7C and SRUN_A.P [0x42C4,0x42D0) (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). Four callers were confirmed; BTST.B #0,0xA12003 and the BEQ loop end at RTS +0x2F86. Attempt 20261129-com33-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new attribution.


Alias disposition (2026-11-29): COM_33.P [0x325C,0x3296) is byte-identical to the screened 58-byte seed-mix helper in COM_31/32.P +0x325C and SRUN_A.P [0x45A4,0x45DE) (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Caller +0x3BC6 is BSR.W; RTS is +0x3294. Attempt 20261129-com33-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks. Supplier ownership remains unresolved; no new provenance was found.


Alias disposition (2026-11-29): COM_33.P [0x3784,0x3826) is byte-identical to the screened 162-byte COM body at +0x3784 and earlier exact SRUN_A.P +0x4ACC, SRUN_M.PRG +0x60DA, SRUN_X.P +0x323E locations (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). Caller +0x008C is JSR(PC); RTS exits +0x3796/+0x3824. Attempt 20261129-com33-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; supplier attribution remains unresolved.


Alias disposition (2026-11-29): COM_33.P [0x3826,0x386C) is byte-identical to the screened 70-byte helper in COM_30/31/32.P +0x3826 and SRUN_A.P [0x4B6E,0x4BB4) (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc). Caller +0x3818 is BSR.W; internal call +0x3846 targets the next helper; RTS is +0x386A. Attempt 20261129-com33-3826-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new attribution.


Alias disposition (2026-11-29): COM_33.P [0x386C,0x3874) is byte-identical to the screened eight-byte byte-copy helper in COM_10/20/30/31/32.P +0x386C and SRUN_A.P [0x4BB4,0x4BBC) (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). Caller +0x3846 is BSR.W; RTS is +0x3872. Attempt 20261129-com33-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new attribution.


Alias disposition (2026-11-29): COM_33.P [0x3874,0x39DA) is byte-identical to the screened 358-byte routine in COM overlays and SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA, SRUN_X.P +0x332E (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). Caller +0x3804 is BSR.W; RTS exits +0x38B6/+0x3904/+0x39D8. Attempt 20261129-com33-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new provenance.


Alias disposition (2026-11-29): COM_33.P [0x3B40,0x3B7E) is byte-identical to the screened 62-byte COM initializer and SRUN_A.P [0x30A6,0x30E4) (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Three callers were verified; BNE.B +0x3B4C targets +0x3B52 and RTS is +0x3B7C. Attempt 20261129-com33-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new provenance.


Alias disposition (2026-11-29): COM_33.P [0x3B7E,0x3BE8) is byte-identical to the screened 106-byte COM routine at +0x3B7E (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a); SRUN_A.P +0x30E4 is similar but not exact. Caller +0x0088 is JSR(PC); loop, indirect JSR, BSR.W to +0x325C and RTS +0x3BE6 were verified. Attempt 20261129-com33-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new attribution.


Alias disposition (2026-11-29): COM_33.P [0x9004,0x9036) is byte-identical to the screened 50-byte COM helper and SRUN_A.P [0x4D90,0x4DC2) (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). Absolute callers +0x0092/+0x00C6 map to file +0x9004 under overlay base 0xFF0000; +0x2D74 is BSR.W. Attempt 20261129-com33-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new attribution.


Alias disposition (2026-11-29): COM_33.P [0x9054,0x906A) is byte-identical to the screened 22-byte COM trampoline and SRUN_A.P [0x4DE0,0x4DF6) (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682). Caller +0x0116 absolute JSR 0xFF9054 maps to file +0x9054 under base 0xFF0000; transfer targets +0x906A/0xFFE010/0xFFE000 were confirmed. Attempt 20261129-com33-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new attribution.


Alias disposition (2026-11-29): COM_33.P [0x906A,0x90A8) is byte-identical to the screened 62-byte COM Z80 loader helper (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011); SRUN_A/M/X are signature-only. Caller +0x9054, internal call +0x9072, bus poll, copy loops and RTS +0x90A6 were verified. Attempt 20261129-com33-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_33.P [0x90A8,0x90D6) is byte-identical to the screened 46-byte Z80 reset helper in COM overlays and SRUN_A.P [0x4E34,0x4E62) (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170). Caller +0x9072 is JSR(PC); reset writes, NOP delay and RTS +0x90D4 were verified. Attempt 20261129-com33-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new provenance.


Alias disposition (2026-11-29): COM_34.P [0x0102,0x0122) is byte-identical to the screened 32-byte COM startup handler (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Caller +0x0030 is BSR.W; internal calls +0x3B40/+0x2E54 and RTS +0x0120 were confirmed. Attempt 20261129-com34-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; no new provenance.


Alias disposition (2026-11-29): COM_34.P [0x0122,0x01EE) is byte-identical to the COM_22 operand variant (SHA-256 41f10cbfdd3fb55d9f031793e598dee00d9e7e9f6df83756c33f005d83552897), and the earlier 46-input scan already identified the COM_34 copy. The one-byte address operand difference from the common COM initializer remains unresolved; attempt 20261129-com34-0122-luna6m-01 closed DEDUP_SKIPPED with no helper dispatch and zero parks.


Alias disposition (2026-11-29): COM_34.P [0x0224,0x0242) is byte-identical to the 30-byte poll helper in COM_30/31/32/33.P +0x0224 and SRUN_A.P +0x053A (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). Eight callers, BEQ loop and RTS +0x0240 were verified; the earlier 34-location scan already covers this body. Attempt 20261129-com34-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved and no new attribution was found.


Alias disposition (2026-11-29): COM_34.P [0x157C,0x15AA) is byte-identical to the 46-byte helper in COM_30/31/33.P +0x157C and SRUN_A.P [0x1910,0x193E) (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). Caller +0x0178 is BSR.W; DBRA loop and RTS +0x15A8 were verified. The earlier 33-body scan applies. Attempt 20261129-com34-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved and no new attribution was found.


Alias disposition (2026-11-29): COM_34.P [0x15AA,0x15DE) is byte-identical to the 52-byte dispatcher in COM_10/11/12/13/14.P +0x15AA and SRUN_A.P [0x193E,0x1972) (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). Caller +0x0084, both RTS paths and COM_34 inventory identity were verified; the prior 46-input scan found 35 exact bodies and 43 aligned signatures. Attempt 20261129-com34-15aa-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x2D12,0x2D1A) is byte-identical to the 8-byte constant-return helper in COM_10/11/12/13/14/20/21/22.P +0x2D12 and SRUN_A.P [0x405A,0x4062) (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). Caller +0x000E, MOVE.L #0xBD00,D0 and RTS +0x2D18 were confirmed; the prior 46-input scan found 35 copies. Attempt 20261129-com34-2d12-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; supplier/authorship remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x2E54,0x2E76) is byte-identical to the 34-byte COM setup helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). The existing cross-image scan found 31 exact COM bodies and 43 aligned five-instruction signatures in 46 verified inputs; SRUN_A/M/X contain signature variants with different immediates. Caller +0x0112, hardware writes and RTS +0x2E74 were verified. Attempt 20261129-com34-2e54-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x2F7C,0x2F88) is byte-identical to the 12-byte VBlank polling helper in COM_10/11/12/13/14/20/21/22/30/31/32/33.P +0x2F7C and SRUN_A.P [0x42C4,0x42D0) (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). Four callers, BTST/BEQ loop and RTS +0x2F86 were confirmed; the prior scan found 43 copies. Attempt 20261129-com34-2f7c-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x325C,0x3296) is byte-identical to the 58-byte seed-mix helper in the screened COM overlays and SRUN_A.P [0x45A4,0x45DE) (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Caller +0x3BC6, 18 instructions and RTS +0x3294 were confirmed; earlier screens found 35 exact bodies. Attempt 20261129-com34-325c-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; supplier/authorship remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x3784,0x3826) is byte-identical to the 162-byte state-dispatch routine in screened COM overlays and SRUN_A/M/X (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417833f967d503032bb420d136). Caller +0x008C, the 37-instruction body, internal BSRs, DBRA loop and RTS exits were confirmed; prior scans found 34 exact bodies and aligned signatures. Attempt 20261129-com34-3784-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x3826,0x386C) is byte-identical to the 70-byte table-walk helper in screened COM overlays and SRUN_A.P [0x4B6E,0x4BB4) (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc). Caller +0x3818, branch, nested BSR.W and RTS +0x386A were confirmed; previous screens found 35 copies. Attempt 20261129-com34-3826-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x386C,0x3874) is byte-identical to the 8-byte indexed-byte-copy helper in screened COM overlays and SRUN_A.P [0x4BB4,0x4BBC) (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). Caller +0x3846, MOVE.B operations and RTS +0x3872 were verified; prior scans found 43 exact copies/45 templates. Attempt 20261129-com34-386c-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x3874,0x39DA) is byte-identical to the 358-byte shared dispatcher in screened COM overlays, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). Caller +0x3804, 107 instructions, three RTS exits and no internal calls were verified; previous scans found 34 exact bodies/signatures. Attempt 20261129-com34-3874-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; authorship/supplier remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x3B40,0x3B7E) is byte-identical to the 62-byte state initializer in screened COM overlays and SRUN_A.P [0x30A6,0x30E4) (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Callers +0x00B6/+0x0102/+0x017C, BNE.B +0x3B4C and RTS +0x3B7C were confirmed; the prior scan found 34 exact bodies and 35 signatures. Attempt 20261129-com34-3b40-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x3B7E,0x3BE8) is byte-identical to the 106-byte dispatcher in screened COM overlays (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a); SRUN_A.P +0x30E4 is similar but not exact. Caller +0x0088, branches, DBRA loop, indirect JSR, BSR.W and RTS +0x3BE6 were verified. Prior scans found 30 exact COM bodies/34 signatures. Attempt 20261129-com34-3b7e-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; source attribution remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x9004,0x9036) is byte-identical to the 50-byte screened COM setup helper and SRUN_A.P [0x4D90,0x4DC2) (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). Absolute callers +0x0092/+0x00C6 map from 0xFF9004 to file +0x9004 under overlay base 0xFF0000; BSR.W caller +0x2D74 and RTS +0x9034 were verified. Prior screens found 35 exact bodies across 46 executable candidates. Attempt 20261129-com34-9004-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x9054,0x906A) is byte-identical to the 22-byte screened load trampoline (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682), also present in COM_20/30/31/32.P and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x0116 is absolute JSR 0xFF9054 mapped to file +0x9054 under overlay base 0xFF0000; the body calls +0x906A, calls 0xFFE010, loads 0xA00008 into A2 and tail-jumps to 0xFFE000. Attempt 20261129-com34-9054-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x906A,0x90A8) is byte-identical to the 62-byte screened Z80 loader (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011), also present in COM_10/20/30/31/32.P. Caller +0x9054 is JSR(PC) to +0x906A; the body polls the Z80 bus, copies loader data and returns at +0x90A6. Attempt 20261129-com34-906a-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_34.P [0x90A8,0x90D6) is byte-identical to the 46-byte screened Z80 reset helper (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170), also present in COM_10/20/30/31/32.P and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072 is JSR(PC) to +0x90A8; reset writes, NOP delay and RTS +0x90D4 were confirmed. Attempt 20261129-com34-90a8-luna6m-01 closed DEDUP_SKIPPED without helper dispatch or a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x0102,0x0122) exactly matches the 32-byte screened COM handler (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90), also present in COM_10/11/12/13/14/20/21/22/30/31/32/33.P. Caller +0x0030 is BSR.W; the body calls +0x3B40/+0x2E54 and returns at +0x0120. Prior BIOS comparison found only a five-byte prefix overlap; it does not establish Sega BIOS provenance. Attempt 20261129-com35-0102-luna6m-01 closed DEDUP_SKIPPED without a park; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x0122,0x01EE) is byte-identical to the 204-byte screened initializer in COM_31.P/COM_10.P (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). Caller +0x0040 is BSR.W; the 31-instruction body has DBRA +0x01BC -> +0x01BA and RTS +0x01EC. Prior cross-image scan covered 26 exact bodies/31 aligned signatures; COM_22's operand variant is distinct. Attempt 20261129-com35-0122-luna6m-01 used GPT-6 Luna medium and closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x0224,0x0242) exactly matches the 30-byte screened status-poll helper (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12), matching prior COM aliases and the 34-location cross-overlay scan. Caller +0x004C is JSR(PC); seven BSR.W callers are +0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2. BEQ loop and RTS +0x0240 were verified. GPT-6 Luna medium attempt 20261129-com35-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x157C,0x15AA) exactly matches the 46-byte screened state-copy helper (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31), present in COM_10/30/31/33/34.P and SRUN_A.P [0x1910,0x193E). Caller +0x0178 is BSR.W; nine instructions include DBRA +0x158E -> +0x158C and RTS +0x15A8. GPT-6 Luna medium attempt 20261129-com35-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x15AA,0x15DE) exactly matches the 52-byte event dispatcher (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c) in COM_10/30/31/33/34.P and SRUN_A.P [0x193E,0x1972). Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 -> +0x15B6 bypasses RTS +0x15B4, JSR(A0) at +0x15D2 dispatches indirectly, BEQ.B +0x15DA -> +0x15BC loops, and RTS +0x15DC exits. Attempt 20261129-com35-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks; COM_10 source provenance remains partial.


Alias disposition (2026-11-29): COM_35.P [0x2D12,0x2D1A) exactly matches the eight-byte screened constant helper (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e), including SRUN_A.P [0x405A,0x4062). Caller +0x000E is JSR(PC); body MOVE.L #$BD00,D0; RTS +0x2D18. GPT-6 Luna medium attempt 20261129-com35-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x2E54,0x2E76) exactly matches the 34-byte screened COM helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Caller +0x0112 is BSR.W; five instructions write $FF030A/$FF0242 to $FFFD0E/$FFFD08, then $FF030A to $A12006, and RTS +0x2E74. SRUN_A/M/X have different immediate operands. GPT-6 Luna medium attempt 20261129-com35-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x2F7C,0x2F88) exactly matches the 12-byte screened VBlank poll helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa), including SRUN_A.P [0x42C4,0x42D0). Callers +0x003C/+0x0050 are JSR(PC); +0x0170/+0x2DA2 are BSR.W. BTST.B #0,$A12003; BEQ.B back to +0x2F7C; RTS +0x2F86. GPT-6 Luna medium attempt 20261129-com35-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x325C,0x3296) exactly matches the 58-byte seed-mix helper (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b), including SRUN_A.P [0x45A4,0x45DE). Caller +0x3BC6 is BSR.W; eighteen instructions mix/fallback-seed $FFC418 and RTS +0x3294. GPT-6 Luna medium attempt 20261129-com35-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x3784,0x3826) exactly matches the 162-byte screened state dispatcher (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136), matching COM_10/30/31/33/34.P. Caller +0x008C is JSR(PC); branch/DBRA flow, BSR targets +0x3874/+0x3826 and RTS exits +0x3796/+0x3824 were verified. GPT-6 Luna medium attempt 20261129-com35-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x3826,0x386C) exactly matches the 70-byte screened table-walk helper (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc), including SRUN_A.P [0x4B6E,0x4BB4). Caller +0x3818 is BSR.W; BNE.W, nested BSR, two DBRA loops and RTS +0x386A were verified. GPT-6 Luna medium attempt 20261129-com35-3826-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x386C,0x3874) exactly matches the eight-byte indexed-copy helper (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b), including SRUN_A.P [0x4BB4,0x4BBC). Caller +0x3846 is BSR.W; body MOVE.B D2,(A1,D3.W); MOVE.B D3,D2; RTS +0x3872. Prior scan found 43 exact copies/45 templates. GPT-6 Luna medium attempt 20261129-com35-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.


Alias disposition (2026-11-29): COM_35.P [0x3874,0x39DA) exactly matches the 358-byte COM dispatcher (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370), also found in SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E. Caller +0x3804 is BSR.W; 107 instructions contain no internal BSR/JSR and exit via RTS +0x38B6/+0x3904/+0x39D8. Attempt 20261129-com35-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks; COM_10 provenance remains partial.


Alias disposition (2026-11-29): COM_35.P [0x3B40,0x3B7E) exactly matches the 62-byte screened memory initializer (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121), including SRUN_A.P [0x30A6,0x30E4). Callers +0x00B6/+0x0102/+0x017C are BSR.W; BNE.B +0x3B4C -> +0x3B52, DBRA loops and RTS +0x3B7C were checked. GPT-6 Luna medium attempt 20261129-com35-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_35.P [0x3B7E,0x3BE8) exactly matches the 106-byte screened COM handler (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a), also present in COM_10/30/31/33/34.P. Caller +0x0088 is JSR(PC); BNE/DBRA loops, indirect JSR, BSR.W to +0x325C and RTS +0x3BE6 were verified. SRUN_A.P +0x30E4 is similar but not identical. GPT-6 Luna medium attempt 20261129-com35-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_35.P [0x9004,0x9036) exactly matches the 50-byte screened COM setup helper (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88), also present in COM_30/31/33/34.P. Absolute JSR callers +0x0092/+0x00C6 map $FF9004 to file +0x9004; +0x2D74 calls it by BSR.W. RTS +0x9034 ends the eight-instruction range. GPT-6 Luna medium attempt 20261129-com35-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_35.P [0x9054,0x906A) exactly matches the 22-byte screened load trampoline (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682), also present in COM_30/31/33/34.P and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x0116 is absolute JSR $FF9054; its body calls +0x906A and two ROM services before transferring control. GPT-6 Luna medium attempt 20261129-com35-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_35.P [0x906A,0x90A8) exactly matches the 62-byte screened Z80 loader (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011), also present in COM_10/30/31/33/34.P. Caller +0x9054 calls by JSR(PC); the loader calls +0x90A8, polls the Z80 bus, copies data in two loops and returns at +0x90A6. GPT-6 Luna medium attempt 20261129-com35-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_35.P [0x90A8,0x90D6) exactly matches the 46-byte screened Z80 reset helper (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170), also present in COM_30/31/32/33/34.P and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072 is JSR(PC); the routine writes 0 and $0100 to $A11200 with a 14-NOP delay, then returns. GPT-6 Luna medium attempt 20261129-com35-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x0102,0x0122) exactly matches the 32-byte screened startup handler (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90), also present in COM_10/11/12/13/14/20/21/22/30/31/32/33/34.P. Caller +0x0030 is BSR.W; the body calls +0x3B40, +0x2E54 and $FF9054, restores SR and returns. GPT-6 Luna medium attempt 20261129-com40-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x0122,0x01EE) exactly matches the common 204-byte COM setup body (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903), present in COM_10/30; COM_22/34 are a distinct operand variant at +0x0141. Caller, instruction count and RTS boundary were verified. GPT-6 Luna medium attempt 20261129-com40-0122-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x0224,0x0242) exactly matches the 30-byte screened polling helper (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12), including SRUN_A. Eight callers were verified; the body waits on $FFC3F4 and returns at +0x0240. GPT-6 Luna medium attempt 20261129-com40-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x157C,0x15AA) exactly matches the 46-byte screened state-copy helper (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31), including SRUN_A.P [0x1910,0x193E). Caller +0x0178 is BSR.W; ten longwords are copied and state fields cleared before RTS +0x15A8. GPT-6 Luna medium attempt 20261129-com40-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x15AA,0x15DE) exactly matches the 52-byte screened state dispatcher (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c), including SRUN_A.P [0x193E,0x1972). Caller +0x0084 is JSR(PC); branch paths and indirect table dispatch were verified. GPT-6 Luna medium attempt 20261129-com40-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x2D12,0x2D1A) exactly matches the eight-byte screened constant helper (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e), including SRUN_A.P [0x405A,0x4062). Caller +0x000E is JSR(PC); it loads $BD00 into D0 and returns. GPT-6 Luna medium attempt 20261129-com40-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x2E54,0x2E76) exactly matches the 34-byte screened COM setup helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Caller +0x0112 is BSR.W; register writes and RTS +0x2E74 were verified. SRUN_A/M/X carry immediate variants only. GPT-6 Luna medium attempt 20261129-com40-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x2F7C,0x2F88) exactly matches the 12-byte screened VBlank poll helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa), including SRUN_A.P [0x42C4,0x42D0). Four callers and the $A12003 polling loop were checked. GPT-6 Luna medium attempt 20261129-com40-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x325C,0x3296) exactly matches the 58-byte screened seed-mix helper (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b), including SRUN_A.P [0x45A4,0x45DE). Caller +0x3BC6 is BSR.W; state mixing and RTS +0x3294 were verified. GPT-6 Luna medium attempt 20261129-com40-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x3784,0x3826) exactly matches the 162-byte screened state dispatcher (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). Caller +0x008C is JSR(PC); internal calls, loop and two RTS exits were verified. GPT-6 Luna medium attempt 20261129-com40-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x3826,0x386C) exactly matches the 70-byte screened table-walk helper (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc), including SRUN_A.P [0x4B6E,0x4BB4). Caller +0x3818, branch/DBRA loops, nested BSR and RTS were verified. GPT-6 Luna medium attempt 20261129-com40-3826-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x386C,0x3874) exactly matches the eight-byte screened indexed-copy helper (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). Caller +0x3846 is BSR.W; indexed copy, D2 update and RTS +0x3872 were verified. GPT-6 Luna medium attempt 20261129-com40-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x3874,0x39DA) exactly matches the 358-byte screened dispatcher (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370), including COM_34/35 and SRUN_A/M/X aliases. Caller +0x3804, 107 instructions, absence of internal calls, RTS exits and inventory were verified. GPT-6 Luna medium attempt 20261129-com40-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x3B40,0x3B7E) exactly matches the 62-byte screened initializer (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121), including COM_10/20/30/31/33/34/35 and SRUN_A.P [0x30A6,0x30E4). Three BSR.W callers, branch/DBRA loops, RTS +0x3B7C and inventory were verified. GPT-6 Luna medium attempt 20261129-com40-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x3B7E,0x3BE8) exactly matches the 106-byte screened COM handler (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a), including COM_10/20/30/31/33/34/35. SRUN_A.P +0x30E4 is similar but not identical. Caller +0x88, branch/loop paths, indirect JSR, internal BSR.W and RTS +0x3BE6 were verified. GPT-6 Luna medium attempt 20261129-com40-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x9004,0x9036) exactly matches the 50-byte screened state helper (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88), including COM_30/31/33/34/35 and SRUN_A.P [0x4D90,0x4DC2). Absolute JSR callers map through overlay base $FF0000; BSR.W caller +0x2D74, eight instructions and RTS +0x9034 were verified. GPT-6 Luna medium attempt 20261129-com40-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x9054,0x906A) exactly matches the 22-byte screened load trampoline (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682), including COM_30/31/33/34/35 and SRUN_A.P [0x4DE0,0x4DF6). Absolute caller +0x116 maps $FF9054 through overlay base $FF0000; all four instructions and inventory were verified. GPT-6 Luna medium attempt 20261129-com40-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x906A,0x90A8) exactly matches the 62-byte screened loader (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011), including COM_10/20/30/31/32/33/34/35. Caller +0x9054, internal JSR, poll/copy loops, RTS +0x90A6 and inventory were verified. GPT-6 Luna medium attempt 20261129-com40-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_40.P [0x90A8,0x90D6) exactly matches the 46-byte screened reset helper (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170), including COM_10/20/30/31/32/33/34/35 and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072, $A11200 writes, fourteen-NOP delay, RTS +0x90D4 and inventory were verified. GPT-6 Luna medium attempt 20261129-com40-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x0102,0x0122) exactly matches the 32-byte screened startup handler (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90), including COM_10/11/12/13/14/20/21/22/30/31/32/33/34/35/40. Caller +0x0030, internal calls, SR restoration, $FFC3D2 write, RTS +0x0120 and inventory were verified. GPT-6 Luna medium attempt 20261129-com41-0102-luna6m-01 closed DEDUP_SKIPPED with zero parks; no ownership/source evidence changed.

Alias disposition (2026-11-29): COM_41.P [0x0122,0x01EE) exactly matches the 204-byte COM_10/30/40 body (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903), not the separate COM_22/34 operand variant. Caller +0x0040 and RTS +0x01EC were verified. GPT-6 Luna medium attempt 20261129-com41-0122-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x0224,0x0242) exactly matches the 30-byte screened polling helper (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12), including COM_30/31/33/34/40 and SRUN_A.P +0x053A. Eight callers, branch loop, RTS +0x0240 and inventory were verified. GPT-6 Luna medium attempt 20261129-com41-0224-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x157C,0x15AA) exactly matches the 46-byte screened state-copy helper (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31), including COM_30/31/33/34/40 and SRUN_A.P [0x1910,0x193E). Caller +0x0178, copy loop, state writes, DBRA and RTS +0x15A8 were verified. GPT-6 Luna medium attempt 20261129-com41-157c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x15AA,0x15DE) exactly matches the 52-byte screened dispatcher (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c), including COM_30/31/33/34/40 and SRUN_A.P [0x193E,0x1972). Caller +0x0084, branch exits, indexed table boundary and RTS were verified. GPT-6 Luna medium attempt 20261129-com41-15aa-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x2D12,0x2D1A) exactly matches the eight-byte screened constant helper (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e), including prior COM aliases and SRUN_A.P [0x405A,0x4062). Caller +0x000E, returned $BD00 value and RTS +0x2D18 were verified. GPT-6 Luna medium attempt 20261129-com41-2d12-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x2E54,0x2E76) exactly matches the 34-byte screened COM helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909), including COM_10/30/33/34/40. Caller +0x0112, hardware writes and RTS +0x2E74 were verified; SRUN_A/M/X are immediate variants. GPT-6 Luna medium attempt 20261129-com41-2e54-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x2F7C,0x2F88) exactly matches the 12-byte screened polling helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa), including COM_10/30/33/34/40 and SRUN_A.P [0x42C4,0x42D0). Callers, loop, RTS +0x2F86 and inventory were verified. GPT-6 Luna medium attempt 20261129-com41-2f7c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x325C,0x3296) exactly matches the 58-byte screened seed-mix helper (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b), including COM_40 and COM_33/34/35, plus SRUN_A.P [0x45A4,0x45DE). Caller +0x3BC6, seed/state flow and RTS +0x3294 were verified. GPT-6 Luna medium attempt 20261129-com41-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x3784,0x3826) exactly matches the 162-byte screened state dispatcher (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136), including COM_34/35/40. Caller +0x008C, branch/DBRA flow, internal calls and both RTS exits were verified. GPT-6 Luna medium attempt 20261129-com41-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x3826,0x386C) exactly matches the 70-byte screened table-walk helper (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc), including COM_33/34/40. Caller +0x3818, nested BSR.W, branch/DBRA loops and RTS +0x386A were verified. GPT-6 Luna medium attempt 20261129-com41-3826-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x386C,0x3874) exactly matches the eight-byte screened indexed-copy helper (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b), including COM_34/40. Caller +0x3846, copy instructions and RTS +0x3872 were verified. GPT-6 Luna medium attempt 20261129-com41-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x3874,0x39DA) exactly matches the 358-byte screened dispatcher (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370), including COM_34/35/40 and prior SRUN_A/M/X aliases. Caller +0x3804, no internal calls, 107 instructions and RTS exits +0x38B6/+0x3904/+0x39D8 were verified. GPT-6 Luna medium attempt 20261129-com41-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x3B40,0x3B7E) exactly matches the 62-byte screened state initializer (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121), including COM_10/20/30/31/33/34/35/40 and SRUN_A.P [0x30A6,0x30E4). Three callers, loop paths and RTS +0x3B7C were verified. GPT-6 Luna medium attempt 20261129-com41-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x3B7E,0x3BE8) exactly matches the 106-byte screened COM handler (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a), including COM_10/20/30/31/33/34/35/40. SRUN_A.P [0x30E4,0x314E) has the same length but differs at two bytes and is not exact. Caller, control flow, indirect call, BSR and RTS were verified. GPT-6 Luna medium attempt 20261129-com41-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; COM_10 attribution remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x9004,0x9036) exactly matches the 50-byte screened state helper (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88), including COM_30/31/33/34/35/40 and SRUN_A.P [0x4D90,0x4DC2). Both absolute JSRs map $FF9004 to file +0x9004; BSR.W +0x2D74 and RTS +0x9034 were verified. GPT-6 Luna medium attempt 20261129-com41-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x9054,0x906A) exactly matches the 22-byte screened loader trampoline (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682), including COM_30/31/33/34/35/40 and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x116, overlay mapping, PC-relative call, absolute call and jump target were verified. GPT-6 Luna medium attempt 20261129-com41-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x906A,0x90A8) exactly matches the 62-byte screened Z80 loader (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011), including COM_10/20/30/31/32/33/34/35/40. Caller, internal JSR, poll/copy loops and RTS +0x90A6 were verified; SRUN_A/M/X remain signature-only. GPT-6 Luna medium attempt 20261129-com41-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

Alias disposition (2026-11-29): COM_41.P [0x90A8,0x90D6) exactly matches the 46-byte screened Z80 reset helper (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170), including COM overlays and SRUN_A.P [0x4E34,0x4E62). Caller, $A11200 writes, NOP delay and RTS +0x90D4 were verified. GPT-6 Luna medium attempt 20261129-com41-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; ownership remains unresolved.

## COM_68.P +0x18F6: input-wait provenance

PROVENANCE / complete 40-byte Tier 1 body [0x18F6,0x191E), eight instructions, canonical SHA-256 9aba73a858630df5a18d58534a700b8a8679e27215a6818a2906fb7979c93d2c. Table +0x17DE is slot 112 of interpreter table [0x161E,0x17EE), consumed by indexed target load +0x160E and JSR +0x1612. The entry rewinds stream pointer 0xFFC40C by two, registers callback +0x191E through preserved +0x3E1C, returns on carry, otherwise sets bytes 0xFFC415=0xFF and 0xFFCEBE=1. The interpreter tests 0xFFC415 at +0x1614 to end its current dispatch loop. Callback +0x191E tests byte 0xFFC3F8, returns while nonzero, otherwise clears 0xFFCEBE and tail-branches to +0x3EDC. This establishes a generic stream/input-wait handshake, not a distinguishing game-specific producer or attributable supplier boundary. Preserve all bytes; no source or enrollment. Retry trigger: provenance / attributable source boundary or rooted game-specific producer/protocol using this wait handshake / materially new supplier evidence or discriminating broader state/data flow / recheck callback, flag producers and cross-module interface when that evidence arrives. Attempt `20261201-com-68-18f6-codex-01`; zero parks.

## 20261201-com-68-2d74-batch15-01

PROVENANCE / COM_68.P complete Tier 1 body [0x2D74,0x2DB0), 60 bytes, SHA-256 b58b621b0bc64cbf914f68065764d76d728706c98298c5bec4225bde72fbb609. Eleven strict instructions; back-edge polls A1200F bit zero, terminal RTS at 2DAE. Three decoded calls 2B9A/2BAA/2BBA in table-rooted 2B80 (pointer 17CE) pass words FFC00A/C/E and fixed destinations A0000/9B000/B0000. Candidate publishes D0 and A1 through FFC354/358, sets FFC352 bit zero and FFC422, then invokes preserved helpers 0236/31D0/00EA. This generic transfer/mailbox handshake lacks a reviewed distinguishing resource producer or attributable supplier boundary. Preserve candidate and helpers; no source authored or manifest enrollment; zero parks. Retry trigger: PROVENANCE / game-specific mailbox/resource producer or supplier attribution / independent protocol/source evidence distinguishes authorship / recheck FFC00A/C/E producers and FFC352..35B consumer only after changed evidence.

## 20261201-com-68-1b36-batch15-01

PROVENANCE / COM_68.P complete Tier 1 body [0x1B36,0x1B88), 82 bytes, SHA-256 f849a406637cd156d5a2bc70afccf542549b4c1de6dc7954c210060337d97c08. Fourteen strict instructions, A1200F polling back-edge, terminal RTS 1B86. Canonical command pointer at 1782 roots it in 161E..17EE dispatcher table. Candidate clears input FFC414, publishes D0.w at FFC354, clears FFC356, sets FFC358 to fixed destination 90000, sets FFC352 bit zero and FFC422, calls preserved 0236/31D0/00EA/15BC and sets FFC415 to FF. Related 2D74 is separately blocked; bodies differ, so this is a substantive provenance review rather than exact dedup. Command-table root and unique bytes do not distinguish this generic hardware/mailbox transfer handshake from supplier support. No game-specific source resource/producer or attributable supplier boundary established. Preserve all bytes, no source authored/enrollment, zero parks. Retry trigger: PROVENANCE / distinguishing resource/mailbox producer or attributable source boundary / independent game-specific protocol or supplier evidence / recheck FFC354..35B and 90000 consumer after changed evidence.

## COM_68.P +0x2604: suspected shared transfer template

Complete CFG [0x2604,0x26C8), 196 bytes, command-table slot 65. Transfer/header/service sequence follows the protocol documented by maintained SRUN_X.P +0x1E50 with operand variants; uniqueness and table rooting do not distinguish ownership. Preserve candidate and helpers; no source authored. Retry: provenance / attributable source boundary or distinguishing game-specific resource producer / new supplier or rooted producer evidence / compare 2604 and historical 1E50 protocol metadata. Attempt 20261201-com_68-2604-autonomous-01; zero parks.

## 20261201-com_70-a582-autonomous-01

COM_70.P:[0xA582,extent-pending) — Provenance / complete CFG [A582,A5A8), 38 bytes, terminal RTS; validated COM_70 table A4B4 slot 8 establishes entry only. Wrapper registers callback A5A8 through preserved 3BE8, initializes record state 3C=4 and copies 33 to 9 through common helper interface. Callback extent [A5A8,A5B6) only calls preserved 3CEA/3EFA/3CEA then RTS. Neither rooted entry nor generic lifecycle distinguishes game-specific ownership; no reviewed resource producer or supplier boundary. Preserve wrapper/callback/helpers, no source authored. Retry: provenance / attributable source boundary or game-specific descriptor producer for field 33 / new producer or supplier evidence / recheck COM_70 table consumer and descriptor data. Zero parks.

## 20261201-com_71-a50a-autonomous-01

COM_71.P:[0xA50A,extent-pending) — Provenance / complete CFG [A50A,A528), 30 bytes; allocation failure/success RTS. Validated COM_71 command table A466 slot 16 registers callback A528 through preserved 3BE8, sets FFCEB0 and timer 26=1. Callback [A528,A548) decrements timer, tests shared flag FFCEB0, tail-branches preserved 3CA8 or reloads 78 and dispatches byte 48 through 8F96. This generic timed service and table root do not establish distinguishing game-specific resource/producer ownership or supplier boundary. Preserve all, no source authored. Retry: provenance / attributable source or rooted game-specific producer of flag/service 48 / new supplier or descriptor-flow evidence / recheck FFCEB0 and 8F96 producer/consumer metadata. Zero parks.

## 20261201-com_72-a51e-autonomous-01

COM_72.P:[0xA51E,extent-pending) — Provenance / complete COM_72 CFG [A51E,A552), 52 bytes, terminal RTS, table A4B4 slot 6. Initializes generic record state with callback A552, animation pointer A5F2, style A380 and FFCEB0=0. Reviewed callback checks shared flag 1, uses state 3C=2 and helpers, eventually publishes flag 2 and resumes B27A; adjacent A5DC waits for 2 then clears flag and tails B386. This generic animation/flag continuation protocol and local payload prefix do not establish attributable supplier boundary or reviewed game-specific producer. Preserve candidate/callbacks/payload/helpers; no source authored. Retry: provenance / rooted game-specific producer of FFCEB0 or attributable animation source / new source or discriminating producer evidence / recheck B27A/B386 script roots and payload identity. Zero parks.

## 20261201-com_73-a51a-autonomous-01

COM_73.P:[0xA51A,extent-pending) — Provenance / complete COM_73 CFG [A51A,A548), 46 bytes, terminal RTS; table A4B4 slot 5. Generic record initializer installs callback A548 and payload 9EFC, clears shared flag FFCEB0. Callback entry waits on FFCEB0 then reads record 59, passes local continuation A562 to preserved 64BE; subsequent continuation uses shared record style/helper interface. No reviewed producer for record 59 or payload supplier establishes distinguishing game ownership. Preserve wrapper/callback/payload/helpers, no source authored. Retry: provenance / attributable supplier boundary or game-specific descriptor producer of field 59 / new rooted producer/source evidence / recheck callback-selected resource and table consumer when evidence arrives. Zero parks.

## 20261201-srun_a-5624-autonomous-01

SRUN_A.P:[0x5624,extent-pending) — Provenance / Tier 2 complete SRUN_A CFG [5624,564A), 38 bytes, five instructions and terminal RTS. Eight raw BSR callers include record/callback paths 5048/5116/51F4/5268/52BA/5310/5554/5D4A. Body copies FFCDB4 into generic mailbox FFC36E, stages destination 84400 and length 3FFF, sets FFC352 bit 3. Maintained 4FDE reads old CDB4 into D1 and stores incoming A2 there; reviewed sources do not identify a discriminating resource producer or supplier boundary for this generic transfer descriptor protocol. Signature repeats within SRUN_A; preserve candidate and callers/helpers, no source authored. Retry: provenance / rooted game-specific source/destination resource layout or attributable source / new producer or supplier evidence / trace CDB4 producer and 84400 descriptor consumer metadata. Zero parks.

## 20261201-srun_a-5744-autonomous-01

SRUN_A.P:[0x5744,extent-pending) — Provenance / Tier 2 complete SRUN_A CFG [5744,576C), 40 bytes, allocation failure/success RTS; table 4F82 slot 2. Registers callback 576C, stores operand in record 34, configures word 22=100, publishes FFC415 and clears FFCEB0. Callback begins generic transfer staging then reads descriptor index/fields through 34 and shared FFCE8E, waiting on FFCEB0. Maintained 5F56/5DC6 share descriptor/flag interfaces but do not identify the concrete payload producer or supplier boundary of this wrapper. Preserve wrapper/callback/helpers; no source authored. Retry: provenance / distinguishing game-specific descriptor producer or attributable source / new rooted payload-layout or supplier evidence / recheck 34 operand and FFCE8E descriptor source. Zero parks.

## 20261201-srun_a-5856-autonomous-01

SRUN_A.P:[0x5856,extent-pending) — Provenance / Tier 2 complete SRUN_A CFG [5856,587E), 40 bytes, allocation failure/success RTS; table 4F82 slot 14. Wrapper differs from separately blocked 5744 in callback address, so not exact-deduplicated. Registers 587E, stores descriptor operand 34 and generic word/flags 22/FFC415/FFCEB0. Reviewed callback stages same mailbox transfer then indexes shared FFCE8E descriptors; subsequent record stream stride is eight bytes rather than four. No distinguishing game-specific payload producer or attributable supplier boundary established. Preserve all, no source authored. Retry: provenance / concrete descriptor resource producer or supplier source / new discriminating operand-layout evidence / recheck 34 and FFCE8E payload roots. Zero parks.

## 20261201-srun_a-62cc-autonomous-01

SRUN_A.P:[0x62CC,extent-pending) — Provenance / Tier 2 complete SRUN_A CFG [62CC,630E), 66 bytes, allocation failure/success RTS; table 4F82 slot 11. Initializes callback 630E with velocity 80000, record byte 6=2 and timing words 26=1C/28=8, sends mode 4 and blocks stream input. Callback [630E,635E) publishes record position A to FFC49C, counts/waits and sends generic service modes 12/15 before clearing input and tailing 320E. Reviewed timing/scroll interface has no discriminating game resource or attributable supplier boundary. Preserve initializer/callback/helpers, no source authored. Retry: provenance / rooted game-specific scroll/resource producer or supplier source / new resource-layout or source evidence / recheck FFC49C consumer and mode protocol. Zero parks.

## 20261201-srun_m-36ac-autonomous-01

SRUN_M.PRG:[0x36AC,extent-pending) — Provenance / Tier 2 complete SRUN_M CFG [36AC,36E4), 56 bytes, 14 instructions, nested bounded DBRA loops and terminal RTS. Aligned callers 3492/35B8 each restore A0 and RTS after call. Initializes 0xA00 words at 230000 to 4, then writes a seven-row ten-column sequence stepping values by four, row stride 0x100 (256) bytes. Reviewed validated table 3414 does not root either caller directly; no discriminating game-specific consumer of 230000 or attributable supplier boundary established. Preserve candidate/callers; no source authored. Retry: provenance / rooted game-specific caller and buffer-layout consumer or supplier source / new command/resource-root evidence / resolve callers 3492/35B8 and 230000 consumer. Exact CFG is known; uniqueness alone is insufficient. Zero parks.

## 20261201-srun_m-3d44-autonomous-01

SRUN_M.PRG:[0x3D44,extent-pending) — Provenance / Tier 2 complete SRUN_M CFG [3D44,3D7C), 56 bytes, allocation failure/success RTS; validated table 3414 slot 2. Registers callback 3D7C, configures record 3A=200/38=40 and flags FFC414/15, calls preserved buffer initializer 3E3C with A0 saved. Reviewed 3E3C fills 230000 and emits five rows of ten values; callback begins generic transfer/graphics-descriptor publication through FFC38C/390. This establishes resource layout mechanics but no discriminating game-specific payload or attributable supplier boundary. Preserve initializer/callback/helpers, no source authored. Retry: provenance / rooted game resource consumer or supplier source / new payload/source evidence / recheck 230000 and callback descriptor consumers. No exact dedup: operand/body differs from 36AC and neighboring wrappers. Zero parks.

## 20261201-srun_m-3e3c-autonomous-01

SRUN_M.PRG:[0x3E3C,extent-pending) — Provenance / Tier 2 complete SRUN_M CFG [3E3C,3E74), 56 bytes, bounded nested DBRA loops and RTS. Caller 3D72 belongs to separately provenance-blocked table handler 3D44. Initializes 0xA00 words at 230000 to 4 then emits five rows of ten values, row stride 0x100 (256) bytes. Differs from blocked 36AC in row count; no exact-dedup claim. Caller/root and layout mechanics still lack a reviewed distinguishing game payload/consumer or supplier boundary. Preserve routine, no source authored. Retry: provenance / game-specific resource consumer or supplier source / independent payload-root or attribution evidence / recheck 230000 and callback 3D7C consumers. Correction to prior 36AC prose: its row stride is also hexadecimal 100, or 256 bytes. Zero parks.

## 20261201-srun_s-0a36-autonomous-01

SRUN_S.PRG:[0xA36,extent-pending) — Provenance / Tier 2 complete Sub-CPU SRUN_S CFG [0A36,0A5A), 36 bytes, runtime base 0x10000, carry paths RTS; validated table A0E slot 0. Passes local zero-initialized descriptor 10B52 and data 11192 to preserved helper 5F16.w, translates carry into result word 8005E. Neighboring maintained status wrappers use same service/descriptor/result interface, but reviewed local buffers/root do not establish distinguishing game resource producer or supplier boundary for this generic service wrapper. Preserve candidate/helper/data; no source authored. Retry: provenance / attributable source or rooted game-specific descriptor producer / new supplier or discriminating command-payload evidence / recheck 10B52 producer and 8005E consumer. Initial scratch disassembly used FF0000 display base; corrected to Sub-CPU 10000 before conclusions, no source generated. Zero parks.

## 20261201-srun_s-0a72-autonomous-01

SRUN_S.PRG:[0xA72,extent-pending) — Provenance / Tier 2 complete Sub-CPU SRUN_S CFG [0A72,0A96), 36 bytes, runtime base 0x10000; validated table A0E slots 2/3/5. Passes descriptor 10B38 and data buffer 8A400 to preserved helper 5F16.w, returns carry-derived result 8005E via two RTS paths. Differs from blocked A36 in descriptor/data operands; not exact-deduplicated. Same generic service/result protocol lacks attributable supplier boundary or distinguishing game-specific descriptor producer/consumer evidence. Preserve wrapper/helper/buffers, no source authored. Retry: provenance / rooted game-specific descriptor producer or supplier source / new source or discriminating command-payload evidence / recheck 10B38, 8A400 and 8005E flow. Zero parks.

## 20261201-com_22-b280-autonomous-01

COM_22.P:[0xB280,extent-pending) — Boundary/provenance / COM_22 provisional envelope [B280,B2D0), 80 bytes, cannot accept as a complete authored CFG. Record-field selector 62 masked to F indexes inline pointer table B2B2 after JMP A4; five observed pointers target B2D6/B2FA/B306/B318/B330 outside envelope. Bytes B2C6 onward mix additional entry code and reject path B2CA (ORI #1,SR; RTS). Reachable selector domain and independent case/alternate-entry boundaries are not established. Caller B256 scans record pool FFD000 but cannot prove dispatch target closure or ownership by itself. Signature is unavailable, not uniqueness proof. Preserve all, no source authored. Retry: boundary/provenance / proven selector domain and case-entry CFG map plus game-specific record producer / new table-domain/root evidence / inspect producer of record 62 and indexed targets before re-ranking. Tenth BLOCKED closure since checkpoint: full batch checkpoint due. Zero parks.

## 20261201-com_35-b0c0-autonomous-01

COM_35.P:[0xB0C0,extent-pending) — Boundary/provenance / COM_35 provisional envelope [B0C0,B110), 80 bytes. Decoded dispatcher prefix repeats the COM_22 B280 record-category filter template with operand variants, ending indexed JMP A4; inline pointers at B0F2 target B116/B13A/B146/B158/B170 outside envelope. Selector record 62 masked to F lacks proven domain and independent case/alternate-entry map; signature unavailable because envelope mixes code and table. Caller B096 does not establish template ownership. Preserve shared-looking dispatcher and targets, no source authored; not exact-deduplicated. Retry: boundary/provenance / proven selector/case CFG and attributable game-specific producer or supplier boundary / new rooted domain/source evidence / recheck record 62 producer and case entries. Zero parks.
