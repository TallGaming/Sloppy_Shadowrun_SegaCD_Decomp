# Progress

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

## 2026-11-09 — repository foundation

State: created and staged the fixed tracking set, manifest, ignored local paths, and baseline CLI.
Evidence: unrelated-directory verification passed for all four canonical files, geometry, WAVs, CUE, and zero tail.
Next: inventory and extraction remained PLANNED; the user later supplied repository-local Git identity.

## 2026-11-09 — inventory and extraction

State: implemented strict ISO9660 inventory/classification and ignored byte-preserving extraction.
Evidence: reconciled 1,211 files and 46 executable candidates; deterministic inventory and all extracted extent hashes passed.
Next: authorized toolchain/emulator setup is queued; vendor boundaries and pilot runtime semantics remain unresolved.

## 2026-11-09 — native tool qualification

State: pinned project-local vasm, scdtools, Git Perl, Capstone, and BlastEm; prepared a guarded Japanese-region debugger configuration.
Evidence: the 34-byte encoding fixture, nonzero-origin placement, negative mismatch, and scdtools/vasm byte-identical round trip passed.
Next: author the reviewed pilot; repository identity and the Japanese BIOS were supplied later.

## 2026-11-09 — authored controller pilot

State: authored the labeled/commented SRUN_A controller and implemented source-only build plus separate canonical-slice verification.
Evidence: 734 bytes (620 code/114 data) match SHA-256 `b45216f1351a869f9cb97aa9d6e54b3307a75b989cd0f7d494977681e838a115` at disc `0x73102A`; ten tests pass.
Next: implement reinsertion/whole-ISO gates; the BIOS is now locally configured, but gameplay semantics and runtime execution remain unverified.

## 2026-11-09 — pilot pipeline correction

State: separated source-only assembly status from canonical match status and isolated all test artifacts from production build outputs.
Evidence: a same-size table mutation reports exact pilot/file/disc mismatch offsets; the fresh production receipt remains matched and binds the raw source hash.
Next: Step 4 was coordinator-accepted; create the initial commit/bundle, then implement exact reinsertion and static whole-disc gates.

## 2026-11-09 — exact reinsertion and static gate

State: committed/bundled the accepted baseline, implemented fresh pilot reinsertion, and created an exact ignored ISO/WAV/CUE disc set.
Evidence: 18 implementation tests pass; 734 target bytes, 190,428,450 non-target bytes, filesystem, boot area, padding, tail, companions, and ISO SHA all match.
Next: Step 5 was coordinator-accepted; commit/bundle it, then boot the rebuilt disc and prove SRUN_A overlay identity/execution.

## 2026-11-09 — scriptable debugger control

State: committed/bundled Step 5 and replaced the unusable native debugger console path with a bounded localhost GDB client.
Evidence: fresh static inputs launched via rebuilt CUE; `S05` initial stop at BIOS PC `$426`, registers and 64 vector bytes were captured read-only with a raw RSP exchange.
Next: coordinator review, then natural boot/navigation and rigorous loaded-SRUN_A/pilot execution proof; no game boot is claimed yet.

## 2026-11-09 — bounded natural-boot checkpoint

State: continued validated read-only GDB runs and attempted bounded long-lived capture with default and pinned `-g` software renderers.
Evidence: both owned children stayed live; default capture timed out before a user-input retry conflict, while both software-renderer capture attempts timed out.
Next: stop desktop controls and establish documented emulator-native scripted/headless input plus image export before claiming boot or pilot execution.

## 2026-11-10 — native debugger PTY checkpoint

State: tested the shipped Windows BlastEm debugger once through a real pseudoterminal after a fresh static gate.
Evidence: the PTY returned only terminal-control bytes and no prompt while the owned BlastEm child detached; exact PID verification and cleanup succeeded.
Next: pause before migration; coordinator should review MAME Lua as the concrete native-Windows alternative and its officially not-working Mega-CD driver risk.

## 2026-11-10 — true-headless native control qualification

State: completed one corrected, hash-verified seeded build and qualified its exact CUI core/strict launcher through programmatic ConPTY.
Evidence: build provenance binds patched/generated source hashes; raw output binds the actual binaries/media and shows BIOS PC `$426`, A7 `$FFFFFD00`, frame progress, and Start `0x00 -> 0x80 -> 0x00` before clean exit.
Next: coordinator review, then use this path for natural game boot, rigorous loaded-`SRUN_A.P` identity, and authored-pilot execution evidence.

## 2026-11-10 — headless control checkpoint accepted

State: coordinator independently reproduced the locked ConPTY qualifier and accepted the corrected headless tool/control checkpoint.
Evidence: the independent run retained raw transcript SHA-256 `5760777e…a92e11`, exact BIOS/vector identity, and Start state `0 -> 128 -> 0`.
Next: commit/bundle this checkpoint, then use only the accepted headless path for natural game boot, loaded-overlay identity, and pilot trace proof.

## 2026-11-10 — bounded natural-boot obstacle

State: committed/bundled accepted headless control, then ran a fresh static-verified natural boot with preserved initial saves and recorded normal inputs.
Evidence: raw ConPTY evidence shows no `$FF002A` hit; after 3,600+ requested frames the main CPU remained in BIOS `$3F5E/$3F66` polling `CD_MEM_MODE`, with unchanged BRAM and clean exit.
Next: coordinator review, then diagnose the BIOS CD-memory-mode wait using read-only main/sub-CPU state before any further navigation attempt.

## 2026-11-10 — main/sub-CPU handshake diagnosis

State: captured hash-bound main/Sub gate-array state with the accepted headless tool and corrected the prior persistent-wait interpretation.
Evidence: after one recorded Start pulse, `$A12002/$FF8002` changed `$2A01 -> $2A02`, both CPU cycles advanced, and actual Sub PC `$007BBE` was entered without CPU/register/memory writes.
Next: coordinator review, then continue bounded natural boot and overlay identification; runtime pilot proof remains open.

## 2026-11-10 — delayed-breakpoint natural boot

State: allowed BIOS initialization and one Start pulse before the first game-RAM breakpoint, then captured complete overlay RAM through requested frame 6,966.
Evidence: main remained at `$3F5E/$3F66` with RET set; thirteen identical RAM images matched no overlay, while the prior Sub-read diagnostic had transitioned to DMNA.
Next: isolate the measurement-sensitive Sub-debugger/run-condition difference before accepting further boot or pilot evidence.

## 2026-11-11 — continuous boot and observer isolation

State: continuous fixed-budget boot produced no overlay hit; four controlled reset observers isolated the false handshake progress.
Evidence: only main gate MMIO at cycle zero changed `$3F66/$2A01` to `$1C38/$2A02`; source arithmetic exactly reproduces the prior `$03C87732` Sub-cycle jump.
Next: diagnose natural true-headless scheduling without reset-time MMIO; pilot runtime proof remains open.

## 2026-11-16 — alternate headless runtime experiment

State: naturally booted the rebuilt disc in experimental headless Genesis Plus GX and navigated from title to NEW GAME with recorded controller inputs.
Evidence: hook captured exact 48,384-byte `SRUN_A.P` and 131 executed PC/opcode pairs matching authored pilot bytes; receipt `91ff3bf6…a94256` binds scratch artifacts.
Next: coordinator independently reviews and reproduces the build, trace, and identity before runtime-gate integration; milestone remains open.

## 2026-11-16 - fresh-build full gate awaiting review

State: integrated pinned-source headless GX build and natural runtime execution into the full static-plus-runtime gate without changing static checks.
Evidence: full gate locally passed at frame 18797 with the exact overlay and 131 matching PC/opcode records; 28 tests pass, including missing and altered capture and BIOS checks.
Next: coordinator reviews qualification, failure behavior, source/tool pins, and evidence before committing or claiming milestone acceptance.

## 2026-11-16 - pinned GX bootstrap awaiting review

State: added official pinned GX source fetch and hash-verified w64devkit extraction, preserving existing checkouts and rejecting mismatches.
Evidence: clean isolated source and compiler passed the full gate with 131 pilot instructions; normal bootstrap and gate passed, and 30 tests pass.
Next: coordinator reviews setup reproducibility, licenses, full gate, and evidence before commit or milestone acceptance.

## 2026-11-16 - full gate final verification

State: coordinator directed final verification and commit of the pinned GX bootstrap and runtime gate.
Evidence: fresh full gate passed at frame 18797 with 131 pilot instructions and exact overlay; all 30 tests passed.
Next: commit and verify a full backup bundle, then continue the unresolved vendor-boundary audit.

## 2026-11-16 - bounded pilot and shared-helper audit

State: compared mapped pilot code with all other inventoried executable candidates and traced the adjacent helper during normal GX boot.
Evidence: 241 aligned 32-byte pilot-code windows had no cross-file match; the complete 36-byte helper occurs in 33 other candidates and five filtered call/entry pairs were observed.
Next: coordinator reviews bounded evidence; identify supplier and larger embedded vendor ranges without reconstructing suspected bytes.

## 2026-11-16 - pilot occurrence scan review correction

State: corrected the pilot-window scan to enumerate every overlapping match at both odd and even candidate-file offsets.
Evidence: the corrected canonical scan still found zero matches for 241 windows, 33 exact shared-helper matches, and five observed filtered call/entry pairs; 33 tests pass.
Next: commit and verify a full bundle; continue unresolved vendor and embedded-library provenance work.

## 2026-11-16 - bounded Sega BIOS comparison

State: compared the shared helper and suspected `MSCDM.BIN` / `MSCDS.BIN` byte windows with the locally supplied Japanese Sega BIOS.
Evidence: no helper or MSCDS run reached 24 bytes; the only MSCDM run was 27 bytes of a decreasing numerical sequence with differing neighbors; Sega's manual identifies the helper's source address as Word RAM.
Next: coordinator reviews this bounded evidence; pursue attributable code or cross-title matches before assigning any vendor identity.

## 2026-11-16 - BIOS similarity review accepted

State: coordinator accepted the bounded BIOS comparison with supplier identity and broader library boundaries still unresolved.
Evidence: the reviewed scan covers only 24-byte-or-longer exact runs against the single configured Japanese BIOS; the MSCDM numeric match is not code attribution.
Next: commit and verify a full bundle, then pursue attributable code or cross-title evidence without reconstructing suspected bytes.

## 2026-11-16 - cross-title note-table comparison

State: compared a documented After Burner note-value transcription with canonical executable-bearing candidates, accounting for source and target endian differences.
Evidence: 72 reported nonzero words match MSCDM at `[0x10A6,0x1136)`; the earlier 27-byte BIOS run is inside that range and the external investigator reports use across several games.
Next: coordinator reviews source identity, normalized comparison, and limits; seek attributable code before assigning any supplier.

## 2026-11-16 - cross-title note-value review accepted

State: coordinator accepted the bounded value comparison with the original game image and revision unverified.
Evidence: 72 normalized note words match `MSCDM.BIN`; the common data does not establish byte-identical code, library boundary, or supplier.
Next: commit and verify the full bundle, then pursue attributable code evidence while preserving suspected modules.

## 2026-11-16 - Robo Aleste sound-code comparison

State: compared the user-local hash-identified Robo Aleste track 1 with both preserved suspected sound modules and the shared helper.
Evidence: exact runs include a 436-byte MSCDM and 120-byte MSCDS fully decoded sample in target MAINSYS; supplier and larger code/data boundaries remain unknown.
Next: coordinator reviews track identity, scan coverage, exact run boundaries, and attribution limits before any commit.

## 2026-11-16 - cross-title code-reuse review accepted

State: coordinator accepted the bounded Robo Aleste code comparison while preserving unknown supplier and larger library boundaries.
Evidence: canonical sound samples exactly match independently hash-identified target-track extents; all 44 tests pass.
Next: commit and verify the full bundle, then investigate an independently identified non-Compile title if suitable local evidence exists.

## 2026-11-16 - Shining Force CD bounded negative comparison

State: compared both preserved sound modules and the adjacent helper with a hash-identified user-local Shining Force CD data track.
Evidence: all eligible 24-byte windows against all track-1 user-data offsets yielded no matches; this result covers one track only and does not attribute the code.
Next: coordinator reviews target identity, coverage, and limitations before any commit; retain both modules unchanged.

## 2026-11-16 - Shining Force comparison review accepted

State: coordinator accepted the bounded negative comparison while preserving unknown supplier and larger library boundaries.
Evidence: all 24-byte source windows were checked against one hash-identified data track; shorter, changed, and other-track matches remain possible.
Next: commit and verify the full bundle, then continue the evidence-driven vendor audit.

## 2026-11-16 - Final Fight CD bounded comparison

State: compared both preserved sound modules and the adjacent helper against a hash-identified user-local Final Fight CD data track.
Evidence: the only exact run of at least 24 bytes is a 27-byte descending numeric sequence; surrounding values differ and no supplier or code identity is established.
Next: coordinator reviews the target identity, comparison coverage, and attribution limits before any commit.

## 2026-11-16 - Final Fight CD comparison review accepted

State: coordinator accepted the bounded negative code comparison and its short numerical match without supplier attribution.
Evidence: the comparison covers 24-byte-or-longer exact runs in one hash-identified track; changed, shorter, or other-track matches remain possible.
Next: commit and verify a full bundle, then continue evidence-driven vendor provenance work.

## 2026-11-16 - After Burner III bounded comparison

State: compared the preserved sound modules and adjacent helper against a hash-identified user-local After Burner III data track.
Evidence: all eligible 24-byte windows against every track-1 user-data offset yielded no matches; this one-track result does not attribute the code.
Next: coordinator reviews the target identity, search scope, and attribution limits before any commit.

## 2026-11-16 - After Burner III comparison review accepted

State: coordinator accepted the bounded one-track negative comparison with unknown supplier and code provenance.
Evidence: all eligible 24-byte source windows matched no bytes in one hash-identified track; other revisions and modified or shorter matches remain possible.
Next: commit and verify the full bundle, then map the already-identified shared sound-code boundaries and interfaces.

## 2026-11-16 - shared sound routine boundary and interface

State: mapped a complete cross-title MSCDM routine and its corresponding statically identified call sites without modifying vendor bytes.
Evidence: 168 exact bytes, 57 graph-reachable instructions, 12 internal conditional branches, six return sites, and four A0-relative input fields with one output field were verified.
Next: coordinator reviews branch decoding, caller correspondence, and static-versus-runtime limits; supplier and larger boundaries remain unknown.

## 2026-11-16 - shared sound routine review accepted

State: coordinator accepted the bounded static routine and caller mapping without assigning a supplier or whole-driver boundary.
Evidence: 168 shared bytes decode to 57 graph-reachable instructions with 12 conditional branches, no unconditional branches and six returns; all 53 tests pass.
Next: commit and verify a full bundle, then continue the evidence-driven vendor-boundary audit.

## 2026-11-26 — continuous function matching

State: introduced revision 1 of the matching procedure and dated ledger.
Evidence: central index links the procedure and logs; pilot and vendor audit remain historical evidence.
Next: verify and log the first eligible game-authored function.

## 2026-11-27 — first general function matches

State: accepted three independently assembled SRUN_A.P functions and the manifest-driven integration path.
Evidence: 258 new source bytes and the 734-byte pilot reproduce the canonical ISO; headless GX first observed the pilot at frame 18797.
Next: continue the ledger and review disjoint game-authored candidates; keep shared templates preserved.

## 2026-11-27 — fourth function enrolled, shared template withheld

State: enrolled `SRUN_A.P` +0x034A (198 bytes) and withheld the +0x1E78 transition routine as a shared template.
Evidence: component SHA-256 5c8f9468… matches canonical bytes and the 34-instruction sequence is unique; static gate receipt da5a05ce… with 1,190 authored bytes and the canonical ISO hash; 59 tests pass.
Next: dispatch the next eligible pilot callee; runtime proof still covers only the historical pilot.

## 2026-11-27 — fifth function reached through the state table

State: matched `SRUN_A.P` +0x18C4 (76 bytes) after parking the two pilot callees +0x193E and +0x30E4 as shared templates.
Evidence: component SHA-256 66e3b929… and its 17-instruction sequence are unique; static gate receipt e099636b… with 1,266 authored bytes and the canonical ISO hash; 59 tests pass.
Next: work the remaining indirect table handlers; runtime proof still covers only the historical pilot.

- State — 2026-11-27. Rechecked the five-function checkpoint with the full natural gate.
- Evidence — The canonical ISO reproduced and the pilot trace contains 131 opcodes from frame 18,797. Revision-bound JSON is under `reference/receipts/2f31642914f86dd9c1e32e2fbfed1db30fd6cafb/`.
- Next — Continue the dispatcher table audit and capture separate execution evidence for later functions.

## 2026-11-27 — sixth function matched in SRUN_M.PRG

State: enrolled `SRUN_M.PRG` +0x0310 (56 bytes), the startup RAM-clear routine called at +0x23C.
Evidence: exact source and complete 16-instruction mnemonic/size sequence unique among 44 game executables; static gate receipt `aa6456f5…` with 1,322 authored bytes and 190,427,862 non-target bytes; canonical ISO hash; existing portable receipt set still verifies at `2f31642`.
Next: continue the sequence-unique SRUN_M.PRG candidates +0x0436 and +0x0220; runtime proof still covers only the historical pilot.

## 2026-11-27 — seventh function matched in SRUN_M.PRG

State: enrolled `SRUN_M.PRG` +0x0436 (34 bytes), the startup counter initialization called at +0x52.
Evidence: exact source and complete five-instruction mnemonic/size sequence unique among 44 game executables; static gate receipt `34741228…` with 1,356 authored bytes and 190,427,828 non-target bytes; canonical ISO hash; 90 tests pass.
Next: continue the sequence-unique SRUN_M.PRG candidates +0x0220 and +0x0458; runtime proof still covers only the historical pilot.

## 2026-11-27 — eighth function matched in SRUN_M.PRG

State: enrolled `SRUN_M.PRG` +0x0220 [0x220,0x2D8) (184 bytes), the two-path startup initialization called at +0x30.
Evidence: the queue's linear 88-byte extent stopped at the first RTS; the branch at +0x228 reaches the second path, and the corrected 184-byte extent is exact-unique with a unique 38-instruction sequence. Static gate receipt `a87654cf…` with 1,540 authored bytes and 190,427,644 non-target bytes.
Next: continue `SRUN_M.PRG +0x0458` and the remaining `SRUN_S.PRG` sequence-unique candidates; runtime proof still covers only the historical pilot.

## 2026-11-27 — ninth function matched in SRUN_M.PRG

State: enrolled `SRUN_M.PRG` +0x0458 [0x458,0x4F2) (154 bytes), the startup field initialization that tail-jumps to $FF1C7E.
Evidence: the queue's 208-byte linear extent ran past the `bra.w` at +0x4EE into a separate routine; the corrected 154-byte extent is exact-unique with a unique 21-instruction sequence. Static gate receipt `5c835e50…` with 1,694 authored bytes and 190,427,490 non-target bytes.
Next: continue the `SRUN_S.PRG` sequence-unique entries, then `SRUN_X.P`; runtime proof still covers only the historical pilot.

## 2026-11-27 — tenth function matched in SRUN_S.PRG

State: enrolled `SRUN_S.PRG` +0x0216 [0x216,0x238) (34 bytes), the exception-vector installer called at +0x16A.
Evidence: 34 exact bytes and a complete five-instruction sequence unique among 44 game executables; the adjacent +0x18C clear loop was parked because its entire five-instruction sequence is shared with SRUN_M.PRG. Static gate receipt `b4c307a0…` with 1,728 authored bytes and 190,427,456 non-target bytes.
Next: continue `SRUN_S.PRG +0x166`, `+0x314`, `+0x12D2` and `+0x13A6`; runtime proof still covers only the historical pilot.

## 2026-11-27 — eleventh function matched in SRUN_S.PRG

State: enrolled `SRUN_S.PRG` +0x0166 [0x166,0x18C) (38 bytes), the SR-mode initialization wrapper called at +0x5E.
Evidence: 38 exact bytes and a complete ten-instruction sequence unique among 44 game executables; static gate receipt `70dd4669…` with 1,766 authored bytes and 190,427,418 non-target bytes; 90 tests pass.
Next: continue `SRUN_S.PRG +0x314`, `+0x12D2` and `+0x13A6`; runtime proof still covers only the historical pilot.

## 2026-11-27 — SRUN_S CPU/load mapping verified

`SRUN_S.PRG` is the Sub-CPU 68000 program, not a main-CPU module at `$00FF0000`. It is a headerless 16 KiB PRG that accesses the Sub-CPU gate-array registers `$FF8000-$FF81FF` and calls Program-RAM routines at `$5F10/$5F22/$5F3A`; the main-CPU modules carry a `$00FF0000` relocation header and access `$A1200E`. The two enrolled SRUN_S unit headers and the `agent.md` CPU rows now use `sub 68000`, Program-RAM base `$000000`. The re-based sources still assemble to the same 34 and 38 exact bytes. Runtime execution of SRUN_S remains unobserved at this checkpoint. (Superseded by the bounded trace below: the runtime base is `$010000`, and `$010000`/`$010314`/`$0112D2` are observed.)

Next: continue `SRUN_S.PRG` `+0x314`, `+0x12D2` and `+0x13A6` with corrected extents and the exact-plus-sequence test.

## 2026-11-27 — three SRUN_S functions enrolled

State: enrolled SRUN_S +0x314 (114 bytes), +0x12D2 (212 bytes, corrected from the queue's 184-byte branch-target stop), and +0x13A6 (74 bytes); fourteen post-pilot units now cover 2,166 authored bytes.
Evidence: exact bytes and complete sequences are unique; the static gate reproduces the canonical ISO with 190,427,018 non-target bytes (receipt 2c76095a2f29732e2c00d4adc4adcc2c3388f6ca98759ee6c58e1d2f2bd3c2c5); the queue is 950 entries.
Next: continue with SRUN_X.P and the remaining queue; runtime trace still covers only the historical pilot.

## 2026-11-27 — SRUN_X functions and the Sub-CPU mapping trace

State: enrolled `SRUN_X.P` +0x1A6 [0x1A6,0x1C4) (30 bytes) and +0x1D8 [0x1D8,0x292) (186 bytes); +0x1C4 is parked because its complete Word-RAM-clear sequence is shared. Sixteen post-pilot units now cover 2,382 authored bytes; the queue is 948 entries.
Evidence: both SRUN_X extents are exact-unique with unique seven- and 33-instruction sequences; the static gate reproduces the canonical ISO with 190,426,802 non-target bytes (receipt `757e4445…`). The bounded GX Sub-CPU trace found the exact SRUN_S image at `$010000`, entry frame 892, `$010314` frame 1091 and `$0112D2` frame 18895; `$0113A6` was not reached.
Next: continue the remaining SRUN_X queue; natural `$0113A6` reachability remains open, and the later units still lack runtime execution evidence beyond these entry/hot paths.

- State — 2026-11-28. Audited the documented handoff and aligned the current helper instruction with the user's latest direction.
- Evidence — Receipt verification and candidate inventory freshness checks pass. The existing 90-test suite passed on the workstation. A fresh environment lacks the local BIOS path, and the queue's next candidate has unknown ownership.
- Next — Give a newly authorized Luna helper access to the repository, then review the unknown candidate's provenance before claiming any function.

- State — 2026-11-28. Corrected queue assignments to follow the current GPT-6 Luna medium helper instruction.
- Evidence — Independent Luna audit confirmed helper access through the shared tracked clone and identified the stale model assignment; the queued COM_10.P entry remains ownership-unknown.
- Next — Review provenance evidence for the next candidate before claiming it. Use the shared workspace checkout for helper coordination and reconcile reviewed commits with the canonical workstation checkout.

- State — 2026-11-28. Shared helper access now includes the verified executable candidates; COM_10.P +0x102 remains blocked on ownership.
- Evidence — 46 extracted files totaling 2,105,742 bytes were hash-checked against the inventory. Luna found the 32-byte COM_10.P routine repeated in 30 overlays and its instruction template repeated 40 times.
- Next — Preserve the handler and establish supplier/game authorship from independent evidence before any matching attempt.

- State — 2026-11-28. Screened `SRUN_A.P +0x53A`; it remains unmatched and blocked on authorship evidence.
- Evidence — The 30-byte busy-wait and its full six-instruction signature recur in 31 COM overlays, `SRUN_M.PRG +0x5F6`, and `SRUN_X.P +0x302`. The Luna medium attempt is logged with zero parks.
- Next — Continue at the unattempted `SRUN_A.P +0x1910` direct target after checking all dated logs.

- State — 2026-11-28. `SRUN_A.P +0x1910` was screened and blocked on shared-template ownership.
- Evidence — Its 46-byte startup-copy routine appears at 33 locations across COM overlays, SRUN_M.PRG and SRUN_X.P. The GPT-6 Luna medium attempt is logged with zero parks.
- Next — Attempt the distinct `SRUN_A.P +0x30A6` target after confirming the logs show no prior attempt.

- State — 2026-11-28. `SRUN_A.P +0x30A6` was screened and blocked on shared-template ownership.
- Evidence — Its 62-byte routine occurs at 34 offsets in executable candidates and its instruction-size sequence at 35; the attempt is logged with zero parks.
- Next — Continue at `SRUN_A.P +0x4016`, called from +0x4A36, after confirming it has no prior logged attempt.

- State — 2026-11-28. `SRUN_A.P +0x4016` was screened and blocked on shared VDP-support ownership.
- Evidence — Its 40-byte body and instruction-size sequence recur at 43 locations across COM overlays, SRUN_M.PRG and SRUN_X.P. The Luna medium attempt is logged with zero parks.
- Next — Check the dated logs and proceed to the distinct direct target `SRUN_A.P +0x405A`.

- State — 2026-11-28. `SRUN_A.P +0x405A` was screened and blocked as an unattributed constant-return helper.
- Evidence — Its 8-byte body recurs at 35 executable offsets, including COM overlays. The attempt is logged with zero parks.
- Next — Check all dated logs, then continue with the adjacent distinct target `SRUN_A.P +0x4062`.

- State — 2026-11-28. `SRUN_A.P +0x4062` was screened and blocked on the ownership of a shared callback template.
- Evidence — The 222-byte exact sequence is unique, while its complete instruction-size signature occurs 43 times across COM overlays and SRUN modules. The attempt is logged with zero parks.
- Next — Check all dated logs and proceed to the direct target `SRUN_A.P +0x419C`.

- State — 2026-11-28. `SRUN_A.P +0x419C` was screened and blocked on shared-template attribution.
- Evidence — Its 34-byte exact body is unique, but its five-instruction size signature recurs at 43 locations across COM overlays and SRUN modules. The attempt is logged with zero parks.
- Next — Check the dated ledgers, then proceed to `SRUN_A.P +0x42C4`.

- State — 2026-11-28. `SRUN_A.P +0x42C4` was screened and blocked as a shared CD-register busy-wait routine.
- Evidence — Its 12-byte sequence recurs at 43 executable offsets. The attempt is logged with zero parks.
- Next — Check the dated ledgers, then proceed to `SRUN_A.P +0x4312`.

- State — 2026-11-28. `SRUN_A.P +0x4312` was screened and blocked as a shared interrupt-mask wrapper.
- Evidence — Its 14-byte exact sequence appears at 129 offsets across COM overlays and SRUN modules. The attempt is logged with zero parks.
- Next — Check the dated ledgers and consider the adjacent distinct target `SRUN_A.P +0x4320`.

- State — 2026-11-28. `SRUN_A.P +0x4320` was screened and blocked as a shared VDP transfer routine.
- Evidence — Its 278-byte body copies across 34 modules, and its 85-instruction-size signature occurs 43 times. The attempt is logged with zero parks.
- Next — Check all dated logs and proceed to `SRUN_A.P +0x45A4`.

- State — 2026-11-28. `SRUN_A.P +0x45A4` was screened and blocked as a shared seed-mix/hash helper.
- Evidence — Its 58-byte exact body occurs at 35 locations across COM overlays and SRUN modules. The attempt is logged with zero parks.
- Next — Check all dated logs and proceed to `SRUN_A.P +0x4B6E`.

- State — 2026-11-28. `SRUN_A.P +0x4B6E` was screened and blocked as a shared table-walk routine.
- Evidence — Its 70-byte body repeats at 35 offsets, including SRUN_M.PRG and SRUN_X.P. The attempt is logged with zero parks.
- Next — Check the dated logs and review the adjacent target `SRUN_A.P +0x4BB4`.

- State — 2026-11-28. `SRUN_A.P +0x4BB4` was screened and blocked as a broadly reused byte-copy helper.
- Evidence — The 8-byte body is identical at 43 locations and its size template at 45. The attempt is logged with zero parks.
- Next — Check all dated logs and proceed to `SRUN_A.P +0x4BBC`.

- State — 2026-11-28. The SRUN_A +0x4BBC block is recorded; a flaw in the earlier template scan prompted reopening two exact-unique routines.
- Evidence — Corrected, instruction-aligned scan confirmed +0x4BBC's shared 21-instruction template. Earlier +0x4062 and +0x419C template counts used unaligned byte offsets and require rechecking.
- Next — Reassess +0x419C with instruction-boundary alignment, then return to the unmatched queue.

- State — 2026-11-28. `SRUN_A.P +0x419C` was reassessed with the instruction-boundary-aligned attempt -02 and remains BLOCKED at zero parks.
- Evidence — The 34-byte exact body is unique, but the complete five-instruction size signature matches 43 aligned starts across 40 COM overlays and SRUN_A/M/X. Attempt -01 used an unaligned scan and is superseded.
- Next — Check dated logs and inspect `SRUN_A.P +0x4D6E`, the fresh direct target called at +0xDC/+0x216; establish its boundary and ownership before writing source.

- State — 2026-11-28. The +0x419C queue claim occurred 48 seconds after analysis began; the audit now preserves both timestamps.
- Evidence — Added a workflow rule requiring the queue claim before substantive analysis and starting the attempt budget at claim time.
- Next — Claim `SRUN_A.P +0x4D6E` before inspecting or decoding its bytes; proceed only after claim succeeds.

- State — 2026-11-28. `SRUN_A.P +0x4D6E` was claimed with a provisional window hash; the decoded RTS confirmed the same 34-byte boundary.
- Evidence — Updated the workflow to define provisional claims for functions whose end offset is unknown, with a correction record for any changed final hash.
- Next — Claim `SRUN_A.P +0x4D90` using the provisional window ending at the next listed target `+0x4DE0`; verify the actual extent during the attempt.

- State — 2026-11-28. `SRUN_A.P +0x4E34` is the last listed direct target in that file.
- Evidence — Clarified that a provisional claim hash uses the containing file's end when no later same-file candidate exists.
- Next — Claim the `+0x4E34` remainder-to-EOF window before decoding, then record its confirmed function extent and hash.

- State — 2026-11-28. Queue `DEDUP_SKIPPED` outcomes now persist as closed identities and require a changed evidence digest to reopen.
- Evidence — Updated the queue command, central index and workflow; dedup skips do not add parks or spend attempt time.
- Next — Record `COM_10.P +0x224` as a dedup skip against the exact-copy evidence in attempt `20261128-srun-a-053a-luna6m-01`, then continue with the next eligible target.

- State — 2026-11-28. `SRUN_A.P +0x4D6E` was screened and BLOCKED at zero parks as likely common support/library code; supplier remains unknown and bytes are preserved.
- Evidence — Its 34-byte body occurs at 35 locations; the aligned six-instruction template occurs at 43 locations across COM overlays and SRUN modules. Callers are +0xDC/+0x216. Do not decompile pending attribution.
- Next — Check dated logs and inspect `SRUN_A.P +0x4D90`, called from +0x11A/+0x15A/+0x1FE/+0x28A/+0x40BC; verify boundary and ownership before source work.

- State — 2026-11-28. `SRUN_A.P +0x4D90` is BLOCKED at zero parks as suspected common support/library code; supplier remains unresolved and bytes are preserved.
- Evidence — The provisional `[0x4D90,0x4DE0)` window included later code; true extent is `[0x4D90,0x4DC2)`, 50 bytes. Exact body repeats at 35 locations and the aligned eight-instruction template at 43.
- Next — Check dated logs and inspect `SRUN_A.P +0x4DE0`, called from +0x338 and the verified pilot; establish its extent and ownership before source work.

- State — 2026-11-28. `SRUN_A.P +0x4DE0` was screened and BLOCKED at zero parks as suspected shared BIOS/runtime support.
- Evidence — Its 22-byte body and aligned four-instruction template occur at 43 locations across COM overlays and SRUN_A/M/X; it tail-jumps to the common BIOS entry. Supplier is unconfirmed, so bytes are preserved.
- Next — Check dated logs and inspect `SRUN_A.P +0x4DF6`, called by +0x4DE0; establish boundary and ownership before source work.

- State — 2026-11-28. `SRUN_A.P +0x4DF6` was screened and BLOCKED at zero parks as suspected shared Z80/runtime support.
- Evidence — Its exact 62-byte body is unique, but the aligned 14-instruction template occurs at 43 locations across COM overlays and SRUN_A/M/X; it is called by shared trampoline +0x4DE0. Supplier remains unknown, so bytes are preserved.
- Next — Check dated logs and inspect `SRUN_A.P +0x4E34`, called from +0x4DFE; establish the boundary and ownership before source work.

- State — 2026-11-28. `SRUN_A.P +0x4E34` is BLOCKED at zero parks as a suspected shared Z80 reset helper.
- Evidence — The EOF provisional tail was corrected to 46 bytes through RTS +0x4E60; exact body and aligned 17-instruction size template occur at 43 locations across COM overlays and SRUN_A/M/X.
- Next — Queue inspection currently returns `COM_10.P +0x102`; retain its documented shared/unknown ownership exclusion and continue to the next candidate with credible game-specific ownership evidence.

- State - 2026-11-28. `COM_10.P +0x122` is BLOCKED at zero parks; provisional extent corrected to `[0x122,0x1EE)` after RTS at +0x1EC.
- Evidence - The 204-byte function hash is `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`; exact body repeats in 26 COM overlays and its aligned 31-instruction template in 31. Supplier/authorship remain unresolved; bytes preserved.
- Next - Keep audited `COM_10.P +0x102` out of matching pending attribution; select the next queue candidate with credible game-specific ownership evidence.

- State — 2026-11-28. `COM_10.P +0x224` was closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its 30-byte hash exactly matches the routine already scanned at `SRUN_A.P +0x53A` in attempt `20261128-srun-a-053a-luna6m-01`; queue state now keeps the identity closed until evidence changes.
- Next — Revisit audited `COM_10.P +0x102` with a new direct comparison against the configured Japanese BIOS, then continue if source attribution remains unresolved.

- State - 2026-11-28. `COM_10.P +0x102` BIOS provenance attempt is PARTIAL; park count is now 1.
- Evidence - Exact 32-byte function and full six-byte tail are absent from the qualified Japanese BIOS. The longest overlap is five bytes, with only the first four decoding as a common ANDI-to-SR instruction; BIOS continues with JSR, candidate with RTS.
- Next - Resume at GPT-6 Luna medium/10 minutes only with new source, caller, or runtime provenance evidence; do not repeat the exact BIOS scan.

- State — 2026-11-28. Corrected CLOSE rows count once per attempt ID. `COM_10.P +0x15AA`, `+0x2E54` and `+0x3784` are PARTIAL at park 1; `+0x2D12`, `+0x2F7C`, `+0x325C`, `+0x3826` and `+0x386C` are DEDUP_SKIPPED with no parks.
- Evidence — `+0x386C` is the previously screened 8-byte helper at `SRUN_A.P +0x4BB4`, SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`; caller +0x3846 and RTS +0x3872 are confirmed.
- Next — `python -m tools.queue next` selects `COM_10.P +0x3874`; all dated logs were checked with no prior entry. Claim its provisional window before analysis.


- State — 2026-11-28. `COM_10.P +0x3874` was reviewed as PARTIAL at park 1; its boundary is `[0x3874,0x39DA)` (358 bytes), SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`.
- Evidence — Its exact body and aligned 107-instruction signature occur at 34 locations across 31 COM overlays and SRUN_A/M/X. Caller +0x3804 and all three RTS exits were confirmed. Supplier/authorship remain unresolved; it is not confirmed Sega. The scan also corrected SRUN_A.P +0x4BBC: BNE +0x4BC4 reaches +0x4C00 beyond the old RTS +0x4BFE, so the true shared extent is `[0x4BBC,0x4D22)`; the earlier BLOCKED outcome and zero parks remain.
- Next — The queue selects `COM_10.P +0x3B40` with no earlier dated-log entry. Claim it before analysis; preserve suspected shared/vendor bytes.


- State — 2026-11-28. `COM_10.P +0x3B40` was closed as DEDUP_SKIPPED with zero parks; it is the exact 62-byte alias of `SRUN_A.P [0x30A6,0x30E4)`, SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`.
- Evidence — Full-file inventory hashes and all three BSR.W callers (+0xB6,+0x102,+0x17C) were confirmed. The prior all-input scan found 34 exact copies and 35 aligned 15-instruction signatures. This adds no authorship evidence.
- Next — Check the dated logs and claim `COM_10.P +0x3B7E`; preserve the shared bytes.


- State — 2026-11-28. `COM_10.P +0x3B7E` is PARTIAL at park 1; true extent `[0x3B7E,0x3BE8)`, 106 bytes, SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`.
- Evidence — JSR caller +0x88 and all branch/return targets were checked. Exact body appears in 30 COM overlays; the aligned 27-instruction signature appears at 34 locations, including COM_50 and SRUN_A/M/X. This corrects the previous `SRUN_A.P +0x30E4` report: its exact bytes remain unique, but its aligned signature is 27 instructions at 34 locations, not 29 at 32 COM overlays. Ownership remains unresolved.
- Next — Queue selects `COM_10.P +0x9004`; check dated logs and claim it before analysis. Preserve suspected shared/vendor code.


- State — 2026-11-28. `COM_10.P +0x9004` closed as DEDUP_SKIPPED with zero parks; true extent `[0x9004,0x9036)`, 50 bytes, SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`, exactly matches `SRUN_A.P +0x4D90`.
- Evidence — RTS +0x9034 and all three callers were verified: absolute JSRs at +0x92/+0xC6 to `$FF9004` map to overlay offset +0x9004 under base `$FF0000`; BSR.W +0x2D74 also targets +0x9004. The prior scan found 35 exact copies and 43 aligned signature starts. The absolute calls are overlay calls, not BIOS calls.
- Next — Queue selects `COM_10.P +0x9054`; check dated logs and claim before analysis. Preserve suspected shared/vendor code.


- State — 2026-11-28. `COM_10.P +0x9054` closed as DEDUP_SKIPPED with zero parks; 22 bytes `[0x9054,0x906A)`, SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`, exactly equal to `SRUN_A.P +0x4DE0`.
- Evidence — Tail JMP `$FFE000` at +0x9064 defines the boundary; absolute caller +0x116 maps `$FF9054` to overlay offset +0x9054. Prior 46-input scan found 43 exact copies and aligned four-instruction signatures. No new ownership evidence.
- Next — Check dated logs and claim `COM_10.P +0x906A`; preserve suspected shared/runtime bytes.


- State — 2026-11-28. `COM_10.P +0x906A` is PARTIAL at park 1; span `[0x906A,0x90A8)`, 62 bytes, SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`.
- Evidence — Caller +0x9054, poll loop and 8-byte/0x1FF8-byte copy paths were checked. The exact body occurs in 30 COM overlays; its aligned 14-instruction signature occurs at 43 locations, including SRUN_A/M/X. Likely shared sound/Z80 support; supplier is unconfirmed.
- Next — Queue selects `COM_10.P +0x90A8`; check all dated logs and claim before analysis. Preserve suspected shared/vendor bytes.


- State — 2026-11-28. `COM_10.P +0x90A8` closed DEDUP_SKIPPED at zero parks after correcting the EOF window to `[0x90A8,0x90D6)`, 46 bytes, SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`.
- Evidence — Exact alias of `SRUN_A.P +0x4E34`; RTS +0x90D4 and caller +0x9072 verified. Prior scan found 43 copies and aligned 17-instruction signatures. No new ownership evidence.
- Next — Queue selects `COM_11.P +0x0102`; check dated logs and claim before analysis.


- State — 2026-11-28. `COM_11.P +0x0102` closed DEDUP_SKIPPED at zero parks; 32 bytes `[0x0102,0x0122)`, SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`, exactly matches screened `COM_10.P +0x0102`.
- Evidence — Inventory hash, BSR.W caller +0x0030 and RTS +0x0120 were checked. The prior scan found 30 exact COM copies and 40 aligned templates; this alias adds no ownership evidence.
- Next — Check dated logs and claim `COM_11.P +0x0122` before analysis.


- State — 2026-11-28. `COM_11.P +0x0122` closed DEDUP_SKIPPED at zero parks; the provisional range to +0x0224 was corrected to `[0x0122,0x01EE)`, 204 bytes, SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`.
- Evidence — It is byte-identical to screened `COM_10.P +0x0122`; caller +0x0040 and RTS +0x01EC verified. Prior scan found 26 exact bodies and 31 aligned template hits. No new attribution evidence.
- Next — Check dated logs and claim `COM_11.P +0x0224` before analysis.


- State — 2026-11-28. `COM_11.P +0x0224` was closed as `DEDUP_SKIPPED`; parks remain zero.
- Evidence — Its 30-byte body exactly matches the screened `COM_10.P +0x0224` and `SRUN_A.P [0x053A,0x0558)` handler; SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`. Caller, loop, and RTS boundaries were checked; no repeat scan was needed.
- Next — Check dated logs and claim `COM_11.P +0x157C` before analysis.



- State — 2026-11-28. `COM_11.P +0x157C` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — The 46-byte range `[0x157C,0x15AA)` exactly matches `COM_10.P +0x157C` and `SRUN_A.P [0x1910,0x193E)`, SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`. Caller +0x178 and RTS +0x15A8 were verified; the prior 33-copy scan was not repeated.
- Next — Check dated logs and claim `COM_11.P +0x15AA` before analysis.



- State — 2026-11-28. `COM_11.P +0x15AA` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its 52-byte range `[0x15AA,0x15DE)` exactly matches the screened COM_10.P and SRUN_A.P dispatcher, SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`. The conditional branch, both RTS exits and caller +0x84 were verified; existing cross-image counts were reused.
- Next — Check dated logs and claim `COM_11.P +0x2D12` before analysis.



- State — 2026-11-28. `COM_11.P +0x2E54` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — The 34-byte range `[0x2E54,0x2E76)` exactly matches screened `COM_10.P +0x2E54`, SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`. Caller +0x112 and RTS +0x2E74 were verified; prior shared-code counts were reused.
- Next — Check dated logs and claim `COM_11.P +0x2F7C` before analysis.



- State — 2026-11-28. `COM_11.P +0x2F7C` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its 12-byte body exactly matches screened `COM_10.P +0x2F7C` and `SRUN_A.P +0x42C4`, SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`. All four callers and RTS +0x2F86 were verified; prior copy count was reused.
- Next — Check dated logs and claim `COM_11.P +0x325C` before analysis.



- State — 2026-11-28. `COM_11.P +0x325C` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its 58-byte range `[0x325C,0x3296)` exactly matches `COM_10.P +0x325C` and `SRUN_A.P +0x45A4`, SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`. Caller +0x3BC6 and RTS +0x3294 were verified; the prior 35-copy count was reused.
- Next — Check dated logs and claim `COM_11.P +0x3784` before analysis.



- State — 2026-11-28. `COM_11.P +0x3784` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its 162-byte range `[0x3784,0x3826)` exactly matches the screened COM_10 routine, SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`. Conditional paths and returns, nested callees, caller +0x8C and inventory were checked; prior exact/signature counts were reused.
- Next — Check dated logs and claim `COM_11.P +0x3826` before analysis.



- State — 2026-11-28. `COM_11.P +0x3826` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — The 70-byte range `[0x3826,0x386C)` matches the screened COM_10.P and `SRUN_A.P [0x4B6E,0x4BB4)`, SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`. Caller +0x3818 and RTS +0x386A were verified; the prior 35-copy count was reused.
- Next — Check dated logs and claim `COM_11.P +0x386C` before analysis.



- State — 2026-11-28. `COM_11.P +0x386C` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — The 8-byte body exactly matches screened `COM_10.P +0x386C` and `SRUN_A.P +0x4BB4`, SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`. Caller +0x3846 and RTS +0x3872 were verified; prior copy/signature counts were reused.
- Next — Check dated logs and claim `COM_11.P +0x3874` before analysis.



- State — 2026-11-28. `COM_11.P +0x3874` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — The corrected 358-byte range `[0x3874,0x39DA)` exactly matches COM_10.P and `SRUN_A.P [0x4BBC,0x4D22)`, SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`. Branch paths, three returns, callers and inventory were checked; prior full scan was reused.
- Next — Check dated logs and claim `COM_11.P +0x3B40` before analysis.



- State — 2026-11-28. `COM_11.P +0x3B40` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its 62-byte range `[0x3B40,0x3B7E)` exactly matches `COM_10.P +0x3B40` and `SRUN_A.P +0x30A6`, SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`. All three BSR.W callers and RTS were verified; the prior 34-copy scan was reused.
- Next — Check dated logs and claim `COM_11.P +0x3B7E` before analysis.



- State — 2026-11-28. `COM_11.P +0x3B7E` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its corrected 106-byte range `[0x3B7E,0x3BE8)` exactly matches screened COM_10.P, SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`. Branch/loop paths, caller +0x88 and RTS +0x3BE6 were checked; previous copy/signature counts were reused.
- Next — Check dated logs and claim `COM_11.P +0x9004` before analysis.



- State — 2026-11-28. `COM_11.P +0x9004` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its 50-byte range `[0x9004,0x9036)` exactly matches COM_10.P and `SRUN_A.P [0x4D90,0x4DC2)`, SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`. `$FF9004` callers map to overlay offset +0x9004 at base `$FF0000`; BSR.W caller +0x2D74 also verified. Prior scan was reused.
- Next — Check dated logs and claim `COM_11.P +0x9054` before analysis.



- State — 2026-11-28. `COM_11.P +0x9054` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its 22-byte range `[0x9054,0x906A)` matches screened COM_10.P and `SRUN_A.P [0x4DE0,0x4DF6)`, SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`. Caller `$FF9054` maps to overlay offset +0x9054; tail JMP +0x9064 was verified; prior scan was reused.
- Next — Check dated logs and claim `COM_11.P +0x906A` before analysis.



- State — 2026-11-28. `COM_11.P +0x906A` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — Its 62-byte range `[0x906A,0x90A8)` matches screened COM_10.P, SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`. The `$A11100` polling loop, caller +0x9054 and RTS +0x90A6 were checked; existing scan counts were reused.
- Next — Check dated logs and claim `COM_11.P +0x90A8` before analysis.



- State — 2026-11-28. `COM_11.P +0x90A8` closed as `DEDUP_SKIPPED`; park count remains zero.
- Evidence — The corrected 46-byte range `[0x90A8,0x90D6)` matches screened COM_10.P and `SRUN_A.P +0x4E34`, SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`. Caller +0x9072 and RTS +0x90D4 were verified; prior scan evidence was reused.
- Next — Check dated logs and claim `COM_12.P +0x0102` before analysis.

- State — 2026-11-28. COM_12.P +0x0102 closed as DEDUP_SKIPPED; park count remains zero.
- Evidence — Its 32-byte body [0x0102,0x0122) is byte-identical to COM_10.P and COM_11.P; SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90. Caller +0x0030 and RTS +0x0120 were verified; prior scan evidence was reused.
- Next — Read the queue and dated logs, then claim COM_12.P +0x0122 in the shared helper checkout.

- State — 2026-11-28. COM_12.P +0x0122 closed as DEDUP_SKIPPED; park count remains zero.
- Evidence — The corrected 204-byte range [0x0122,0x01EE) matches COM_10.P and COM_11.P; SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903. Caller +0x0040 and RTS +0x01EC were verified; prior scan evidence was reused.
- Next — Read the queue and dated logs, then claim COM_12.P +0x0224 in the shared helper checkout.

- State — 2026-11-28. COM_12.P +0x0224 closed as DEDUP_SKIPPED; park count remains zero.
- Evidence — The corrected 30-byte range [0x0224,0x0242) matches COM_10.P and COM_11.P; SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12. All listed callers and RTS +0x0240 were verified; prior scan evidence was reused.
- Next — Read the queue and dated logs, then claim COM_12.P +0x157C in the shared helper checkout.

- State — 2026-11-28. COM_12.P +0x157C closed as DEDUP_SKIPPED; park count remains zero.
- Evidence — Its 46-byte range [0x157C,0x15AA) matches COM_10.P and SRUN_A.P +0x1910; SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31. Caller +0x0178 and RTS +0x15A8 were verified; prior scan evidence was reused.
- Next — Read the queue and dated logs, then claim COM_12.P +0x15AA in the shared helper checkout.

- State — 2026-11-28. COM_12.P +0x15AA closed as DEDUP_SKIPPED; park count remains zero.
- Evidence — The corrected 52-byte range [0x15AA,0x15DE) matches COM_10.P, COM_11.P and SRUN_A.P +0x193E; SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c. Both RTS exits, branch target and caller +0x0084 were verified.
- Next — Read the queue and dated logs, then claim COM_12.P +0x2D12 in the shared helper checkout.

- State — 2026-11-28. COM_12.P +0x2D12 closed as DEDUP_SKIPPED; park count remains zero.
- Evidence — Its 8-byte range [0x2D12,0x2D1A) matches COM_10.P, COM_11.P and SRUN_A.P +0x405A; SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e. Caller +0x000E and RTS +0x2D18 were verified.
- Next — Read the queue and dated logs, then claim COM_12.P +0x2E54 in the shared helper checkout.

- State — 2026-11-28. COM_12.P +0x2E54 closed as DEDUP_SKIPPED; park count remains zero.
- Evidence — Its 34-byte range [0x2E54,0x2E76) matches COM_10.P and COM_11.P; SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909. Caller +0x0112 and RTS +0x2E74 were verified; prior scan evidence was reused.
- Next — Read the queue and dated logs, then claim COM_12.P +0x2F7C in the shared helper checkout.

- State — 2026-11-28. COM_12.P +0x2F7C closed as DEDUP_SKIPPED; park count remains zero.
- Evidence — Its 12-byte range [0x2F7C,0x2F88) matches COM_10.P, COM_11.P and SRUN_A.P +0x42C4; SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa. All four callers, branch loop and RTS +0x2F86 were verified.
- Next — Read the queue and dated logs, then claim COM_12.P +0x325C in the shared helper checkout.


- State — 2026-11-28. `COM_12.P +0x325C` closed as `DEDUP_SKIPPED`; total game-authored matches remains 17 and park count remains zero.
- Evidence — Exact `[0x325C,0x3296)` 58-byte body matches COM_10.P, COM_11.P and SRUN_A.P +0x45A4; SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`. Caller +0x3BC6 and RTS +0x3294 verified; prior 35-copy scan reused.
- Next — Read the dated ledger and claim `COM_12.P +0x3784` in the shared helper checkout.


- State — 2026-11-28. `COM_12.P +0x3784` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 162-byte range `[0x3784,0x3826)` matches COM_10.P and COM_11.P; SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`. Both RTS exits and caller +0x008C verified; prior 34-copy scan reused.
- Next — Check the dated ledger and claim `COM_12.P +0x3826` in the shared helper checkout.


- State — 2026-11-28. `COM_12.P +0x3B40` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 62-byte body `[0x3B40,0x3B7E)` matches COM_10.P, COM_11.P and SRUN_A.P +0x30A6; SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`. All three callers and RTS +0x3B7C verified; prior 34-copy scan reused.
- Next — Check the dated ledger and claim `COM_12.P +0x3B7E` in the shared helper checkout.


- State — 2026-11-28. `COM_12.P +0x3B7E` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 106-byte range `[0x3B7E,0x3BE8)` matches COM_10.P and COM_11.P; SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`. Caller and branch/loop/RTS paths verified; prior 30-copy scan reused.
- Next — Check the dated ledger and claim `COM_12.P +0x9004` in the shared helper checkout.


- State — 2026-11-28. `COM_12.P +0x9004` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — The 50-byte range `[0x9004,0x9036)` matches COM_10.P, COM_11.P and SRUN_A.P +0x4D90; SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`. All three callers and overlay mapping verified; prior 35-copy scan reused.
- Next — Check the dated ledger and claim `COM_12.P +0x9054` in the shared helper checkout.


- State — 2026-11-28. `COM_12.P +0x906A` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 62-byte range `[0x906A,0x90A8)` matches COM_10.P and COM_11.P; SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`. Poll loop, caller +0x9054 and RTS +0x90A6 verified; prior scan reused.
- Next — Check the dated ledger and claim `COM_12.P +0x90A8` in the shared helper checkout.


- State — 2026-11-28. `COM_12.P +0x90A8` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — The 46-byte range `[0x90A8,0x90D6)` matches COM_10.P, COM_11.P and SRUN_A.P +0x4E34; SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`. Caller +0x9072 and RTS +0x90D4 verified; prior scan reused.
- Next — Check the dated ledger and claim `COM_13.P +0x0102` in the shared helper checkout.


- State — 2026-11-28. `COM_13.P +0x0102` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 32-byte range `[0x0102,0x0122)` matches COM_10.P, COM_11.P and COM_12.P; SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`. Caller +0x0030 and RTS +0x0120 verified; prior scan reused.
- Next — Check the dated ledger and claim `COM_13.P +0x0122` in the shared helper checkout.


- State — 2026-11-28. `COM_13.P +0x0122` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its corrected 204-byte range `[0x0122,0x01EE)` matches COM_10.P, COM_11.P and COM_12.P; SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`. Caller +0x0040 and terminal RTS verified; prior scan reused.
- Next — Check the dated ledger and claim `COM_13.P +0x0224` in the shared helper checkout.


- State — 2026-11-28. `COM_13.P +0x0224` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 30-byte range `[0x0224,0x0242)` matches COM_10.P, COM_11.P, COM_12.P and SRUN_A.P +0x053A; SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`. All eight callers, loop and RTS verified; prior scan reused.
- Next — Check the dated ledger and claim `COM_13.P +0x157C` in the shared helper checkout.


- State — 2026-11-28. `COM_13.P +0x157C` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 46-byte range `[0x157C,0x15AA)` matches COM_10.P, COM_11.P, COM_12.P and SRUN_A.P +0x1910; SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`. Caller +0x0178 and RTS +0x15A8 verified; prior scan reused.
- Next — Check the dated ledger and claim `COM_13.P +0x15AA` in the shared helper checkout.


- State — 2026-11-28. `COM_13.P +0x15AA` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 52-byte range `[0x15AA,0x15DE)` matches COM_10.P, COM_11.P, COM_12.P and SRUN_A.P +0x193E; SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`. Both RTS exits, branch and caller +0x0084 verified; prior scan reused.
- Next — Check the dated ledger and claim `COM_13.P +0x2D12` in the shared helper checkout.


- State — 2026-11-28. `COM_13.P +0x2D12` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 8-byte range `[0x2D12,0x2D1A)` matches COM_10.P, COM_11.P, COM_12.P and SRUN_A.P +0x405A; SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`. Caller +0x000E and RTS +0x2D18 verified; prior scan reused.
- Next — Check the dated ledger and claim `COM_13.P +0x2E54` in the shared helper checkout.


- State — 2026-11-28. `COM_13.P +0x2E54` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Its 34-byte range `[0x2E54,0x2E76)` matches COM_10.P, COM_11.P and COM_12.P; SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`. Caller +0x0112 and RTS +0x2E74 verified; prior scan reused.
- Next — Check the dated ledger and claim `COM_13.P +0x2F7C` in the shared helper checkout.

- State — 2026-11-28. `COM_13.P +0x2F7C` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Corrected extent `[0x2F7C,0x2F88)` is 12 bytes, SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`; exact alias of COM_10/11/12 and SRUN_A.P +0x42C4. BEQ loop, RTS, four callers and all five inventory hashes/lengths verified by lead and GPT-6 Luna medium helper; no broad rescan or decompilation.
- Next — Check dated logs and claim `COM_13.P +0x325C` in the shared helper checkout; queue lists caller +0x3BC6.

- State — 2026-11-28. `COM_13.P +0x325C` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Corrected extent `[0x325C,0x3296)` is 58 bytes, SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`; exact alias of COM_10/11/12 and SRUN_A.P +0x45A4. Its 18-instruction decode ends at RTS +0x3294; caller +0x3BC6 resolves to entry. All five inventory hashes/lengths verified; prior scan reused.
- Next — Check dated logs and claim `COM_13.P +0x3784` in the shared helper checkout; queue lists caller +0x008C.

- State — 2026-11-28. `COM_13.P +0x3784` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x3784,0x3826)` is the confirmed 162-byte extent, SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`; exact alias of COM_10/11/12. Its 37-instruction decode has RTS exits +0x3796/+0x3824 and in-range branches; caller +0x008C is JSR(PC). All four inventory hashes/lengths verified; prior scan reused.
- Next — Check dated logs and claim `COM_13.P +0x3826` in the shared helper checkout; queue lists caller +0x3818.

- State — 2026-11-28. `COM_13.P +0x386C` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x386C,0x3874)` is the confirmed 8-byte extent, SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`; exact alias of COM_10/11/12 and SRUN_A.P +0x4BB4. MOVE.B/MOVE.B/RTS decode and caller +0x3846 BSR.W were verified; all five inventory hashes/lengths match; prior scan reused.
- Next — Check dated logs and claim `COM_13.P +0x3874` in the shared helper checkout; queue lists caller +0x3804.

- State — 2026-11-28. `COM_13.P +0x3874` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Corrected extent `[0x3874,0x39DA)` is 358 bytes, SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`; exact alias across COM_10/11/12 and SRUN_A/M/X. Its 107-instruction decode has three RTS exits with branches contained; caller +0x3804 is BSR.W. All seven inventories match; prior scan reused.
- Next — Check dated logs and claim `COM_13.P +0x3B40` in the shared helper checkout; queue lists callers +0x00B6, +0x0102 and +0x017C.

- State — 2026-11-28. `COM_13.P +0x3B40` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x3B40,0x3B7E)` is the confirmed 62-byte extent, SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`; exact alias of COM_10/11/12 and SRUN_A.P +0x30A6. Its 15-instruction decode has an in-range branch and RTS +0x3B7C; all three BSR.W callers and five inventory hashes/lengths verified; prior scan reused.
- Next — Check dated logs and claim `COM_13.P +0x3B7E` in the shared helper checkout; queue lists caller +0x0088.

- State — 2026-11-28. `COM_13.P +0x3B7E` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Corrected extent `[0x3B7E,0x3BE8)` is 106 bytes, SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`; exact alias of COM_10/11/12, not SRUN_A.P +0x30E4. Its 27-instruction body, branch/loop bounds, RTS +0x3BE6, caller +0x0088 and five module inventory hashes/lengths were verified; prior scan reused.
- Next — Check dated logs and claim `COM_13.P +0x9004` in the shared helper checkout; queue lists callers +0x0092, +0x00C6 and +0x2D74.

- State — 2026-11-28. `COM_13.P +0x9004` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Corrected extent `[0x9004,0x9036)` is 50 bytes, SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`; exact alias of COM_10/11/12 and SRUN_A.P +0x4D90. Absolute callers +0x92/+0xC6 map from `$FF9004` under base `$FF0000`; caller +0x2D74 is BSR.W; RTS +0x9034. All five inventory hashes/lengths verified; prior scan reused.
- Next — Check dated logs and claim `COM_13.P +0x9054` in the shared helper checkout; queue lists caller +0x0116.

- State — 2026-11-28. `COM_13.P +0x9054` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x9054,0x906A)` is the confirmed 22-byte extent, SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`; exact alias of COM_10/11/12 and SRUN_A.P +0x4DE0. Caller +0x0116 maps `$FF9054` through overlay base `$FF0000`; tail JMP `$FFE000` at +0x9064; all five inventory hashes/lengths verified; prior scan reused.
- Next — Check dated logs and claim `COM_13.P +0x906A` in the shared helper checkout; queue lists caller +0x9054.

- State — 2026-11-28. `COM_13.P +0x906A` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x906A,0x90A8)` is the confirmed 62-byte extent, SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`; exact alias of COM_10/11/12. Caller +0x9054 is JSR(PC); the body calls +0x90A8, polls at +0x9076/+0x907E and returns at +0x90A6; all four inventory hashes/lengths verified; prior scan reused.
- Next — Check dated logs and claim `COM_13.P +0x90A8` in the shared helper checkout; queue lists caller +0x9072.

- State — 2026-11-28. `COM_13.P +0x90A8` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — EOF provisional window `[0x90A8,0xBD00)` (11,352 bytes; SHA-256 `2e389aa9bd65266d8c5e9662e3341c7177d401d5c76dcdc470989d2e1d4d8c0c`) corrected to `[0x90A8,0x90D6)`, 46 bytes, SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`; exact alias of COM_10/11/12 and SRUN_A.P +0x4E34. Caller +0x9072 and RTS +0x90D4 verified; all five inventories match; prior scan reused.
- Next — Check dated logs and claim `COM_14.P +0x102` in the shared helper checkout; queue lists caller +0x0030.
- State — 2026-11-28. `COM_14.P +0x0102` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x0102,0x0122)` is 32 bytes, SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`, byte-identical to COM_10/11/12/13; caller +0x0030 is BSR.W and RTS is +0x0120; all five inventories match. Prior exact-body scan reused.
- Next — Check dated logs and claim `COM_14.P +0x0122` in the shared helper checkout; queue lists caller +0x0040.
- State — 2026-11-28. `COM_14.P +0x0122` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Corrected `[0x0122,0x0224)` (258 bytes) to `[0x0122,0x01EE)` (204 bytes); SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`. Exact COM_10/11/12/13 alias; caller +0x0040, DBRA loop and RTS +0x01EC verified; prior 26-body/31-signature scan reused.
- Next — Check dated logs and claim `COM_14.P +0x0224` in the shared helper checkout; queue lists eight callers.
- State — 2026-11-28. `COM_14.P +0x0224` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x0224,0x0242)` is a 30-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x053A; SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`. All eight callers, six inventories, BEQ loop and RTS +0x0240 verified; prior scan reused.
- Next — Check dated logs and claim `COM_14.P +0x15AA` in the shared helper checkout; queue lists caller +0x0084.
- State — 2026-11-28. `COM_14.P +0x157C` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x157C,0x15AA)` is a 46-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x1910; SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`. Caller +0x0178 BSR.W and RTS +0x15A8 verified; six inventories match; prior 33-copy scan reused.
- Next — Check dated logs and claim `COM_14.P +0x15AA` in the shared helper checkout; queue lists caller +0x0084.
- State — 2026-11-28. `COM_14.P +0x15AA` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x15AA,0x15DE)` is a 52-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x193E; SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`. Caller +0x0084 JSR(PC), BEQ.W bypass, both RTS exits and six inventories verified; prior 35-body/43-signature scan reused.
- Next — Check dated logs and claim `COM_14.P +0x2D12` in the shared helper checkout; queue lists caller +0x000E.
- State — 2026-11-28. `COM_14.P +0x2D12` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x2D12,0x2D1A)` is eight bytes, SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`, byte-identical to COM_10/11/12/13 and SRUN_A.P +0x405A. Caller +0x000E JSR(PC); MOVE.L #$BD00,D0; RTS +0x2D18; six inventories verified; prior scan reused.
- Next — Check dated logs and claim `COM_14.P +0x2E54` in the shared helper checkout; queue lists caller +0x0112.
- State — 2026-11-28. `COM_14.P +0x2E54` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x2E54,0x2E76)` is 34 bytes, SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`, byte-identical to COM_10/11/12/13; caller +0x0112 is BSR.W and RTS is +0x2E74; five inventories match. Prior 31-body/43-signature scan reused.
- Next — Check dated logs and claim `COM_14.P +0x2F7C` in the shared helper checkout; queue lists four callers.
- State — 2026-11-28. `COM_14.P +0x2F7C` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x2F7C,0x2F88)` is 12 bytes, SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`, exact alias of COM_10/11/12/13 and SRUN_A.P +0x42C4. Four callers, six inventories, BEQ loop and RTS +0x2F86 verified; prior 43-copy scan reused.
- Next — Check dated logs and claim `COM_14.P +0x325C` in the shared helper checkout; queue lists caller +0x3BC6.
- State — 2026-11-28. `COM_14.P +0x325C` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — Corrected the provisional extent to `[0x325C,0x3296)`, 58 bytes, SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`; exact alias of COM_10/11/12/13 and SRUN_A.P +0x45A4. Caller +0x3BC6 and RTS +0x3294 verified; six inventories match; prior scan reused.
- Next — Check dated logs and claim `COM_14.P +0x3784` in the shared helper checkout; queue lists caller +0x008C.
- State — 2026-11-28. `COM_14.P +0x3784` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x3784,0x3826)` is 162 bytes, SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`, exact alias of COM_10/11/12/13. Caller +0x008C, both RTS exits, two internal BSR calls and five inventories verified; prior 34-copy scan reused.
- Next — Check dated logs and claim `COM_14.P +0x3826` in the shared helper checkout; queue lists caller +0x3818.
- State — 2026-11-28. `COM_14.P +0x3826` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x3826,0x386C)` is a 70-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x4B6E; SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`. Caller +0x3818, adjacent call +0x3846 and RTS +0x386A verified; six inventories match; prior 35-copy scan reused.
- Next — Check dated logs and claim `COM_14.P +0x386C` in the shared helper checkout; queue lists caller +0x3846.
- State — 2026-11-28. `COM_14.P +0x386C` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x386C,0x3874)` is an 8-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x4BB4, SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`; caller +0x3846 and RTS +0x3872 verified; six inventories match. The helper check preceded its formal claim and no budget was charged.
- Next — Check dated logs and claim `COM_14.P +0x3874` in the shared helper checkout; queue lists caller +0x3804.
- State — 2026-11-28. `COM_14.P +0x3874` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x3874,0x39DA)` is a 358-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E; SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`. Caller +0x3804, 107 instructions, all three RTS exits and all eight inventories verified; prior 34-copy scan reused.
- Next — Check dated logs and claim `COM_14.P +0x3B40` in the shared helper checkout; queue lists callers +0x00B6, +0x0102 and +0x017C.
- State — 2026-11-28. `COM_14.P +0x3B40` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x3B40,0x3B7E)` is a 62-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x30A6; SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`. All six inventories, three BSR.W callers, BNE.B +0x3B4C and RTS +0x3B7C verified; prior 34-copy scan reused.
- Next — Check dated logs and claim `COM_14.P +0x3B7E` in the shared helper checkout; queue lists caller +0x0088.
- State — 2026-11-28. `COM_14.P +0x3B7E` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x3B7E,0x3BE8)` is a 106-byte exact alias of COM_10/11/12/13, SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`; caller +0x0088, BNE/DBRA paths, RTS +0x3BE6 and six inventories verified. SRUN_A.P +0x30E4 is not byte-identical; prior 30-body/34-signature evidence reused.
- Next — Check dated logs and claim `COM_14.P +0x9004` in the shared helper checkout; queue lists callers +0x0092, +0x00C6 and +0x2D74.
- State — 2026-11-28. `COM_14.P +0x9004` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x9004,0x9036)` is a 50-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x4D90, SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`. Absolute JSRs +0x92/+0xC6 resolve through overlay base `$FF0000`; BSR.W +0x2D74 and RTS +0x9034 verified; six inventories match. Prior 35-body/43-signature scan reused.
- Next — Check dated logs and claim `COM_14.P +0x9054` in the shared helper checkout; queue lists caller +0x0116.
- State — 2026-11-28. `COM_14.P +0x9054` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x9054,0x906A)` is a 22-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x4DE0, SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`. Caller +0x0116 maps through `$FF0000`; JSR/LEA sequence and tail JMP `$FFE000` verified; six inventories match.
- Next — Check dated logs and claim `COM_14.P +0x906A` in the shared helper checkout; queue lists caller +0x9054.
- State — 2026-11-28. `COM_14.P +0x906A` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x906A,0x90A8)` is a 62-byte exact alias of COM_10/11/12/13, SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`. Caller +0x9054, adjacent call +0x9072, poll loop, RTS +0x90A6 and five COM inventories verified; SRUN_A/M/X match only the aligned signature.
- Next — Check dated logs and claim `COM_14.P +0x90A8` in the shared helper checkout; queue lists caller +0x9072.
- State — 2026-11-28. `COM_14.P +0x90A8` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x90A8,0x90D6)` is a 46-byte exact alias of COM_10/11/12/13 and SRUN_A.P +0x4E34; SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`. Caller +0x9072, RTS +0x90D4 and six inventories verified; prior scan reused.
- Next — Check dated logs and claim `COM_20.P +0x0102` in the shared helper checkout; queue lists caller +0x0030.
- State — 2026-11-28. `COM_20.P +0x0102` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — `[0x0102,0x0122)` is a 32-byte exact alias of COM_10/11/12/13/14, SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`; caller +0x0030, internal BSR.W to +0x3B40 and RTS +0x0120 verified; six inventories match.
- Next — Check dated logs and claim `COM_20.P +0x0122` in the shared helper checkout; queue lists caller +0x0040.
- State — 2026-11-28. `COM_20.P +0x0122` closed as `DEDUP_SKIPPED`; game-authored match count remains 17 and park count remains zero.
- Evidence — The provisional `[0x0122,0x0224)` window corrected to `[0x0122,0x01EE)`, 204 bytes, SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`; exact alias of COM_10/11/12/13/14. Caller +0x0040, DBRA +0x01BC→+0x01BA, RTS +0x01EC and six inventories verified.
- Next — Check dated logs and claim `COM_20.P +0x0224` in the shared helper checkout; queue lists eight callers.

## 2026-11-28 — COM_20 status-loop duplicate
- State — `COM_20.P [0x0224,0x0242)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 30-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x053A,0x0558)`; seven inventory records, eight callers, polling branch and RTS verified; existing scan reused.
- Next — Claim `COM_20.P +0x157C`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 state-copy helper duplicate
- State — `COM_20.P [0x157C,0x15AA)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 46-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x1910,0x193E)`; seven inventory records, caller, DBRA loop and RTS verified; existing scan reused.
- Next — Claim `COM_20.P +0x15AA`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 dispatcher duplicate
- State — `COM_20.P [0x15AA,0x15DE)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 52-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x193E,0x1972)`; seven inventory records, caller, branch bypass and both RTS exits verified; prior scan reused.
- Next — Claim `COM_20.P +0x2D12`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 constant helper duplicate
- State — `COM_20.P [0x2D12,0x2D1A)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 8-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x405A,0x4062)`; six COM inventory records, caller, constant load and RTS verified; prior scan reused.
- Next — Claim `COM_20.P +0x2E54`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 helper duplicate at +2E54
- State — `COM_20.P [0x2E54,0x2E76)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 34-byte exact alias of COM_10/11/12/13/14; six COM inventory records, caller +0x0112, five instructions and RTS verified; prior scan reused.
- Next — Claim `COM_20.P +0x2F7C`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 polling helper duplicate
- State — `COM_20.P [0x2F7C,0x2F88)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 12-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x42C4,0x42D0)`; seven inventory records, four callers, polling loop and RTS verified; prior scan reused.
- Next — Claim `COM_20.P +0x325C`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 routine duplicate at +325C
- State — `COM_20.P [0x325C,0x3296)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — Corrected 58-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x45A4,0x45DE)`; seven inventory records, caller and RTS verified; prior scan reused.
- Next — Claim `COM_20.P +0x3784`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 dispatch routine duplicate
- State — `COM_20.P [0x3784,0x3826)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 162-byte exact alias of COM_10/11/12/13/14; six COM inventory records, caller, internal targets and both RTS exits verified; prior scan reused.
- Next — Claim `COM_20.P +0x3826`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 table-walk helper duplicate
- State — `COM_20.P [0x3826,0x386C)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 70-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x4B6E,0x4BB4)`; seven inventory records, caller, internal branches/call and RTS verified; prior scan reused.
- Next — Claim `COM_20.P +0x386C`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 byte helper duplicate at +386C
- State — `COM_20.P [0x386C,0x3874)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 8-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x4BB4,0x4BBC)`; seven inventory records, caller, two byte moves and RTS verified; prior scan reused.
- Next — Claim `COM_20.P +0x3874`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 dispatch routine duplicate at +3874
- State — `COM_20.P [0x3874,0x39DA)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 358-byte exact alias of COM_10/11/12/13/14, SRUN_A/M/X; nine inventory records, caller, in-range branches and three RTS exits verified; prior scan reused.
- Next — Claim `COM_20.P +0x3B40`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 initializer duplicate at +3B40
- State — `COM_20.P [0x3B40,0x3B7E)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 62-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x30A6,0x30E4)`; seven inventory records, three callers, branch and RTS verified; prior scan reused.
- Next — Claim `COM_20.P +0x3B7E`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 shared body duplicate at +3B7E
- State — `COM_20.P [0x3B7E,0x3BE8)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 106-byte exact alias of COM_10/11/12/13/14; six COM inventories, caller, branch/loop paths and RTS verified; SRUN_A aligned body differs.
- Next — Claim `COM_20.P +0x9004`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 overlay helper duplicate at +9004
- State — `COM_20.P [0x9004,0x9036)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 50-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x4D90,0x4DC2)`; seven inventory records, two absolute callers via `$FF0000`, relative caller and RTS verified.
- Next — Claim `COM_20.P +0x9054`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 trampoline duplicate at +9054
- State — `COM_20.P [0x9054,0x906A)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 22-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x4DE0,0x4DF6)`; seven inventories, absolute caller mapping and all transfer instructions verified.
- Next — Claim `COM_20.P +0x906A`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 polling helper duplicate at +906A
- State — `COM_20.P [0x906A,0x90A8)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 62-byte exact alias of COM_10/11/12/13/14; six COM inventories, caller, internal call, poll loop and RTS verified; SRUN_A/M/X only align by signature.
- Next — Claim `COM_20.P +0x90A8`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_20 reset helper duplicate at +90A8
- State — `COM_20.P [0x90A8,0x90D6)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 46-byte exact alias of COM_10/11/12/13/14 and SRUN_A.P `[0x4E34,0x4E62)`; seven inventory records, caller and RTS verified; prior scan reused.
- Next — Claim `COM_21.P +0x0102`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 handler duplicate at +0102
- State — `COM_21.P [0x0102,0x0122)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 32-byte exact alias of COM_10/11/12/13/14/20; seven COM inventory records, caller, internal BSR and RTS verified; prior scan reused.
- Next — Claim `COM_21.P +0x0122`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 initializer duplicate at +0122
- State — `COM_21.P [0x0122,0x01EE)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — Corrected 204-byte exact alias of COM_10/11/12/13/14/20; seven COM inventories, caller, DBRA loop and RTS verified; prior scan reused.
- Next — Claim `COM_21.P +0x0224`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 polling helper duplicate at +0224
- State — `COM_21.P [0x0224,0x0242)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 30-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x053A,0x0558)`; eight inventory records, eight callers, poll loop and RTS verified.
- Next — Claim `COM_21.P +0x157C`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 state-copy helper duplicate at +157C
- State — `COM_21.P [0x157C,0x15AA)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 46-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x1910,0x193E)`; eight inventories, caller, DBRA loop and RTS verified.
- Next — Claim `COM_21.P +0x15AA`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 dispatcher duplicate at +15AA
- State — `COM_21.P [0x15AA,0x15DE)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 52-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x193E,0x1972)`; eight inventories, caller, both branch paths and returns verified.
- Next — Claim `COM_21.P +0x2D12`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 constant-return helper duplicate at +2D12
- State — `COM_21.P [0x2D12,0x2D1A)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — Eight-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x405A,0x4062)`; eight inventory records, caller and RTS verified.
- Next — Claim `COM_21.P +0x2E54`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 status helper duplicate at +2E54
- State — `COM_21.P [0x2E54,0x2E76)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 34-byte exact alias of COM_10/11/12/13/14/20; all 46 executable-candidate inventories, caller and five-instruction RTS-terminated body verified; prior aligned scan reused.
- Next — Claim `COM_21.P +0x2F7C`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 status poll helper duplicate at +2F7C
- State — `COM_21.P [0x2F7C,0x2F88)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 12-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x42C4,0x42D0)`; all 46 executable-candidate inventories, four callers, loop and RTS verified.
- Next — Claim `COM_21.P +0x325C`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 shared helper duplicate at +325C
- State — `COM_21.P [0x325C,0x3296)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — Corrected 58-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x45A4,0x45DE)`; inventories, caller, branch and RTS verified.
- Next — Claim `COM_21.P +0x3784`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 dispatch routine duplicate at +3784
- State — `COM_21.P [0x3784,0x3826)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 162-byte exact alias of COM_10/11/12/13/14/20; all 46 executable-candidate inventories, caller, internal calls, branch bounds and both RTS exits verified.
- Next — Claim `COM_21.P +0x3826`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 table-walk helper duplicate at +3826
- State — `COM_21.P [0x3826,0x386C)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 70-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x4B6E,0x4BB4)`; inventories, caller, branch, internal call and RTS verified.
- Next — Claim `COM_21.P +0x386C`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 byte helper duplicate at +386C
- State — `COM_21.P [0x386C,0x3874)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — Eight-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x4BB4,0x4BBC)`; all 46 inventories, caller, two MOVE.B operations and RTS verified.
- Next — Claim `COM_21.P +0x3874`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 shared dispatcher duplicate at +3874
- State — `COM_21.P [0x3874,0x39DA)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 358-byte exact alias across COM_10/11/12/13/14/20, SRUN_A/M/X; inventories, caller, branch bounds, three RTS exits and absence of internal calls verified.
- Next — Claim `COM_21.P +0x3B40`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 shared initializer duplicate at +3B40
- State — `COM_21.P [0x3B40,0x3B7E)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 62-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x30A6,0x30E4)`; all 46 inventories, three callers, branch and RTS verified.
- Next — Claim `COM_21.P +0x3B7E`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 record-walk body duplicate at +3B7E
- State — `COM_21.P [0x3B7E,0x3BE8)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 106-byte exact alias of COM_10/11/12/13/14/20; all 46 inventories, caller, BNE/DBRA, indirect JSR and RTS verified; SRUN_A.P +0x30E4 remains signature-only.
- Next — Claim `COM_21.P +0x9004`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 overlay helper duplicate at +9004
- State — `COM_21.P [0x9004,0x9036)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 50-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x4D90,0x4DC2)`; all 46 inventories, three callers, overlay mapping and RTS verified.
- Next — Claim `COM_21.P +0x9054`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 overlay trampoline duplicate at +9054
- State — `COM_21.P [0x9054,0x906A)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 22-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x4DE0,0x4DF6)`; inventories, overlay caller mapping and transfers verified.
- Next — Claim `COM_21.P +0x906A`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 polling helper duplicate at +906A
- State — `COM_21.P [0x906A,0x90A8)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 62-byte exact COM_10/11/12/13/14/20 alias; all 46 inventories, caller, adjacent internal call, poll loop and RTS verified; SRUN_A/M/X are signature-only.
- Next — Claim `COM_21.P +0x90A8`; ownership remains unresolved and no decompilation was performed.

## 2026-11-28 — COM_21 reset helper duplicate at +90A8
- State — `COM_21.P [0x90A8,0x90D6)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17, with zero parks.
- Evidence — 46-byte exact alias of COM_10/11/12/13/14/20 and SRUN_A.P `[0x4E34,0x4E62)`; inventories, caller and RTS verified.
- Next — Claim `COM_22.P +0x0102`; ownership remains unresolved and no decompilation was performed.


## 2026-11-28 — COM_22 handler alias at +0102
- State — `COM_22.P [0x0102,0x0122)` closed `DEDUP_SKIPPED`; game-authored matched count remains 17 and park count remains zero.
- Evidence — 32-byte exact alias of COM_10/11/12/13/14/20/21; all 46 executable-candidate inventories, caller +0x0030, internal BSR.W to +0x3B40 and RTS +0x0120 verified; helper and lead agree.
- Next — Claim `COM_22.P +0x0122`; ownership remains unresolved and no decompilation was performed.


## 2026-11-28 — COM_22 setup routine operand variant at +0122
- State — `COM_22.P [0x0122,0x01EE)` closed `PARTIAL`; park count is 1; game-authored matched count remains 17.
- Evidence — 204 bytes, SHA-256 `41f10cbfdd3fb55d9f031793e598dee00d9e7e9f6df83756c33f005d83552897`; exact at COM_22/COM_34 +0x0122; 31-instruction template across 31 COM overlays; one operand byte differs from screened COM_10/11/12/13/14/20/21 body at +0x0141 (`AE` vs `A6`); all inventories and control flow verified.
- Next — Claim `COM_22.P +0x0224`; retry +0x0122 only if new source/supplier or runtime evidence explains the `$FFA4AE`/`$FFA4A6` address difference.


## 2026-11-28 — COM_22 polling helper alias at +0224
- State — `COM_22.P [0x0224,0x0242)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 30-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x053A; all 46 inventories, caller +0x004C, BEQ loop and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x157C`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 state-copy helper alias at +157C
- State — `COM_22.P [0x157C,0x15AA)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 46-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x1910; all 46 inventories, caller +0x0178, DBRA and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x15AA`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 dispatcher alias at +15AA
- State — `COM_22.P [0x15AA,0x15DE)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 52-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x193E; all 46 inventories, caller +0x0084, BEQ paths and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x2D12`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 constant-return helper alias at +2D12
- State — `COM_22.P [0x2D12,0x2D1A)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 8-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x405A; all 46 inventories and caller +0x000E verified by lead and helper.
- Next — Claim `COM_22.P +0x2E54`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 helper alias at +2E54
- State — `COM_22.P [0x2E54,0x2E76)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 34-byte exact alias of COM_10/11/12/13/14/20/21; all 46 inventories, caller +0x0112 and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x2F7C`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 polling helper alias at +2F7C
- State — `COM_22.P [0x2F7C,0x2F88)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 12-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x42C4; all 46 inventories, four callers, BEQ loop and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x325C`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 shared helper alias at +325C
- State — `COM_22.P [0x325C,0x3296)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 58-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x45A4; all 46 inventories, caller +0x3BC6, branch and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x3784`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 dispatcher alias at +3784
- State — `COM_22.P [0x3784,0x3826)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 162-byte exact alias of COM_10/11/12/13/14/20/21; all 46 inventories, caller +0x008C, internal calls, branch bounds and RTS exits verified by lead and helper.
- Next — Claim `COM_22.P +0x3826`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 table-walk helper alias at +3826
- State — `COM_22.P [0x3826,0x386C)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 70-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x4B6E; all 46 inventories, caller +0x3818, branch/internal call, loops and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x386C`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 byte helper alias at +386C
- State — `COM_22.P [0x386C,0x3874)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 8-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x4BB4; all 46 inventories, caller +0x3846, instructions and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x3874`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 dispatcher alias at +3874
- State — `COM_22.P [0x3874,0x39DA)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 358-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A/M/X counterparts; all 46 inventories, caller +0x3804, branch bounds and three RTS exits verified by lead and helper.
- Next — Claim `COM_22.P +0x3B40`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 initializer alias at +3B40
- State — `COM_22.P [0x3B40,0x3B7E)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 62-byte exact alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x30A6; all 46 inventories, three callers, branch and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x3B7E`; ownership remains unknown and no decompilation was performed.


## 2026-11-28 — COM_22 record-walk routine alias at +3B7E
- State — `COM_22.P [0x3B7E,0x3BE8)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence — 106-byte exact alias of COM_10/11/12/13/14/20/21; SRUN_A +0x30E4 is signature-only; all 46 inventories, caller, BNE/DBRA, indirect JSR and RTS verified by lead and helper.
- Next — Claim `COM_22.P +0x9004`; ownership remains unknown and no decompilation was performed.

## 2026-11-28 - COM_22 overlay helper alias at +9004
- State - `COM_22.P [0x9004,0x9036)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence - Exact 50-byte alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x4D90; all 46 inventories, callers and RTS boundary verified by lead and helper.
- Next - Claim `COM_22.P +0x9054`; ownership remains unknown and no decompilation was performed.

## 2026-11-28 - COM_22 overlay trampoline alias at +9054
- State - `COM_22.P [0x9054,0x906A)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence - Exact 22-byte alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x4DE0; all 46 inventories, caller mapping and transfers verified by lead and helper.
- Next - Claim `COM_22.P +0x906A`; ownership remains unknown and no decompilation was performed.

## 2026-11-28 - COM_22 Z80-loader routine alias at +906A
- State - `COM_22.P [0x906A,0x90A8)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence - Exact 62-byte alias of COM_10/11/12/13/14/20/21; SRUN_A/M/X are signature-only; all 46 inventories, caller, poll loop, copies and RTS verified by lead and helper.
- Next - Claim `COM_22.P +0x90A8`; ownership remains unknown and no decompilation was performed.

## 2026-11-28 - COM_22 reset helper alias at +90A8
- State - `COM_22.P [0x90A8,0x90D6)` closed `DEDUP_SKIPPED`; park count remains zero for this identity; game-authored matched count remains 17.
- Evidence - Exact 46-byte alias of COM_10/11/12/13/14/20/21 and SRUN_A.P +0x4E34; all 46 inventories, caller and RTS verified by lead and helper.
- Next - Claim `COM_23.P +0x00AC`; ownership remains unknown and no decompilation was performed.

## 2026-11-28 - COM_23 copy-clear initializer at +00AC
- State - `COM_23.P [0x00AC,0x00C8)` closed `PARTIAL`; park count is now one; game-authored matched count remains 17.
- Evidence - 28 bytes copy 128 bytes from $200000 to $FFB852 and clear the first word; exact body at COM_23/COM_24 +0xAC, aligned size signature at nine starts; no authorship evidence.
- Next - Claim `COM_23.P +0x00C8`; revisit this partial only with new attributable source or runtime/caller evidence.

## 2026-11-28 - COM_23 startup-control routine at +00C8
- State - `COM_23.P [0x00C8,0x00E8)` closed `PARTIAL`; park count is now one; game-authored matched count remains 17.
- Evidence - 32-byte routine calls +0x2FE6/+0x35EA/$FF8942, manipulates SR/device state and returns; exact body in COM_23/COM_24; aligned size signature at 40 starts; authorship unconfirmed.
- Next - Claim `COM_23.P +0x00E8`; revisit this partial only with attributable source or materially new runtime/caller evidence.

## 2026-11-28 - COM_23 overlay initializer at +00E8
- State - `COM_23.P [0x00E8,0x0184)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 156-byte linear initializer with six calls and RTS; exact body in COM_23/COM_24; aligned size signature at eight starts; ownership/source match unconfirmed.
- Next - Claim `COM_23.P +0x01BA`; revisit this partial only with attributable source or materially new runtime/caller evidence.

## 2026-11-29 - COM_23 hardware-state helper at +01BA
- State - `COM_23.P [0x01BA,0x01E8)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 46-byte helper writes mapped values and fills eight bytes; exact body in COM_23/COM_24; aligned size signature at 40 starts; ownership unconfirmed.
- Next - Claim `COM_23.P +0x01E8`; revisit this partial only with attributable source or materially new runtime/caller evidence.

## 2026-11-29 - COM_23 hardware-value poll at +01E8
- State - `COM_23.P [0x01E8,0x01F8)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 16-byte routine polls $FFB8F4 until it changes; exact body in COM_23/COM_24, generic size signature at 10 starts including SRUN_S; ownership unconfirmed.
- Next - Claim `COM_23.P +0x17F6`; revisit this partial only with attributable source or materially new runtime/caller evidence.

## 2026-11-29 - COM_23 table-copy initializer at +17F6
- State - `COM_23.P [0x17F6,0x1824)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 46-byte routine copies eight longs and clears two flags; exact body in COM_23/COM_24, size signature at 43 starts including SRUN_A/M/X; ownership unconfirmed.
- Next - Claim `COM_23.P +0x1824`; revisit this partial only with attributable source or materially new runtime/caller evidence.

## 2026-11-29 - COM_23 indirect dispatcher at +1824
- State - `COM_23.P [0x1824,0x1858)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 52-byte dispatcher has two returns, a flag-controlled loop and an indirect table call; exact body in COM_23/COM_24, size signature at 43 starts including SRUN_A/M/X; ownership unconfirmed.
- Next - Claim `COM_23.P +0x2FE6`; revisit this partial only with attributable source or materially new runtime/caller evidence.

## 2026-11-29 - COM_23 overlay memory-clear helper at +2FE6
- State - `COM_23.P [0x2FE6,0x3010)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 42-byte helper clears 6 KiB and four strided words; exact body at eight COM overlay starts; ownership/source match unconfirmed.
- Next - Claim `COM_23.P +0x3010`; revisit this partial only with attributable source or materially new runtime/caller evidence.

## 2026-11-29 - COM_23 callback walker at +3010
- State - `COM_23.P [0x3010,0x3064)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 84-byte routine processes 48 callback records and updates state; exact only in COM_23/COM_24; source match and ownership unconfirmed.
- Next - Claim `COM_23.P +0x34A8`; revisit this partial only with attributable source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 constant-return helper at +34A8
- State - `COM_23.P [0x34A8,0x34B0)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 8-byte `MOVE.L #$B200,D0; RTS` body is exact at eight COM overlay positions; generic aligned size signature appears 1,920 times; source and ownership remain unresolved. All 46 executable inventory lengths and hashes validate.
- Next - Check the dated log and claim `COM_23.P +0x35EA` (caller +0x00D8); revisit this partial only with attributable source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 hardware-register initializer at +35EA
- State - `COM_23.P [0x35EA,0x360C)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 34-byte initializer is exact at eight COM overlay positions; its aligned mnemonic/size signature appears at 43 starts, including SRUN_A/M/X. No source-level match or ownership attribution. All 46 inventory hashes and lengths validate.
- Next - Check dated logs and claim `COM_23.P +0x36C2` (callers +0x003C/+0x0050/+0x012E/+0x3538); revisit this partial only on attributable source/supplier or materially new caller/runtime evidence.


## 2026-11-29 - COM_23 status-poll helper at +36C2
- State - `COM_23.P [0x36C2,0x36CE)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 12-byte helper SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa` is the previously screened COM_22 +0x2F7C/SRUN_A +0x42C4 poll; 43 exact copies. Four callers checked; no new attribution.
- Next - Check dated logs and claim `COM_23.P +0x3980` (caller +0x3042); revisit alias only with attributable supplier/source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 seed-mixing helper at +3980
- State - `COM_23.P [0x3980,0x39BA)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 58-byte helper updates `$FFB918` using a zero-seed fallback and `$FFB8F4`; exact body only in COM_23/COM_24, aligned instruction-size signature at 43 starts including SRUN_A/M/X. Source and ownership unresolved.
- Next - Check dated logs and claim `COM_23.P +0x3EBA` (caller +0x006C); revisit this partial only with attributable source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 48-record handler at +3EBA
- State - `COM_23.P [0x3EBA,0x3F36)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 124-byte routine checks state, processes 48 records from `$FFC800` or `$FFDF80`, calls +0x3F84/+0x3F36, and returns. Exact body/signature only COM_23/COM_24; source and ownership unresolved.
- Next - Check dated logs and claim `COM_23.P +0x3F36` (caller +0x3F28); revisit this partial only with attributable source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 table walker at +3F36
- State - `COM_23.P [0x3F36,0x3F7C)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 70-byte, 18-instruction nested-loop routine calls +0x3F7C; exact only in COM_23/COM_24, aligned size signature at 43 starts including SRUN_A/M/X. Source/ownership unresolved.
- Next - Check dated logs and claim `COM_23.P +0x3F7C` (caller +0x3F56); revisit this partial only with attributable source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 byte-helper alias at +3F7C
- State - `COM_23.P [0x3F7C,0x3F84)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 8-byte helper is exact with COM_22 +0x386C and was previously screened; caller +0x3F56 confirmed, no new provenance.
- Next - Check dated logs and claim `COM_23.P +0x3F84` (caller +0x3F14); revisit only with attributable source/supplier or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 object-processing routine at +3F84
- State - `COM_23.P [0x3F84,0x4078)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 244-byte routine reads object records, validates ranges, updates output attributes, and has sentinel/normal RTS exits. Exact body/signature only COM_23/COM_24. Behavior appears game-specific; source/ownership remain unproven.
- Next - Check dated logs and claim `COM_23.P +0x88C4` (callers +0x0072/+0x350A); revisit only with attributable source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 setup routine at +88C4
- State - `COM_23.P [0x88C4,0x88F6)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 50-byte interrupt/device setup writes `$FFB842-$FFB845` and `$FFB8D2`; exact only COM_23/COM_24, while similar instruction-size pattern uses different registers in other modules. Source/ownership unresolved.
- Next - Check dated logs and claim `COM_23.P +0x8942` (caller +0x00DC); revisit only with attributable source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 trampoline alias at +8942
- State - `COM_23.P [0x8942,0x8958)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 22-byte trampoline is byte-identical to screened COM_22 +0x9054 and SRUN_A +0x4DE0; absolute caller +0x00DC verified; no new attribution.
- Next - Check dated logs and claim `COM_23.P +0x8958` (caller +0x8942); revisit only with attributable source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 Z80-transfer helper at +8958
- State - `COM_23.P [0x8958,0x8996)` closed `PARTIAL`; park count is one; game-authored matched count remains 17.
- Evidence - 62-byte helper requests the Z80 bus, polls readiness, copies a small header plus 0x1FF8 bytes into Z80 RAM. Exact only in COM_23/COM_24; size signature at 43 starts. Shared vendor/runtime role is likely but unconfirmed; preserve.
- Next - Check dated logs and claim `COM_23.P +0x8996` (caller +0x8960); revisit this partial only with attributable supplier/source or materially new runtime/caller evidence.


## 2026-11-29 - COM_23 Z80-reset alias at +8996
- State - `COM_23.P [0x8996,0x89C4)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 46-byte Z80 reset helper is byte-identical to screened COM_22 +0x90A8 and SRUN_A +0x4E34; caller +0x8960 verified; no new ownership evidence.
- Next - Check dated logs and claim `COM_24.P +0x00AC` (callers +0x0054/+0x0132/+0x353C); revisit the alias only with attributable supplier/source evidence.


## 2026-11-29 - COM_24 helper alias at +00AC
- State - `COM_24.P [0x00AC,0x00C8)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 28-byte body is exact with COM_23 +0x00AC in prior attempt `20261128-com23-00ac-luna6m-01`; three callers/all 46 inventory entries rechecked; no new attribution.
- Next - Check dated logs and claim `COM_24.P +0x00C8` (caller +0x0030); revisit the alias only with attributable source/supplier evidence.


## 2026-11-29 - COM_24 helper alias at +00C8
- State - `COM_24.P [0x00C8,0x00E8)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 32-byte body is exact with COM_23 +0x00C8 in attempt `20261128-com23-00c8-luna6m-01`; caller +0x0030/all 46 inventory entries rechecked; no new attribution.
- Next - Check dated logs and claim `COM_24.P +0x00E8` (caller +0x0040); revisit only with attributable source/supplier evidence.

## 2026-11-29 - COM_24 +00E8 alias
- State - `COM_24.P [0x00E8,0x0184)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 156-byte body SHA-256 `7a5473df481811cf7fa53e54856c84920c6182706b84e4f8a11c9618363f5b4b` exactly matches COM_23 +0x00E8 attempt `20261128-com23-00e8-luna6m-01`; its eight-start aligned scan already included COM_24. Lead and GPT-6 Luna medium helper verified caller +0x0040 and all 46 inventory hashes/lengths.
- Next - Check dated logs and claim `COM_24.P +0x01BA` (caller +0x017E); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +01BA alias
- State - `COM_24.P [0x01BA,0x01E8)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 46-byte body SHA-256 `c10a72024a371ffe7bc7fea26c31b3478a595ca0e0d1aea2568c318d8c220f6c` exactly matches COM_23 +0x01BA attempt `20261129-com23-01ba-luna6m-01`; its 40-start aligned scan already included COM_24. Lead and GPT-6 Luna medium helper verified caller +0x017E and all 46 inventory hashes/lengths.
- Next - Check dated logs and claim `COM_24.P +0x01E8` (callers +0x004C/+0x012A/+0x350E/+0x3512/+0x3516/+0x351A/+0x3534/+0x3558); catalog has 948 candidates and 17 accepted match entries.

## 2026-11-29 - COM_24 +01E8 alias
- State - `COM_24.P [0x01E8,0x01F8)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 16-byte body SHA-256 `be14084aeee3b3ace94b41bf9443a9a1f3f37ade9caf67cf7d0cf76ea14c2ab8` exactly matches COM_23 +0x01E8 attempt `20261129-com23-01e8-luna6m-01`; prior ten-start aligned scan included COM_24. Lead and GPT-6 Luna medium helper verified all eight callers and all 46 inventory hashes/lengths.
- Next - Check dated logs and claim `COM_24.P +0x17F6` (caller +0x0136); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +17F6 alias
- State - `COM_24.P [0x17F6,0x1824)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 46-byte body SHA-256 `562f879be0eb77c50bd482d8dba95138ea587823f0f2f4667782294eb1520d10` exactly matches COM_23 +0x17F6 attempt `20261129-com23-17f6-luna6m-01`; prior scan already included COM_24. Lead and GPT-6 Luna medium helper verified caller +0x0136 and all 46 inventory hashes/lengths.
- Next - Check dated logs and claim `COM_24.P +0x1824` (caller +0x0064); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +1824 dispatcher alias
- State - `COM_24.P [0x1824,0x1858)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 52-byte body SHA-256 `fc7dffc03004d13f836bc167e9d421575243413dce7158c765772d2966c08eef` exactly matches COM_23 +0x1824 attempt `20261129-com23-1824-luna6m-01`; prior 43-start signature scan included COM_24. Caller +0x0064 and both RTS exits verified; the jump table begins at +0x1858 outside the function. All 46 inventory hashes/lengths match.
- Next - Check dated logs and claim `COM_24.P +0x2FE6` (callers +0x00C8/+0x013A); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +2FE6 overlay alias
- State - `COM_24.P [0x2FE6,0x3010)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 42-byte body SHA-256 `6ab0d8b1f7865be6cdb6dbbe6cd481f2c682ab4dcb447abc06a99c77d6eaf481` exactly matches COM_23 +0x2FE6 attempt `20261129-com23-2fe6-luna6m-01`; prior scan found the same body at eight locations. Both callers and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x3010` (caller +0x0068); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +3010 callback walker alias
- State - `COM_24.P [0x3010,0x3064)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 84-byte body SHA-256 `08b8c445d5fcd8b2e7dbcf7bccdf47d0bbc82f2cd94df81623d47b10f0a767f0` exactly matches COM_23 +0x3010 attempt `20261129-com23-3010-luna6m-01`; prior scan found the body/signature only in COM_23/24. Caller and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x34A8` (caller +0x000E); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +34A8 constant-return alias
- State - `COM_24.P [0x34A8,0x34B0)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - Eight-byte body SHA-256 `7ed9e4f6cd7021a551b5829ed08b75ecc23e1a1f40bd3232fe058f7954e4cc9d` exactly matches COM_23 +0x34A8 attempt `20261129-com23-34a8-luna6m-01`; prior exact-body search included COM_24. Caller +0x000E and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x35EA` (caller +0x00D8); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +35EA shared setup alias
- State - `COM_24.P [0x35EA,0x360C)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 34-byte body SHA-256 `0a4713f1c394b8dc2c793d2c1c544fd4c19af9507a4e65f1153dcb1a6b7f91ba` exactly matches COM_23 +0x35EA attempt `20261129-com23-35ea-luna6m-01`; prior scan found eight exact copies including COM_24. Caller +0x00D8 and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x36C2` (callers +0x003C/+0x0050/+0x012E/+0x3538); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +36C2 common polling alias
- State - `COM_24.P [0x36C2,0x36CE)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 12-byte body SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa` matches COM_22 +0x2F7C and the prior COM_23 attempt `20261129-com23-36c2-luna6m-01`; all 43 prior copies include COM_24. Four callers and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x3980` (caller +0x3042); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +3980 state-mixing alias
- State - `COM_24.P [0x3980,0x39BA)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 58-byte body SHA-256 `2e175e80aa3619112e52c3a2b8912d8f5aeafd8c22d5f8d847090a6065932e81` exactly matches COM_23 +0x3980 attempt `20261129-com23-3980-luna6m-01`; prior 43-start aligned scan included COM_24/SRUN_A/M/X. Caller +0x3042 and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x3EBA` (caller +0x006C); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +3EBA record-handler alias
- State - `COM_24.P [0x3EBA,0x3F36)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 124-byte body SHA-256 `74f63b246fbe4eb70f2e2b651362341c7f3f7b669893e4352c535fb8945c25c5` exactly matches COM_23 +0x3EBA attempt `20261129-com23-3eba-luna6m-01`; prior scan found only COM_23/24. Caller, both RTS exits and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x3F36` (caller +0x3F28); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +3F36 table-walker alias
- State - `COM_24.P [0x3F36,0x3F7C)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 70-byte body SHA-256 `034498408f9fa82830336b0b43d09d162c68b0b6f15e953a2b250064b7b99395` exactly matches COM_23 +0x3F36 attempt `20261129-com23-3f36-luna6m-01`; the prior exact/signature scan included COM_24. Caller and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x3F7C` (caller +0x3F56); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +3F84 alias review
- State - `COM_24.P [0x3F84,0x4078)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 244-byte body SHA-256 `f91bb17b3705fb17cdc3a3a6cd2714b55ac00f78ecf13999262710c1fdca65a5` matches COM_23 attempt `20261129-com23-3f84-luna6m-01`; prior full scan included COM_24. Caller +0x3F14 and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x88C4` (callers +0x0072/+0x350A); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +88C4 alias review
- State - `COM_24.P [0x88C4,0x88F6)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 50-byte body SHA-256 `d54e992ecd6f6479635808286eda5c7d45686ae828fc70e084e0238774b01f34` matches COM_23 attempt `20261129-com23-88c4-luna6m-01`; prior exact/signature scans included COM_24. Both callers and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x8942` (caller +0x00DC); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +8942 trampoline alias
- State - `COM_24.P [0x8942,0x8958)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 22-byte SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682` matches COM_23, COM_22 +0x9054 and SRUN_A +0x4DE0; prior scan included all 46 executable inputs. Caller +0x00DC verified as absolute JSR.
- Next - Check dated logs and claim `COM_24.P +0x8958` (caller +0x8942); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +8958 support alias
- State - `COM_24.P [0x8958,0x8996)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 62-byte SHA-256 `35ce74ebe2b3d1e073765278cc15f57422bb16a74ecb6f72e0d559586ccbe597` matches COM_23 attempt `20261129-com23-8958-luna6m-01`; prior signature scan included COM_24 and SRUN_A/M/X. Caller +0x8942 and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_24.P +0x8996` (caller +0x8960); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_24 +8996 reset-helper alias
- State - `COM_24.P [0x8996,0x89C4)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 46-byte SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170` matches COM_23, COM_22 +0x90A8 and SRUN_A +0x4E34; prior evidence covered COM_24. Caller +0x8960 and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_30.P +0x0102` (caller +0x0030); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +0102 shared handler alias
- State - `COM_30.P [0x0102,0x0122)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 32-byte SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90` matches screened COM_10/11/12/13/14/20/21/22 aliases. Caller +0x0030 and all 46 inventory hashes/lengths verified; BIOS result did not identify source.
- Next - Check dated logs and claim `COM_30.P +0x0122` (caller +0x0040); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +0122 initializer alias
- State - `COM_30.P [0x0122,0x01EE)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 204-byte SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903` matches the screened COM initializer; prior scan found 26 exact bodies and 31 aligned signatures. Caller, DBRA loop, RTS, and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_30.P +0x0224` (eight direct callers); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +0224 status-loop alias
- State - `COM_30.P [0x0224,0x0242)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 30-byte SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12` matches screened COM/SRUN_A bodies; all eight callers, loop/RTS boundary and 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_30.P +0x157C` (caller +0x0178); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +157C state-copy alias
- State - `COM_30.P [0x157C,0x15AA)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 46-byte SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31` matches the screened COM/SRUN_A helper; caller +0x0178, RTS, and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_30.P +0x15AA` (caller +0x0084); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +15AA dispatcher alias
- State - `COM_30.P [0x15AA,0x15DE)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 52-byte SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c` matches screened COM/SRUN_A dispatcher; caller, branch paths, exits and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_30.P +0x2D12` (caller +0x000E); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +2D12 constant-helper alias
- State - `COM_30.P [0x2D12,0x2D1A)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - Eight-byte SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e` matches screened COM/SRUN_A helpers; caller +0x000E, RTS +0x2D18, and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_30.P +0x2E54` (caller +0x0112); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +2E54 setup alias
- State - `COM_30.P [0x2E54,0x2E76)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 34-byte SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909` matches screened COM helpers; prior scan found 31 exact bodies/43 signatures. Caller, RTS and all 46 inventory hashes/lengths verified.
- Next - Check dated logs and claim `COM_30.P +0x2F7C` (callers +0x003C/+0x0050/+0x0170/+0x2DA2); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +2F7C status-poll helper alias
- State - `COM_30.P [0x2F7C,0x2F88)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 12-byte SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa` matches the screened COM_22/23/24 helper. Four callers verified; prior 43-copy scan reused; no new ownership evidence.
- Next - Check dated logs and claim `COM_30.P +0x325C` (caller +0x3BC6); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +325C shared routine alias
- State - `COM_30.P [0x325C,0x3296)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 58-byte SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b` matches screened COM_20.P +0x325C. Caller, 18 instructions, RTS, and COM_30 inventory identity verified; prior seven-input scan reused.
- Next - Check dated logs and claim `COM_30.P +0x3784` (caller +0x008C); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +3784 shared dispatcher alias
- State - `COM_30.P [0x3784,0x3826)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 162-byte SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136` matches screened COM_20/21/22.P +0x3784. Caller, internal calls, branch/loop bounds, and RTS exits verified; prior 34-copy scan reused.
- Next - Check dated logs and claim `COM_30.P +0x3826` (caller +0x3818); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +3826 table-walk helper alias
- State - `COM_30.P [0x3826,0x386C)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 70-byte SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc` matches screened COM_20/21/22 and SRUN_A helper. Caller, internal branch/call, RTS and inventory identity verified; prior 35-copy scan reused.
- Next - Check dated logs and claim `COM_30.P +0x386C` (caller +0x3846); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +386C byte helper alias
- State - `COM_30.P [0x386C,0x3874)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 8-byte SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b` matches screened COM_20/21/22 and SRUN_A helpers. Caller, two MOVE.B instructions, RTS and inventory identity verified; prior all-46 inventory scan reused.
- Next - Check dated logs and claim `COM_30.P +0x3874` (caller +0x3804); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +3874 shared routine alias
- State - `COM_30.P [0x3874,0x39DA)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 358-byte SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370` matches screened COM and SRUN_A/M/X routines. Caller, 107 instructions, branch bounds, RTS exits, and COM_30 inventory identity verified; prior 34-copy scan reused.
- Next - Check dated logs and claim `COM_30.P +0x3B40` (callers +0x00B6/+0x0102/+0x017C); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +3B40 initializer alias
- State - `COM_30.P [0x3B40,0x3B7E)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 62-byte SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121` matches screened COM_20/21/22 and SRUN_A initializer. Three callers, branch, RTS, and COM_30 inventory identity verified; prior 34-copy scan reused.
- Next - Check dated logs and claim `COM_30.P +0x3B7E` (caller +0x0088); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +3B7E COM routine alias
- State - `COM_30.P [0x3B7E,0x3BE8)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 106-byte SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a` matches screened COM_20/21/22. SRUN_A +0x30E4 is similar but byte-different. Caller, branch/loop, indirect-call, BSR, RTS and inventory identity verified; prior COM scan reused.
- Next - Check dated logs and claim `COM_30.P +0x9004` (callers +0x0092/+0x00C6/+0x2D74); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +9004 overlay helper alias
- State - `COM_30.P [0x9004,0x9036)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 50-byte SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88` matches screened COM and SRUN_A helpers. Eight instructions, three callers, absolute overlay mapping, RTS, and inventory identity verified; prior 35-body/43-signature scan reused.
- Next - Check dated logs and claim `COM_30.P +0x9054` (caller +0x0116); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +9054 overlay trampoline alias
- State - `COM_30.P [0x9054,0x906A)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 22-byte SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682` matches COM/SRUN_A trampolines. Absolute caller mapping, internal transfers, and inventory identity verified; prior COM_20/21/22 scan reused.
- Next - Check dated logs and claim `COM_30.P +0x906A` (caller +0x9054); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +906A COM poll helper alias
- State - `COM_30.P [0x906A,0x90A8)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 62-byte SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011` matches screened COM_20/21/22. Caller, adjacent JSR, poll loop, RTS, and inventory verified; SRUN_A/M/X are signature-only.
- Next - Check dated logs and claim `COM_30.P +0x90A8` (caller +0x9072); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_30 +90A8 reset helper alias
- State - `COM_30.P [0x90A8,0x90D6)` closed `DEDUP_SKIPPED`; zero parks; game-authored matched count remains 17.
- Evidence - 46-byte SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170` matches COM_20/21/22 and SRUN_A helpers. Caller, 17-instruction body, RTS, and inventory verified; prior alias scan reused.
- Next - Check dated logs and claim `COM_31.P +0x0102` (caller +0x0030); candidate catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +0102 interrupt handler alias
- State - COM_31.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 32-byte SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90 matches COM_10.P +0x0102. Caller, seven-instruction body, RTS, and inventory verified; prior 30-body/40-template scan applies.
- Next - Check dated logs and claim COM_31.P +0x0122 (caller +0x0040); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +0122 initializer alias
- State - COM_31.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 204-byte SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903 matches screened COM overlays. Caller, 31-instruction boundary, RTS, and inventory verified; prior 26-body/31-signature scan applies.
- Next - Check dated logs and claim COM_31.P +0x0224 (eight callers); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +0224 status helper alias
- State - COM_31.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 30-byte SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12 matches COM_30.P and SRUN_A.P. Eight callers, loop, RTS, and inventory verified; prior alias scan applies.
- Next - Check dated logs and claim COM_31.P +0x157C (caller +0x0178); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +157C state-copy helper alias
- State - COM_31.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 46-byte SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31 matches COM_30.P and SRUN_A.P. Caller, nine-instruction extent, DBRA, RTS, and inventory verified; prior 33-copy scan applies.
- Next - Check dated logs and claim COM_31.P +0x15AA (caller +0x0084); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +15AA state dispatcher alias
- State - COM_31.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 52-byte SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c matches screened COM/SRUN_A bodies. Caller, branch paths, returns, and inventory verified; prior 35-body/43-signature scan applies.
- Next - Check dated logs and claim COM_31.P +0x2D12 (caller +0x000E); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +2D12 constant helper alias
- State - COM_31.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; corrected park count is zero; game-authored matched count remains 17.
- Evidence - 8-byte SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e matches COM_30.P and SRUN_A.P. Caller, MOVE.L/RTS, and inventory verified; the queue counter now uses only structured outcomes.
- Next - Check dated logs and claim COM_31.P +0x2E54 (caller +0x0112); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +2E54 vector setup alias
- State - COM_31.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 34-byte SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909 matches screened COM setup code. Caller, five instructions, RTS, and inventory verified; prior 31-body/43-signature scan applies.
- Next - Check dated logs and claim COM_31.P +0x2F7C (four callers); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +2F7C CD status helper alias
- State - COM_31.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 12-byte SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa matches screened COM_22/23/24/30 aliases. Four callers, BTST/BEQ loop, RTS, and inventory verified; prior 43-copy scan applies.
- Next - Check dated logs and claim COM_31.P +0x325C (caller +0x3BC6); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +325C seed-mix helper alias
- State - COM_31.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 58-byte SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b matches COM_20/30. Caller, 18 instructions, RTS, and inventory verified; prior scan applies.
- Next - Check dated logs and claim COM_31.P +0x3784 (caller +0x008C); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +3784 dispatcher alias
- State - COM_31.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 162-byte SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136 matches COM_20/21/22. Caller, 37 instructions, branch/loop paths, internal calls, RTS exits, and inventory verified; prior 34-copy scan applies.
- Next - Check dated logs and claim COM_31.P +0x3826 (caller +0x3818); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +3826 table-walk helper alias
- State - COM_31.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 70-byte SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc matches COM_20/30 and SRUN_A. Caller, 18 instructions, branch/internal call targets, RTS, inventory, and prior scan verified.
- Next - Check dated logs and claim COM_31.P +0x386C (caller +0x3846); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +386C indexed-byte helper alias
- State - COM_31.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 8-byte SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b matches COM_10/20/21/22/30 and SRUN_A. Caller, body, RTS, inventory, and prior scan verified.
- Next - Check dated logs and claim COM_31.P +0x3874 (caller +0x3804); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +3874 shared dispatcher alias
- State - COM_31.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 358-byte SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370 matches COM_10/20/30 and SRUN_A/M/X. Caller, 107-instruction extent, RTS exits, inventory, and prior scan verified; COM_10 ownership remains unresolved.
- Next - Check dated logs and claim COM_31.P +0x3B40 (three callers); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +3B40 initializer alias
- State - COM_31.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 62-byte SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121 matches COM_10/20/30 and SRUN_A. Three callers, branch, RTS, inventory, and prior scan verified.
- Next - Check dated logs and claim COM_31.P +0x3B7E (caller +0x0088); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +3B7E overlay routine alias
- State - COM_31.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 106-byte SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a matches COM_10/20/30. Caller, branch/call/loop paths, RTS, inventory, and prior scan verified; SRUN_A is signature-only and COM_10 ownership remains unresolved.
- Next - Check dated logs and claim COM_31.P +0x9004 (three callers); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +9004 overlay handler alias
- State - COM_31.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 50-byte SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88 matches COM_20/30 and SRUN_A. Three caller mappings, 8 instructions, RTS, inventory, and prior scan verified.
- Next - Check dated logs and claim COM_31.P +0x9054 (caller +0x0116); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +9054 overlay tail wrapper alias
- State - COM_31.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 22-byte SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682 matches COM_20/30 and SRUN_A. Absolute caller mapping, body, tail jump, inventory, and prior scan verified.
- Next - Check dated logs and claim COM_31.P +0x906A (caller +0x9054); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +906A shared support alias
- State - COM_31.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 62-byte SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011 matches COM_20/30. Caller, internal call, poll loop, RTS, inventory, and prior scan verified; SRUN_A/M/X are signature-only.
- Next - Check dated logs and claim COM_31.P +0x90A8 (caller +0x9072); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_31 +90A8 helper alias
- State - COM_31.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 46-byte SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170 matches COM_10/20/30 and SRUN_A. Caller, 17-instruction body, RTS, inventory, and prior scan verified.
- Next - Check dated logs and claim COM_32.P +0x0102 (caller +0x0030); catalog has 948 entries and 17 accepted match entries.

## 2026-11-29 - COM_32 +0102 COM overlay handler alias
- State - COM_32.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks; game-authored matched count remains 17.
- Evidence - 32-byte SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90 matches COM_10/31. Caller, seven instructions, internal calls, RTS, inventory, and prior 30-body/40-template scan verified; no SRUN occurrence.
- Next - Check dated logs and claim COM_32.P +0x0122 (caller +0x0040); catalog has 948 entries and 17 accepted match entries.


## 2026-11-29 — COM_32 +0x0122 alias disposition

- State - COM_32.P [0x0122,0x01EE) closed DEDUP_SKIPPED; game-authored matches remain 17.
- Evidence - 204 bytes exactly match COM_10/30/31.P +0x0122; the caller, 31-instruction decode, RTS, file inventory hash and separate COM_22 operand variant were verified.
- Next - Check the dated logs for COM_32.P +0x0224 before dispatch; retain unknown ownership and do not decompile the alias.


## 2026-11-29 — COM_32 +0x0224 alias disposition

- State - COM_32.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 30-byte body matches the screened COM poll routine, including SRUN_A.P +0x053A, SRUN_X.P +0x0302 and SRUN_M.PRG +0x05F6; callers, loop, RTS and inventory were verified.
- Next - Check dated logs for COM_32.P +0x157C (caller +0x0178) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_32 +0x157C alias disposition

- State - COM_32.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 46-byte state-copy helper matches screened COM_30/31 and SRUN_A aliases; its caller, DBRA loop, RTS and inventory identity were verified.
- Next - Check dated logs for COM_32.P +0x15AA (caller +0x0084) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_32 +0x15AA alias disposition

- State - COM_32.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 52-byte state dispatcher matches screened COM_30/31 and SRUN_A aliases; its caller, both branch paths, return exits and inventory were verified.
- Next - Check dated logs for COM_32.P +0x2D12 (caller +0x000E) before dispatch; COM_10 authorship remains PARTIAL and unresolved.


## 2026-11-29 — COM_32 +0x2D12 alias disposition

- State - COM_32.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The eight-byte constant helper matches screened COM_30/31 and SRUN_A aliases; its caller, RTS, bytes and inventory identity were verified.
- Next - Check dated logs for COM_32.P +0x2E54 (caller +0x0112) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_32 +0x2E54 alias disposition

- State - COM_32.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 34-byte setup helper exactly matches screened COM_10/30/31; caller, five-instruction body, RTS and inventory were verified.
- Next - Check dated logs for COM_32.P +0x2F7C (callers +0x003C/+0x0050/+0x0170/+0x2DA2) before dispatch; ownership remains unresolved.


## 2026-11-29 — COM_32 +0x2F7C alias disposition

- State - COM_32.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - This 12-byte status-poll loop exactly matches screened COM helpers; all four callers, the branch loop, RTS and inventory were verified.
- Next - Check dated logs for COM_32.P +0x325C (caller +0x3BC6) before dispatch; the prior 43-copy scan applies.


## 2026-11-29 — COM_32 +0x325C alias disposition

- State - COM_32.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 58-byte support routine exactly matches screened COM_20/30/31; its BSR caller, 18-instruction decode, RTS and inventory were verified.
- Next - Check dated logs for COM_32.P +0x3784 (caller +0x008C) before dispatch; reuse existing alias evidence.


## 2026-11-29 — COM_32 +0x3784 alias disposition

- State - COM_32.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 162-byte dispatcher matches screened COM_20/21/22/30/31; caller, internal calls, return paths and inventory were verified.
- Next - Check dated logs for COM_32.P +0x3826 (caller +0x3818) before dispatch; reuse the prior 34-copy scan.


## 2026-11-29 — COM_32 +0x3826 alias disposition

- State - COM_32.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 70-byte table-walk helper matches screened COM_20/30/31 and SRUN_A; caller, branch paths, internal call, RTS and inventory were verified.
- Next - Check dated logs for COM_32.P +0x386C (caller +0x3846) before dispatch; reuse the prior 35-copy scan.


## 2026-11-29 — COM_32 +0x386C alias disposition

- State - COM_32.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its eight-byte indexed-byte helper matches screened COM_10/20/30/31 and SRUN_A; the BSR caller, instructions, RTS and inventory were verified.
- Next - Check dated logs for COM_32.P +0x3874 (caller +0x3804) before dispatch; reuse the prior 43-copy/45-template scan.


## 2026-11-29 — COM_32 +0x3874 alias disposition

- State - COM_32.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 358-byte dispatcher matches screened COM_10/20/30/31 and SRUN_A/M/X; caller, 107-instruction decode, RTS exits and inventory were verified.
- Next - Check dated logs for COM_32.P +0x3B40 (callers +0x00B6/+0x0102/+0x017C); COM_10 authorship remains PARTIAL.


## 2026-11-29 — COM_32 +0x3B40 alias disposition

- State - COM_32.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 62-byte initializer exactly matches screened COM_10/20/30/31 and SRUN_A; three callers, branch, RTS and inventory were verified.
- Next - Check dated logs for COM_32.P +0x3B7E (caller +0x0088) before dispatch; reuse the prior 34-copy/35-signature scan.


## 2026-11-29 — COM_32 +0x3B7E alias disposition

- State - COM_32.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 106-byte body matches screened COM_10/20/21/22/30/31; caller flow, near-match distinction and inventory were verified.
- Next - Check dated logs for COM_32.P +0x9004 (callers +0x0092/+0x00C6/+0x2D74) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_32 +0x9004 alias disposition

- State - COM_32.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 50-byte state helper matches screened COM_30/31 and SRUN_A; all three callers, RTS boundary and inventory were verified.
- Next - Check dated logs for COM_32.P +0x9054 (caller +0x0116) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_32 +0x9054 alias disposition

- State - COM_32.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 22-byte trampoline matches screened COM_20/21/22/30/31 and SRUN_A; absolute caller mapping and tail transfers were verified.
- Next - Check dated logs for COM_32.P +0x906A (caller +0x9054) before dispatch; reuse prior COM helper evidence.


## 2026-11-29 — COM_32 +0x906A alias disposition

- State - COM_32.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 62-byte polling and copy helper matches screened COM_20/21/22/30/31; caller, internal call and loops were verified.
- Next - Check dated logs for COM_32.P +0x90A8 (caller +0x9072) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_32 +0x90A8 alias disposition

- State - COM_32.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 46-byte Z80 reset helper matches screened COM_10/20/21/22/30/31 and SRUN_A; caller, NOP delay and RTS were verified.
- Next - Check dated logs for COM_33.P +0x0102 (caller +0x0030) before dispatch; reuse prior alias evidence.


## 2026-11-29 — COM_33 +0x0102 alias disposition

- State - COM_33.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 32-byte startup handler matches screened COM overlays; BSR caller, internal calls, RTS and inventory were verified.
- Next - Check dated logs for COM_33.P +0x0122 (caller +0x0040) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_33 +0x0122 alias disposition

- State - COM_33.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 204-byte initializer matches screened COM overlays; caller, DBRA loop, RTS, and COM_22 operand variant were checked.
- Next - Check dated logs for COM_33.P +0x0224 (eight callers) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_33 +0x0224 alias disposition

- State - COM_33.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 30-byte polling helper matches screened COM overlays and SRUN_A; eight callers, branch loop, and RTS were verified.
- Next - Check dated logs for COM_33.P +0x157C (caller +0x0178) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_33 +0x157C alias disposition

- State - COM_33.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 46-byte state-copy helper matches screened COM overlays and SRUN_A; caller, DBRA loop, RTS and inventory were verified.
- Next - Check dated logs for COM_33.P +0x15AA (caller +0x0084) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_33 +0x15AA alias disposition

- State - COM_33.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 52-byte state dispatcher matches screened COM overlays and SRUN_A; caller, branches, table dispatch and RTS were verified.
- Next - Check dated logs for COM_33.P +0x2D12 (caller +0x000E) before dispatch; preserve unresolved ownership.


## 2026-11-29 — COM_33 +0x2D12 alias disposition

- State - COM_33.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its eight-byte constant helper matches screened COM overlays and SRUN_A; caller, immediate value, RTS and inventory were verified.
- Next - Check dated logs for COM_33.P +0x2E54 (caller +0x0112) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x2E54 alias disposition

- State - COM_33.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 34-byte setup helper matches the screened COM overlays; caller, writes, RTS and inventory were verified.
- Next - Check dated logs for COM_33.P +0x2F7C (callers +0x003C/+0x0050/+0x0170/+0x2DA2) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x2F7C alias disposition

- State - COM_33.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 12-byte polling helper matches the screened overlays and SRUN_A; callers, loop, RTS and inventory were verified.
- Next - Check dated logs for COM_33.P +0x325C (caller +0x3BC6) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x325C alias disposition

- State - COM_33.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 58-byte seed-mix helper matches screened COM overlays and SRUN_A; caller, extent, hash and inventory were verified; supplier ownership remains unresolved.
- Next - Check dated logs for COM_33.P +0x3784 (caller +0x008C) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x3784 alias disposition

- State - COM_33.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 162-byte scan body matches screened COM overlays and prior SRUN_A/M/X locations; caller, nested calls, exits and inventory were verified; ownership remains unresolved.
- Next - Check dated logs for COM_33.P +0x3826 (caller +0x3818) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x3826 alias disposition

- State - COM_33.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 70-byte helper matches screened COM overlays and SRUN_A; caller, internal call, branches, RTS and inventory were verified.
- Next - Check dated logs for COM_33.P +0x386C (caller +0x3846) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x386C alias disposition

- State - COM_33.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its eight-byte copy helper matches screened COM overlays and SRUN_A; caller, instructions, RTS and inventory were verified.
- Next - Check dated logs for COM_33.P +0x3874 (caller +0x3804) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x3874 alias disposition

- State - COM_33.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 358-byte routine matches screened COM and SRUN_A/M/X copies; caller, instruction count, RTS exits and inventory were verified.
- Next - Check dated logs for COM_33.P +0x3B40 (callers +0x00B6/+0x0102/+0x017C) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x3B40 alias disposition

- State - COM_33.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 62-byte initializer matches screened COM and SRUN_A copies; three callers, branch, RTS and inventory were verified.
- Next - Check dated logs for COM_33.P +0x3B7E (caller +0x0088) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x3B7E alias disposition

- State - COM_33.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 106-byte routine matches screened COM overlays; SRUN_A is a similar non-identical body; caller, loop, indirect call, BSR and RTS were verified.
- Next - Check dated logs for COM_33.P +0x9004 (callers +0x0092/+0x00C6/+0x2D74) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x9004 alias disposition

- State - COM_33.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 50-byte setup helper matches screened COM overlays and SRUN_A; absolute overlay mappings, BSR caller, RTS and inventory were verified.
- Next - Check dated logs for COM_33.P +0x9054 (caller +0x0116) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x9054 alias disposition

- State - COM_33.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 22-byte load trampoline matches screened COM and SRUN_A; caller overlay mapping, transfer targets and inventory were verified.
- Next - Check dated logs for COM_33.P +0x906A (caller +0x9054) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x906A alias disposition

- State - COM_33.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 62-byte Z80 loader helper matches screened COM copies; SRUN_A/M/X are signature-only; caller, bus polling, transfer loops and inventory were verified.
- Next - Check dated logs for COM_33.P +0x90A8 (caller +0x9072) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_33 +0x90A8 alias disposition

- State - COM_33.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 46-byte Z80 reset helper matches screened COM and SRUN_A; caller, reset writes, NOP delay, RTS and inventory were verified.
- Next - Check dated logs for COM_34.P +0x0102 (caller +0x0030) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_34 +0x0102 alias disposition

- State - COM_34.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 32-byte startup handler matches screened COM overlays; caller, internal calls, RTS and inventory were verified.
- Next - Check dated logs for COM_34.P +0x0122 (caller +0x0040) before dispatch; preserve unresolved ownership.

## 2026-11-29 — COM_34 +0x0122 duplicate disposition

- State - COM_34.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 204-byte body is the COM_22 operand variant already found in the 46-input scan; helper execution was skipped as equivalent; ownership remains unresolved.
- Next - Check dated logs for COM_34.P +0x0224 (eight callers listed in HANDOFF) before dispatch; preserve the operand-variant note.


## 2026-11-29 COM_34 +0x0224 alias disposition

- State - COM_34.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 30-byte poll helper exactly matches screened COM and SRUN_A copies; eight callers, loop, RTS and inventory were verified.
- Next - Check dated logs for COM_34.P +0x157C (caller +0x0178) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x157C alias disposition

- State - COM_34.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 46-byte routine exactly matches screened COM and SRUN_A copies; caller, DBRA loop, RTS and inventory were verified.
- Next - Check dated logs for COM_34.P +0x15AA (84 callers) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x15AA alias disposition

- State - COM_34.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 52-byte dispatcher is in the prior 46-input exact scan; COM/SRUN aliases, caller and both returns are verified.
- Next - Check dated logs for COM_34.P +0x2D12 (caller +0x000E) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x2D12 alias disposition

- State - COM_34.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 8-byte constant-return helper matches screened COM and SRUN_A copies; caller, instruction and inventory were verified.
- Next - Check dated logs for COM_34.P +0x2E54 (caller +0x0112) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x2E54 alias disposition

- State - COM_34.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 34-byte helper matches the screened COM body; caller, hardware writes, RTS, inventory and aligned SRUN variants were verified.
- Next - Check dated logs for COM_34.P +0x2F7C (four callers listed in HANDOFF) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x2F7C alias disposition

- State - COM_34.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 12-byte poll helper exactly matches screened COM and SRUN_A copies; callers, loop, RTS and inventory were verified.
- Next - Check dated logs for COM_34.P +0x325C (caller +0x3BC6) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x325C alias disposition

- State - COM_34.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 58-byte seed-mix helper exactly matches screened COM/SRUN_A copies; caller, RTS and inventory were verified.
- Next - Check dated logs for COM_34.P +0x3784 (caller +0x008C) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x3784 alias disposition

- State - COM_34.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 162-byte dispatch routine matches screened COM/SRUN bodies; caller, internal branches/calls, exits and inventory were verified.
- Next - Check dated logs for COM_34.P +0x3826 (caller +0x3818) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x3826 alias disposition

- State - COM_34.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 70-byte table-walk helper matches screened COM/SRUN_A copies; caller, branch, nested call, RTS and inventory were verified.
- Next - Check dated logs for COM_34.P +0x386C (caller +0x3846) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x386C alias disposition

- State - COM_34.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 8-byte indexed-copy helper matches screened COM/SRUN_A copies; caller, instructions, RTS and inventory were verified.
- Next - Check dated logs for COM_34.P +0x3874 (caller +0x3804) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x3874 alias disposition

- State - COM_34.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 358-byte dispatcher matches screened COM/SRUN_A/M/X copies; caller, returns and inventory were verified.
- Next - Check dated logs for COM_34.P +0x3B40 (callers +0x00B6/+0x0102/+0x017C) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x3B40 alias disposition

- State - COM_34.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 62-byte initializer matches screened COM/SRUN_A copies; three callers, branch, RTS and inventory were verified.
- Next - Check dated logs for COM_34.P +0x3B7E (caller +0x0088) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x3B7E alias disposition

- State - COM_34.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 106-byte dispatcher matches screened COM bodies; caller, loop, nested calls, RTS and SRUN_A near-match were checked.
- Next - Check dated logs for COM_34.P +0x9004 (callers +0x0092/+0x00C6/+0x2D74) before dispatch; preserve unresolved ownership.


## 2026-11-29 COM_34 +0x9004 alias disposition

- State - COM_34.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 50-byte body/hash and inventory match; two absolute overlay calls, one BSR.W caller and RTS were verified against the prior cross-image screen.
- Next - Check dated logs for COM_34.P +0x9054 (caller +0x0116) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_34 +0x9054 alias disposition

- State - COM_34.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 22-byte body/hash and inventory match; absolute caller and four transfer/setup instructions were checked against the prior cross-image screen.
- Next - Check dated logs for COM_34.P +0x906A (caller +0x9054) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_34 +0x906A alias disposition

- State - COM_34.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 62-byte body/hash and inventory match; the caller, Z80 polling/copy routine and RTS boundary were checked against the prior cross-image scan.
- Next - Check dated logs for COM_34.P +0x90A8 (caller +0x9072) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_34 +0x90A8 alias disposition

- State - COM_34.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 46-byte body/hash and inventory match; caller, reset writes, delay and RTS were checked against the prior cross-image screen.
- Next - Check dated logs for COM_35.P +0x0102 (caller +0x0030) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x0102 alias disposition

- State - COM_35.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 32-byte body/hash and inventory match; caller and seven instructions agree with the prior 30-body COM survey. BIOS similarity is only a five-byte prefix, so ownership remains unknown.
- Next - Check dated logs for COM_35.P +0x0122 (caller +0x0040) before dispatch; preserve the inconclusive BIOS result.


## 2026-11-29 COM_35 +0x0122 alias disposition

- State - COM_35.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 204-byte body/hash and inventory match COM_31/COM_10; caller, DBRA loop and RTS agree with the prior 26-body/31-signature scan. COM_22's operand variant remains distinct.
- Next - Check dated logs for COM_35.P +0x0224 (eight callers) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x0224 alias disposition

- State - COM_35.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 30-byte hash matches prior COM copies; all eight callers, BEQ polling loop, RTS and inventory were verified.
- Next - Check dated logs for COM_35.P +0x157C (caller +0x0178) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x157C alias disposition

- State - COM_35.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 46-byte body/hash and inventory match prior COM/SRUN_A copies; caller, nine instructions, DBRA loop and RTS agree with the logged scan.
- Next - Check dated logs for COM_35.P +0x15AA (caller +0x0084) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x15AA alias disposition

- State - COM_35.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 52-byte hash matches prior COM/SRUN_A copies; caller, branch paths, indirect dispatch, both RTS exits and inventory were checked. COM_10 provenance remains partial.
- Next - Check dated logs for COM_35.P +0x2D12 (caller +0x000E) before dispatch; preserve the unresolved provenance.


## 2026-11-29 COM_35 +0x2D12 alias disposition

- State - COM_35.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its eight-byte body/hash and inventory match the prior scan; caller +0x000E, MOVE.L #$BD00,D0 and RTS +0x2D18 were verified.
- Next - Check dated logs for COM_35.P +0x2E54 (caller +0x0112) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x2E54 alias disposition

- State - COM_35.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 34-byte body/hash matches screened COM copies; caller, hardware writes and RTS were verified. SRUN_A/M/X are immediate variants only.
- Next - Check dated logs for COM_35.P +0x2F7C (four callers) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x2F7C alias disposition

- State - COM_35.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 12-byte hash matches prior COM/SRUN_A copies; four callers, BTST/BEQ poll loop, RTS and inventory were verified.
- Next - Check dated logs for COM_35.P +0x325C (caller +0x3BC6) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x325C alias disposition

- State - COM_35.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 58-byte hash matches prior COM/SRUN_A copies; caller +0x3BC6, 18-instruction seed mix, RTS and inventory were verified.
- Next - Check dated logs for COM_35.P +0x3784 (caller +0x008C) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x3784 alias disposition

- State - COM_35.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 162-byte hash matches prior COM bodies; caller, 37 instructions, internal branches/calls, DBRA, RTS exits and inventory were checked.
- Next - Check dated logs for COM_35.P +0x3826 (caller +0x3818) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x3826 alias disposition

- State - COM_35.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 70-byte body/hash matches prior COM/SRUN_A copies; caller, BNE/DBRA flow, nested BSR, RTS and inventory were verified.
- Next - Check dated logs for COM_35.P +0x386C (caller +0x3846) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x386C alias disposition

- State - COM_35.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its eight-byte body/hash matches prior COM/SRUN_A copies; caller +0x3846, indexed moves, RTS and inventory were verified.
- Next - Check dated logs for COM_35.P +0x3874 (caller +0x3804) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x3874 alias disposition

- State - COM_35.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 358-byte hash matches prior COM and SRUN_A/M/X copies; caller, instruction extent, no internal calls, RTS exits and inventory were checked. COM_10 provenance remains partial.
- Next - Check dated logs for COM_35.P +0x3B40 (callers +0x00B6/+0x0102/+0x017C) before dispatch; ownership remains unresolved.


## 2026-11-29 COM_35 +0x3B40 alias disposition

- State - COM_35.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 62-byte body/hash matches prior COM/SRUN_A copies; three callers, BNE branch, DBRA loops, RTS and inventory were verified.
- Next - Check dated logs for COM_35.P +0x3B7E (caller +0x0088) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_35 +0x3B7E alias disposition

- State - COM_35.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 106-byte body/hash matches screened COM copies; caller, loops, indirect call, BSR, RTS and inventory were verified; SRUN_A is similar but non-identical.
- Next - Check dated logs for COM_35.P +0x9004 (callers +0x0092/+0x00C6/+0x2D74) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_35 +0x9004 alias disposition

- State - COM_35.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 50-byte helper matches screened COM copies; the two absolute JSR mappings, BSR caller, eight-instruction extent, RTS and inventory were verified.
- Next - Check dated logs for COM_35.P +0x9054 (caller +0x0116) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_35 +0x9054 alias disposition

- State - COM_35.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 22-byte trampoline matches screened COM/SRUN_A copies; caller mapping, ROM calls, transfer and inventory were verified.
- Next - Check dated logs for COM_35.P +0x906A (caller +0x9054) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_35 +0x906A alias disposition

- State - COM_35.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 62-byte Z80 loader matches screened COM copies; caller, nested call, bus poll, copy loops, RTS and inventory were verified.
- Next - Check dated logs for COM_35.P +0x90A8 (caller +0x9072) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_35 +0x90A8 alias disposition

- State - COM_35.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 46-byte Z80 reset helper matches screened COM/SRUN_A copies; caller, reset writes, NOP delay, RTS and inventory were verified.
- Next - Check dated logs for COM_40.P +0x0102 (caller +0x0030) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x0102 alias disposition

- State - COM_40.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 32-byte startup handler matches screened COM copies; caller, three calls, SR restore, RTS and inventory were verified.
- Next - Check dated logs for COM_40.P +0x0122 (caller +0x0040) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x0122 alias disposition

- State - COM_40.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its common 204-byte body matches COM_10/30 and differs from the COM_22/34 operand variant; caller, RTS and inventory were verified.
- Next - Check dated logs for COM_40.P +0x0224 (eight callers) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x0224 alias disposition

- State - COM_40.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 30-byte polling helper matches screened COM/SRUN_A copies; all eight callers, BEQ loop, RTS and inventory were verified.
- Next - Check dated logs for COM_40.P +0x157C (caller +0x0178) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x157C alias disposition

- State - COM_40.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 46-byte state-copy helper matches COM/SRUN_A copies; caller, DBRA copy loop, state writes, RTS and inventory were verified.
- Next - Check dated logs for COM_40.P +0x15AA (caller +0x0084) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x15AA alias disposition

- State - COM_40.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 52-byte dispatcher matches screened COM/SRUN_A copies; caller, branches, indirect dispatch, RTS and inventory were verified.
- Next - Check dated logs for COM_40.P +0x2D12 (caller +0x000E) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x2D12 alias disposition

- State - COM_40.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its eight-byte constant helper matches screened COM/SRUN_A copies; caller, returned value, RTS and inventory were verified.
- Next - Check dated logs for COM_40.P +0x2E54 (caller +0x0112) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x2E54 alias disposition

- State - COM_40.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 34-byte COM helper matches screened copies; caller, register writes, RTS, inventory, and SRUN immediate variants were checked.
- Next - Check dated logs for COM_40.P +0x2F7C (four callers) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x2F7C alias disposition

- State - COM_40.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 12-byte VBlank helper matches COM/SRUN_A copies; four callers, poll loop, RTS and inventory were verified.
- Next - Check dated logs for COM_40.P +0x325C (caller +0x3BC6) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x325C alias disposition

- State - COM_40.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 58-byte seed-mix helper matches COM/SRUN_A copies; caller, state mixing, RTS and inventory were verified.
- Next - Check dated logs for COM_40.P +0x3784 (caller +0x008C) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x3784 alias disposition

- State - COM_40.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 162-byte dispatcher matches COM34/35; caller, internal calls, DBRA, branch edges, RTS exits and inventory were verified.
- Next - Check dated logs for COM_40.P +0x3826 (caller +0x3818) before dispatch; ownership remains unresolved.

## 2026-11-29 COM_40 +0x3826 alias disposition

- State - COM_40.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 70-byte table-walk helper matches COM33/34/SRUN_A; caller, branches, nested BSR, DBRA loops, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_40 +0x386C alias disposition

- State - COM_40.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its eight-byte indexed-copy helper matches the screened COM body; caller, both MOVE.B instructions, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_40 +0x3874 alias disposition

- State - COM_40.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 358-byte body exactly matches screened COM/SRUN aliases; caller, 107 instructions, no internal calls, RTS exits and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_40 +0x3B40 alias disposition

- State - COM_40.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 62-byte initializer matches screened COM/SRUN_A bodies; all three callers, branch/DBRA loops, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_40 +0x3B7E alias disposition

- State - COM_40.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 106-byte handler matches screened COM copies; caller, branch/loop paths, indirect/internal calls, RTS, inventory and the SRUN_A near-match were checked.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_40 +0x9004 alias disposition

- State - COM_40.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 50-byte helper matches screened COM/SRUN_A copies; both absolute callers, overlay mapping, BSR.W caller, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_40 +0x9054 alias disposition

- State - COM_40.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 22-byte trampoline matches screened COM/SRUN_A copies; absolute caller mapping, all four instructions and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_40 +0x906A alias disposition

- State - COM_40.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 62-byte loader matches screened COM copies; caller, internal JSR, polling and copy loops, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_40 +0x90A8 alias disposition

- State - COM_40.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 46-byte reset helper matches screened COM/SRUN_A copies; caller, $A11200 writes, NOP delay, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x0102 alias disposition

- State - COM_41.P [0x0102,0x0122) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 32-byte startup handler matches screened COM copies; caller, internal calls, SR restoration, write, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x0122 alias disposition

- State - COM_41.P [0x0122,0x01EE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - Its 204-byte body matches COM_10/30/40 and differs from the COM_22/34 operand variant; caller and RTS were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x0224 alias disposition

- State - COM_41.P [0x0224,0x0242) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 30-byte poll helper matches screened COM/SRUN_A copies; all eight callers, branch loop, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x157C alias disposition

- State - COM_41.P [0x157C,0x15AA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 46-byte state-copy helper matches screened COM/SRUN_A copies; caller, ten-longword copy, state writes, DBRA, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x15AA alias disposition

- State - COM_41.P [0x15AA,0x15DE) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 52-byte dispatcher matches screened COM/SRUN_A copies; caller, branches, table boundary, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x2D12 alias disposition

- State - COM_41.P [0x2D12,0x2D1A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The eight-byte constant helper matches screened COM/SRUN_A copies; caller, returned value, RTS and inventory were verified.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x2E54 alias disposition

- State - COM_41.P [0x2E54,0x2E76) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 34-byte COM helper matches screened copies; caller, hardware writes, RTS, inventory and SRUN immediate variants were checked.
- Next - After checkpoint sync, run `python -m tools.queue next` and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x2F7C alias disposition

- State - COM_41.P [0x2F7C,0x2F88) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 12-byte polling helper matches screened COM/SRUN_A copies; callers, branch loop, RTS and inventory were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x325C alias disposition

- State - COM_41.P [0x325C,0x3296) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 58-byte seed-mix helper matches screened COM/SRUN_A copies; caller, state flow, RTS and inventory were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x3784 alias disposition

- State - COM_41.P [0x3784,0x3826) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 162-byte dispatcher matches screened COM copies; caller, branch/DBRA flow, internal calls, RTS exits and inventory were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x3826 alias disposition

- State - COM_41.P [0x3826,0x386C) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 70-byte table-walk helper matches screened COM copies; caller, nested call, loop paths, RTS and inventory were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x386C alias disposition

- State - COM_41.P [0x386C,0x3874) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The eight-byte indexed-copy helper matches screened COM copies; caller, copy instructions, RTS and inventory were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x3874 alias disposition

- State - COM_41.P [0x3874,0x39DA) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 358-byte dispatcher matches screened COM copies; caller, no-call layout, three RTS exits and inventory were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x3B40 alias disposition

- State - COM_41.P [0x3B40,0x3B7E) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 62-byte initializer matches screened COM/SRUN_A copies; callers, branch/DBRA loops, RTS and inventory were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x3B7E alias disposition

- State - COM_41.P [0x3B7E,0x3BE8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 106-byte handler matches screened COM modules; SRUN_A is a two-byte near-match; caller, control flow and RTS were checked.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x9004 alias disposition

- State - COM_41.P [0x9004,0x9036) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 50-byte helper matches screened COM/SRUN_A copies; overlay mapping, callers, RTS and inventory were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x9054 alias disposition

- State - COM_41.P [0x9054,0x906A) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 22-byte trampoline matches screened COM/SRUN_A copies; overlay mapping, callers and transfer targets were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x906A alias disposition

- State - COM_41.P [0x906A,0x90A8) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 62-byte loader matches screened COM modules; SRUN variants remain signature-only; caller, internal call, loops and RTS were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.

## 2026-11-29 COM_41 +0x90A8 alias disposition

- State - COM_41.P [0x90A8,0x90D6) closed DEDUP_SKIPPED; zero parks; game-authored matches remain 17.
- Evidence - The 46-byte Z80 reset helper matches screened COM/SRUN_A copies; caller, register writes, delay and RTS were verified.
- Next - After checkpoint sync, run python -m tools.queue next and check the selected candidate's dated log before dispatch.
