# Handoff

## Current checkpoint

The dated ledger and [agent.md](../agent.md) track the current function-matching exercise. As of 2026-11-29, seventeen post-pilot functions have passed the static integrated gate. The generated direct-call queue contains 948 entries. The latest COM_41.P +0x2E54 screen was DEDUP_SKIPPED, leaving 17 authored matches and zero parks. After syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log before claiming. The adjacent `SRUN_X.P [0x1C4,0x1D8)` is withheld: its 20-byte Word-RAM clear and complete six-instruction sequence recur in COM_10..COM_74, `SRUN_A.P+0x4A7C`, `SRUN_M.PRG+0x334/+0x608A` and `SRUN_X.P+0x31EE`. The five `SRUN_S.PRG` units are `[0x0166,0x18C)`, `[0x0216,0x238)`, `[0x0314,0x386)`, `[0x12D2,0x13A6)` and `[0x13A6,0x13F0)`; `[0x18C,0x19E)` is withheld because its complete clear-loop sequence is shared with `SRUN_M.PRG`. The four `SRUN_M.PRG` units are `[0x220,0x2D8)`, `[0x310,0x348)`, `[0x436,0x458)` and `[0x458,0x4F2)`. The adjacent `SRUN_A.P [0x1E78,0x1ED6)` transition routine is withheld because its instruction template recurs in 32 overlays and `SRUN_M.PRG`.

Runtime tracing corrected the SRUN_S load mapping: the exact 16 KiB image is at Sub Program-RAM `$010000`, not `$000000`, after Genesis Plus GX's 16-bit word swap. The bounded natural run entered `$010000` at frame 892, `$010314` at 1091 and `$0112D2` at 18895; the `$0113A6` cold-path tile expander was not reached and remains runtime-unobserved. Static exactness for `[0x13A6,0x13F0)` is unchanged. The following paragraph records the foundational milestone and earlier library audit.

Full static and natural runtime gates are committed as `551ddd6`, with verified full bundle `shadowrun-gx-551ddd6.bundle` (SHA-256 `18be66e806522f84374db191e358555f34d76584f066e180557b0fc0d56534ef`). The GX run booted the rebuilt disc using the Japanese BIOS, captured an exact `SRUN_A.P` overlay, and observed authored pilot execution. A bounded follow-up found the excluded helper at `[0x308,0x32c)` shared by 33 other executable candidates; its supplier and larger library boundary are unknown. The coordinator reviewed the comparison and requested a scan of all match offsets; the corrected scan finds no 32-byte matches for the 241 tested pilot-code windows. A bounded comparison against the configured Sega BIOS found one short numeric-sequence match in `MSCDM.BIN`; an independently reported After Burner note table now matches a longer set of 72 word values after endian conversion. The coordinator accepted this bounded result; it does not identify the supplier. A hash-identified user-local Robo Aleste track now shows long exact cross-title ranges in both suspected sound modules; the bounded result was reviewed and does not by itself identify their supplier. A bounded scan of an independently hash-identified Shining Force CD data track found no 24-byte matches to either module or the helper; the coordinator accepted this one-title negative with its limits; it does not establish exclusive provenance. A bounded Final Fight CD track-1 scan finds only one short descending numerical match; the coordinator accepted this bounded result; it does not identify code provenance. An After Burner III track-1 scan found no 24-byte sound-module or helper matches; the coordinator accepted this bounded result; it cannot identify supplier. A complete 168-byte shared MSCDM routine and corresponding call sites are now statically mapped in both games; the coordinator accepted the bounded result; it does not identify the supplier. BlastEm's unobserved RET scheduling remains unresolved.

## Queue — exactly three tasks

1. After the current checkpoint sync, run `python -m tools.queue next`; check that candidate in the dated log before claiming.
2. Continue the generated direct-call queue in priority order, reusing exact-alias evidence and preserving unknown or suspected vendor code until new provenance evidence changes ownership.
3. For each close, update the queue journal, dated ledger, STATUS, STUCK, HANDOFF and exactly three PROGRESS lines; commit, verify a full-history bundle, import it into the canonical checkout, then verify both copies are synchronized.

## Fixed paths

- Repository: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Canonical reference: `D:\Shasowrun Sega CD Decomp\Shadowrun (1996)(Compile)(NTSC)(JP)[!]`
- Bundle backups: `D:\Shasowrun Sega CD Decomp\_backups`
- Local path settings: ignored `config/local.paths.json`

## Known constraints

- Step 5 is committed as `29fe58c` with verified full bundle `shadowrun-static-29fe58c.bundle`.
- BlastEm produced no valid `$FF002A` hit or overlay dump; `pilot-proof/20261111-082228/` remains its preferred natural-run evidence. Alternate Genesis Plus GX scratch evidence is in `build/scratch/gx-probe/`, receipt SHA-256 `91ff3bf659320f7df37e1029c650e0c3d5f71552d8de83018a73cd4820a94256`. `observer-comparison/20261111-082522/` proves the old diagnostic transition was caused by the reset-time main `$A12000/$A12002` read, not by Sub register or Sub gate reads. That emulated MMIO access must not be used to force runtime progress.
- Exact provenance of `MSCDS.BIN` is unresolved; preserve it as suspected vendor code.

## Resuming the November 27 checkpoint

Use the [shared matching workflow](WORKFLOW.md) and [document index](../agent.md). Check the immutable receipts, queue freshness and dated ledger. The natural rerun at `2f31642` verified the historical pilot with five additional units enrolled; the current working checkpoint adds `SRUN_M.PRG +0x0220`, `+0x0310`, `+0x0436` and `+0x0458`, `SRUN_S.PRG +0x0166`, `+0x0216`, `+0x0314`, `+0x12D2` and `+0x13A6`, and `SRUN_X.P +0x01A6` and `+0x01D8`; the SRUN_S mapping is now runtime-verified at `$010000`, and `+0x1C4`/`+0x18C` are parked on shared templates. Continue the remaining `SRUN_X.P` queue, the `$0113A6` reachability question, and the indirect-entry ownership audit from the latest dated attempt.


## 2026-11-28 continuation notes

The user-approved ladder is GPT-6 Luna medium for parks 0–2, GPT-6 Luna max for parks 3–5, then GPT-6.1 Terra max for park 6 onward, as defined in definitions.md.


## Shared helper inputs

The shared agent checkout includes 46 extracted executable-bearing files under ignored `extracted/full/files/` (2,105,742 bytes total). Each was checked against its length and SHA-256 in `reference/inventory.json`. These files support bounded code and provenance analysis. The canonical ISO and Japanese BIOS remain available only in the workstation checkout; full baseline and runtime gates must run there.

## Current candidate disposition

A read-only GPT-6 Luna medium audit resolved the `COM_10.P +0x102` candidate boundary as `[0x102,0x122)` (32 bytes), with caller at `+0x30`. The exact sequence recurs at `+0x102` in 30 COM overlays; its seven-instruction mnemonic/size template appears 40 times across COM overlays. No occurrence was found in SRUN_A/M/S/X. A distinct BIOS provenance attempt was PARTIAL at park 1: the exact body and six-byte tail are absent from the qualified Japanese BIOS; the longest overlap is five bytes and only four bytes decode as the common `andi.w #$f8ff,sr` instruction, followed in the BIOS by a different JSR. This does not attribute the handler. See [STUCK](STUCK.md) and the dated ledger. Keep ownership unresolved and preserve bytes.

## Active dispatch

The generated queue now returns COM_32.P:[0x122,extent-pending) as a direct-call target, caller +0x0040, ownership unknown, priority 70 and zero parks. COM_32.P +0x0102 closed DEDUP_SKIPPED as an exact 32-byte alias of the screened COM overlay handler; no new authorship evidence.

## 2026-11-28 reviewed queue update

`COM_10.P +0x3874` has now been reviewed and closed as PARTIAL at park 1. Its true span is `[0x3874,0x39DA)`, 358 bytes. It is exactly shared with the 358-byte routine at `SRUN_A.P [0x4BBC,0x4D22)`, `SRUN_M.PRG +0x61CA`, `SRUN_X.P +0x332E`, and 31 COM overlays. The body and aligned 107-instruction signature both occur at 34 locations. The caller and all reachable return paths were checked. The code's author and supplier remain unknown, so preserve it and do not decompile it.

The earlier `SRUN_A.P +0x4BBC` entry remains BLOCKED with zero parks, but its recorded 68-byte span was only a prefix. A BNE at +0x4BC4 reaches +0x4C00 beyond the old RTS at +0x4BFE; the complete function ends at RTS +0x4D20. The corrected 358-byte span and hash are in the queue journal and dated ledger. The next queue candidate is `COM_10.P +0x3B40`; the dated logs were checked and show no earlier attempt. Claim it before analysis.


## 2026-11-28 queue follow-up

`COM_10.P +0x3B40` is closed as DEDUP_SKIPPED: it is byte-for-byte identical to the previously screened 62-byte initializer at `SRUN_A.P +0x30A6` (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). Its three BSR.W callers were confirmed. The earlier scan found 34 copies and 35 aligned signatures, so no new broad scan was needed and the park count stays zero. The next queue candidate is `COM_10.P +0x3B7E`. Check all dated logs, claim before analysis, and use a provisional window through the next listed same-file candidate.


## 2026-11-28 queue follow-up

`COM_10.P +0x3B7E` is PARTIAL at park 1. Its true extent is `[0x3B7E,0x3BE8)`, 106 bytes; the caller at +0x88 and all branches/returns were verified. The exact body appears in 30 COM overlays; an aligned 27-instruction signature appears at 34 locations, including COM_50.P and SRUN_A/M/X. Ownership and supplier remain unresolved, so preserve the bytes and do not decompile them.

This comparison corrected the historical `SRUN_A.P +0x30E4` entry: its exact bytes remain unique, but the aligned signature is 27 instructions at 34 locations, not 29 instructions at 32 COM overlays. The original BLOCKED outcome and zero parks remain. See the dated ledger and [STUCK](STUCK.md). The next candidate is `COM_10.P +0x9004`; check the logs and claim it before analysis.


## 2026-11-28 queue follow-up

`COM_10.P +0x9004` is DEDUP_SKIPPED at zero parks. Its 50-byte true span `[0x9004,0x9036)` is identical to `SRUN_A.P +0x4D90`. All three callers resolve to this overlay routine: absolute `$FF9004` at +0x92/+0xC6 maps to file offset +0x9004 under the main overlay base `$FF0000`, and BSR.W +0x2D74 also targets +0x9004. The earlier scan found 35 exact copies and 43 aligned instruction signatures, so no broad scan was repeated. The calls are not BIOS calls. See [LAYOUT](LAYOUT.md) and the dated ledger. Next candidate: `COM_10.P +0x9054`; check logs and claim before analysis.


## 2026-11-28 queue follow-up

`COM_10.P +0x9054` is DEDUP_SKIPPED at zero parks. Its 22-byte span `[0x9054,0x906A)` exactly matches `SRUN_A.P +0x4DE0`; it ends in a tail jump to `$FFE000`. Caller +0x116 is an absolute `$FF9054` call, which maps to this overlay offset under base `$FF0000`. The earlier scan found 43 copies/signature starts, so no broad scan was repeated. Next candidate: `COM_10.P +0x906A`; check dated logs and claim before analysis.


## 2026-11-28 queue follow-up

`COM_10.P +0x906A` is PARTIAL at park 1: 62 bytes through RTS +0x90A6. The caller is +0x9054; the routine polls `$A11100`, then copies bytes from `$FF90D6` and `$220000` into `$A00000`. Its exact body occurs in 30 COM overlays, and its aligned 14-instruction signature appears at 43 locations, including SRUN_A/M/X. Likely shared sound/Z80 support; supplier and authorship are unknown. Preserve the bytes; do not decompile them. The next candidate is `COM_10.P +0x90A8`; check the ledger and claim before analysis.


## 2026-11-28 queue follow-up

`COM_10.P +0x90A8` is DEDUP_SKIPPED at zero parks. The provisional EOF tail was corrected to 46 bytes `[0x90A8,0x90D6)`, exactly matching `SRUN_A.P +0x4E34`; RTS +0x90D4 and caller +0x9072 were verified. The previous scan already found 43 copies/signature starts, so no broad scan was repeated. The next queue candidate is `COM_11.P +0x0102`; check prior logs and claim before analysis.


## 2026-11-28 queue follow-up

`COM_11.P +0x0102` is DEDUP_SKIPPED with zero parks; it is byte-identical to the previously screened `COM_10.P +0x0102` 32-byte handler. Its BSR.W caller +0x0030 and RTS +0x0120 were verified. The previous scan found the body at 30 COM offsets and its seven-instruction template at 40 locations; no scan was repeated. Next candidate: `COM_11.P +0x0122`; check dated logs and claim before analysis.


## 2026-11-28 queue follow-up

`COM_11.P +0x0122` is DEDUP_SKIPPED at zero parks, an exact alias of the 204-byte screened `COM_10.P +0x0122` routine. Its provisional 258-byte window was corrected to end at RTS +0x01EC (`+0x01EE` exclusive); caller +0x0040 was checked. The prior cross-file scan already found 26 copies and 31 aligned signatures, so it was not repeated. The next candidate, `COM_11.P +0x0224`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x0224` is `DEDUP_SKIPPED` at zero parks. Its exact 30-byte range `[0x0224,0x0242)` matches the previously screened `COM_10.P +0x0224` and `SRUN_A.P [0x053A,0x0558)` status loop; SHA-256 is `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`. RTS +0x0240 and the +0x004C JSR (PC) caller were verified; the other queued call sites were independently decoded. Prior cross-image evidence already found 34 copies/signature locations, so no broad scan was repeated. The next candidate, `COM_11.P +0x157C`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x157C` was closed as `DEDUP_SKIPPED` at zero parks. Its 46-byte range `[0x157C,0x15AA)` exactly matches `COM_10.P +0x157C` and `SRUN_A.P [0x1910,0x193E)`; SHA-256 is `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`. Caller +0x178 is BSR.W and RTS +0x15A8 ends the routine. Prior evidence recorded 33 copies, so the scan was not repeated. The next candidate, `COM_11.P +0x15AA`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x15AA` was closed as `DEDUP_SKIPPED` with zero parks. Its 52-byte range `[0x15AA,0x15DE)` matches the screened `COM_10.P +0x15AA` and `SRUN_A.P [0x193E,0x1972)` dispatcher. The branch at +0x15B0 reaches +0x15B6, with RTS exits at +0x15B4 and +0x15DC; caller +0x84 is JSR PC-relative. Prior evidence recorded 35 exact bodies and 43 aligned signatures, so no repeat scan was run. The next candidate, `COM_11.P +0x2D12`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x2E54` was closed as `DEDUP_SKIPPED` with zero parks. The 34-byte body `[0x2E54,0x2E76)` matches the previously screened `COM_10.P +0x2E54`; caller +0x112 is BSR.W and RTS +0x2E74 ends the routine. The prior scan already found 31 exact COM copies and 43 aligned signatures. The next candidate, `COM_11.P +0x2F7C`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x2F7C` was closed as `DEDUP_SKIPPED` with zero parks. The 12-byte body `[0x2F7C,0x2F88)` matches the screened `COM_10.P +0x2F7C` and `SRUN_A.P [0x42C4,0x42D0)` helper; RTS +0x2F86 and its four call sites were verified. Prior evidence recorded 43 exact copies, so the scan was not repeated. The next candidate, `COM_11.P +0x325C`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x325C` was closed as `DEDUP_SKIPPED` with zero parks. The 58-byte body `[0x325C,0x3296)` exactly matches `COM_10.P +0x325C` and `SRUN_A.P [0x45A4,0x45DE)`; RTS +0x3294 and caller +0x3BC6 were verified. Prior evidence recorded 35 copies; no broad scan was repeated. The next candidate, `COM_11.P +0x3784`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x3784` was closed as `DEDUP_SKIPPED` with zero parks. Its 162-byte body `[0x3784,0x3826)` matches COM_10.P; branches, RTS paths, caller +0x8C and nested callees were verified. The prior scan found 34 exact bodies and 34 aligned full signatures. The next candidate, `COM_11.P +0x3826`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x3826` was closed as `DEDUP_SKIPPED` with zero parks. Its 70-byte span `[0x3826,0x386C)` exactly matches `COM_10.P +0x3826` and `SRUN_A.P [0x4B6E,0x4BB4)`; caller +0x3818 is BSR.W and RTS +0x386A ends the helper. The prior scan found 35 exact bodies; no broad scan was repeated. The next candidate, `COM_11.P +0x386C`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x386C` was closed as `DEDUP_SKIPPED` with zero parks. Its 8-byte body `[0x386C,0x3874)` matches the screened `COM_10.P +0x386C` and `SRUN_A.P [0x4BB4,0x4BBC)` helper; caller +0x3846 is BSR.W and RTS +0x3872 ends it. Prior evidence found 43 exact copies and 45 template hits, so no scan was repeated. The next candidate, `COM_11.P +0x3874`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x3874` was closed as `DEDUP_SKIPPED` with zero parks. Its corrected 358-byte range `[0x3874,0x39DA)` matches COM_10.P and `SRUN_A.P [0x4BBC,0x4D22)`. Returns +0x38B6, +0x3904 and +0x39D8, branch targets, and callers +0x3804/+0x4B4C were verified; prior scans found 34 exact and aligned signatures. The next candidate, `COM_11.P +0x3B40`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x3B40` was closed as `DEDUP_SKIPPED` with zero parks. The 62-byte range `[0x3B40,0x3B7E)` matches `COM_10.P +0x3B40` and `SRUN_A.P [0x30A6,0x30E4)`; callers +0xB6, +0x102 and +0x17C are BSR.W, and RTS +0x3B7C ends the helper. Prior evidence counted 34 exact bodies and 35 signatures; no broad scan was repeated. The next candidate, `COM_11.P +0x3B7E`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x3B7E` was closed as `DEDUP_SKIPPED` with zero parks. Its corrected 106-byte range `[0x3B7E,0x3BE8)` matches COM_10.P; BNE +0x3B84 targets +0x3BC6, DBRA +0x3BC2 loops to +0x3B9E, and RTS +0x3BE6 ends the function. Caller +0x88 is JSR PC-relative. The prior scan found 30 exact copies and 34 aligned signatures; it was not repeated. The next candidate, `COM_11.P +0x9004`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x9004` was closed as `DEDUP_SKIPPED` with zero parks. Its 50-byte range `[0x9004,0x9036)` matches `COM_10.P +0x9004` and `SRUN_A.P [0x4D90,0x4DC2)`; RTS +0x9034 was verified. Absolute JSRs to `$FF9004` map to overlay offset +0x9004 under base `$FF0000`; BSR.W +0x2D74 is another caller. Prior evidence found 35 exact bodies and 43 aligned signatures; no repeat scan was run. The next candidate, `COM_11.P +0x9054`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x9054` was closed as `DEDUP_SKIPPED` with zero parks. The 22-byte range `[0x9054,0x906A)` matches `COM_10.P +0x9054` and `SRUN_A.P [0x4DE0,0x4DF6)`; caller +0x116's `$FF9054` maps to overlay offset +0x9054 under base `$FF0000`. Tail JMP `$FFE000` is at +0x9064. Prior scans found 43 exact copies; no repeat scan was run. The next candidate, `COM_11.P +0x906A`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x906A` was closed as `DEDUP_SKIPPED` with zero parks. The 62-byte body `[0x906A,0x90A8)` matches COM_10.P; caller +0x9054 is JSR PC-relative, BNE +0x907E polls `$A11100` back to +0x9076, and RTS +0x90A6 ends the routine. Prior evidence counted 30 exact bodies and 43 aligned instruction signatures; no scan was repeated. The next candidate, `COM_11.P +0x90A8`, was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

`COM_11.P +0x90A8` was closed as `DEDUP_SKIPPED` with zero parks. Its 46-byte range `[0x90A8,0x90D6)` matches COM_10.P and `SRUN_A.P [0x4E34,0x4E62)`; caller +0x9072 is JSR PC-relative and RTS +0x90D4 ends the helper. Prior scans found the body/signature at 43 locations, so no repeat scan was run. The next candidate, `COM_12.P +0x0102`, was later closed as a duplicate; see the reviewed follow-up below.

## 2026-11-28 queue follow-up

COM_12.P +0x0102 was closed as DEDUP_SKIPPED with zero parks. Its 32-byte range [0x0102,0x0122) matches COM_10.P and COM_11.P; caller +0x0030 is BSR.W and RTS +0x0120 ends it. The prior scan found 30 exact COM bodies and 40 aligned seven-instruction templates; no scan was repeated. The helper initially could not see the lead's claim because its checkout had not received the latest queue state. The state and attempt journal were synchronized after closure. COM_12.P +0x0122 was later closed as a duplicate; see the reviewed follow-up below. COM_12.P +0x0224 was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

COM_12.P +0x0122 was closed as DEDUP_SKIPPED with zero parks. The corrected 204-byte range [0x0122,0x01EE) matches COM_10.P and COM_11.P; caller +0x0040 is BSR.W and RTS +0x01EC ends it. The prior scan found 26 exact bodies and 31 aligned instruction signatures; no scan was repeated. The claim is in the shared checkout, where the helper confirmed it was visible. COM_12.P +0x157C was later closed as a duplicate; see the reviewed follow-up below.

## 2026-11-28 queue follow-up

COM_12.P +0x0224 was closed as DEDUP_SKIPPED with zero parks. The corrected 30-byte range [0x0224,0x0242) matches COM_10.P and COM_11.P; BEQ +0x0236 loops to +0x0230 and RTS +0x0240 ends it. All eight listed callers were verified. Prior evidence found 26 exact bodies and 31 aligned signatures; no scan was repeated. COM_12.P +0x15AA was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

COM_12.P +0x157C was closed as DEDUP_SKIPPED with zero parks. Its 46-byte range [0x157C,0x15AA) matches COM_10.P and SRUN_A.P [0x1910,0x193E); caller +0x0178 is BSR.W and RTS +0x15A8 ends it. Prior evidence found 33 exact bodies; no scan was repeated. COM_12.P +0x15AA was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

COM_12.P +0x15AA was closed as DEDUP_SKIPPED with zero parks. The corrected range [0x15AA,0x15DE), 52 bytes, matches COM_10.P, COM_11.P and SRUN_A.P [0x193E,0x1972). BEQ.W +0x15B0 targets +0x15B6 past RTS +0x15B4; RTS +0x15DC is the terminal exit. Caller +0x0084 is JSR PC-relative. Prior evidence found 35 exact bodies and 43 aligned signatures; no scan was repeated. COM_12.P +0x2D12 was later closed as a duplicate; see the reviewed follow-up below. COM_12.P +0x2E54 was later closed as a duplicate; see the reviewed follow-up below.

## 2026-11-28 queue follow-up

COM_12.P +0x2D12 was closed as DEDUP_SKIPPED with zero parks. Its 8-byte range [0x2D12,0x2D1A) matches COM_10.P, COM_11.P and SRUN_A.P [0x405A,0x4062). It decodes MOVE.L #$BD00,D0 followed by RTS +0x2D18; caller +0x000E is JSR PC-relative. Prior evidence found 35 exact copies; no scan was repeated. The text evidence was corrected after a PowerShell interpolation mistake; the byte hash is unchanged. COM_12.P +0x2F7C was later closed as a duplicate; see the reviewed follow-up below.


## 2026-11-28 queue follow-up

COM_12.P +0x2E54 was closed as DEDUP_SKIPPED with zero parks. Its 34-byte range [0x2E54,0x2E76) matches COM_10.P and COM_11.P; RTS +0x2E74 and caller +0x0112 BSR.W were confirmed. The prior scan found 31 exact bodies and 43 aligned templates; no rescan was run. Next candidate: COM_12.P +0x325C; check all dated logs and claim it in the shared helper checkout.


## 2026-11-28 queue follow-up

COM_12.P +0x2F7C was closed as DEDUP_SKIPPED with zero parks. Its 12-byte range [0x2F7C,0x2F88) matches COM_10.P, COM_11.P and SRUN_A.P [0x42C4,0x42D0). BEQ.B +0x2F84 loops back to +0x2F7C; RTS +0x2F86 ends it. All four callers were verified; prior evidence found 43 copies. Next candidate: COM_12.P +0x325C; check all dated logs and claim it in the shared helper checkout.


## 2026-11-28 queue follow-up

COM_14.P +0x386C was closed as DEDUP_SKIPPED with zero parks. Its 8-byte range [0x386C,0x3874) matches COM_10/11/12/13.P at +0x386C and SRUN_A.P [0x4BB4,0x4BBC); the BSR.W caller is +0x3846 and RTS is +0x3872. The prior COM_13 attempt established the exact helper; no broad scan was repeated. The helper verification preceded the formal queue claim, so the ledger records the sequencing deviation and charges no attempt budget. Next candidate: COM_14.P +0x3874; check all dated logs and claim it in the shared helper checkout.


## 2026-11-28 queue follow-up

COM_14.P +0x3874 was closed as DEDUP_SKIPPED with zero parks. The corrected 358-byte range [0x3874,0x39DA) is byte-identical to COM_10/11/12/13.P and the previously screened SRUN_A.P, SRUN_M.PRG and SRUN_X.P copies; its SHA-256 is fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370. Caller +0x3804 is BSR.W, and the three RTS exits and internal branches were verified. The prior 34-copy scan was reused. Next candidate: COM_14.P +0x3B40.


## 2026-11-28 queue follow-up

COM_14.P +0x3B40 was closed as DEDUP_SKIPPED with zero parks. Its 62-byte range [0x3B40,0x3B7E) (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121) matches COM_10/11/12/13.P and SRUN_A.P [0x30A6,0x30E4). All three BSR.W callers and RTS +0x3B7C were verified; the prior 34-copy scan was reused. Next candidate: COM_14.P +0x3B7E.


## 2026-11-28 queue follow-up

COM_14.P +0x3B7E was closed as DEDUP_SKIPPED with zero parks. The corrected 106-byte range [0x3B7E,0x3BE8) (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a) matches COM_10/11/12/13.P. Caller +0x0088, BNE/DBRA paths and RTS +0x3BE6 were verified; SRUN_A.P +0x30E4 is only signature-related and is not byte-identical. Prior scans were reused. Next candidate: COM_14.P +0x9004.


## 2026-11-28 queue follow-up

COM_14.P +0x9004 was closed as DEDUP_SKIPPED with zero parks. Its 50-byte range [0x9004,0x9036) (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88) matches COM_10/11/12/13.P and SRUN_A.P [0x4D90,0x4DC2). Absolute JSRs at +0x92/+0xC6 map through overlay base $FF0000, and BSR.W +0x2D74 calls the same helper; RTS +0x9034 ends it. Prior scan evidence was reused. Next candidate: COM_14.P +0x9054.


## 2026-11-28 queue follow-up

COM_14.P +0x9054 was closed as DEDUP_SKIPPED with zero parks. Its 22-byte range [0x9054,0x906A) (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682) matches COM_10/11/12/13.P and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x0116 maps through overlay base $FF0000; the body tail-jumps to $FFE000. Prior scan evidence was reused. Next candidate: COM_14.P +0x906A.


## 2026-11-28 queue follow-up

COM_14.P +0x906A was closed as DEDUP_SKIPPED with zero parks. Its 62-byte range [0x906A,0x90A8) (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011) matches COM_10/11/12/13.P. Caller +0x9054, internal call +0x9072 to +0x90A8, polling loop and RTS +0x90A6 were verified. SRUN_A/M/X share only an aligned signature; their bytes differ. Prior scan evidence was reused. Next candidate: COM_14.P +0x90A8.


## 2026-11-28 queue follow-up

COM_14.P +0x90A8 was closed as DEDUP_SKIPPED with zero parks. Its 46-byte range [0x90A8,0x90D6) (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170) matches COM_10/11/12/13.P and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072 is JSR(PC), and RTS +0x90D4 ends the helper. Prior scan evidence was reused. Next candidate: COM_20.P +0x0102.


## 2026-11-28 queue follow-up

COM_20.P +0x0102 was closed as DEDUP_SKIPPED with zero parks. Its 32-byte range [0x0102,0x0122) (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90) matches COM_10/11/12/13/14.P. Caller +0x0030 is BSR.W, the routine calls +0x3B40 and RTS +0x0120 ends it. The prior cross-COM scan was reused. Next candidate: COM_20.P +0x0122.


## 2026-11-28 queue follow-up

COM_20.P +0x0122 was closed as DEDUP_SKIPPED with zero parks. The provisional [0x0122,0x0224) window was corrected to the 204-byte function [0x0122,0x01EE) (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903), matching COM_10/11/12/13/14.P. Caller +0x0040, DBRA +0x01BC to +0x01BA and RTS +0x01EC were verified; prior scan was reused. Next candidate: COM_20.P +0x0224.


## 2026-11-28 queue follow-up

COM_20.P +0x0224 was closed as DEDUP_SKIPPED with zero parks. Its 30-byte range [0x0224,0x0242) (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12) matches COM_10/11/12/13/14.P and SRUN_A.P [0x053A,0x0558). All eight callers, the BEQ.B polling loop and RTS +0x0240 were verified; prior cross-COM scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x157C.


## 2026-11-28 queue follow-up

COM_20.P +0x157C was closed as DEDUP_SKIPPED with zero parks. Its 46-byte range [0x157C,0x15AA) (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31) matches COM_10/11/12/13/14.P and SRUN_A.P [0x1910,0x193E). Caller +0x0178, DBRA loop and RTS +0x15A8 were verified; prior cross-COM scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x15AA.


## 2026-11-28 queue follow-up

COM_20.P +0x15AA was closed as DEDUP_SKIPPED with zero parks. Its 52-byte range [0x15AA,0x15DE) (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c) matches COM_10/11/12/13/14.P and SRUN_A.P [0x193E,0x1972). Caller +0x0084, the BEQ.W bypass, both RTS paths, and all seven inventory records were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x2D12.


## 2026-11-28 queue follow-up

COM_20.P +0x2D12 was closed as DEDUP_SKIPPED with zero parks. Its 8-byte range [0x2D12,0x2D1A) (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e) matches COM_10/11/12/13/14.P and SRUN_A.P [0x405A,0x4062). Caller +0x000E, MOVE.L #$BD00,D0, and RTS +0x2D18 were verified; prior cross-COM scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x2E54.


## 2026-11-28 queue follow-up

COM_20.P +0x2E54 was closed as DEDUP_SKIPPED with zero parks. Its 34-byte range [0x2E54,0x2E76) (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909) matches COM_10/11/12/13/14.P. Caller +0x0112, five instructions, RTS +0x2E74, and all six COM inventory records were verified; prior cross-COM scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x2F7C.


## 2026-11-28 queue follow-up

COM_20.P +0x2F7C was closed as DEDUP_SKIPPED with zero parks. Its 12-byte range [0x2F7C,0x2F88) (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa) matches COM_10/11/12/13/14.P and SRUN_A.P [0x42C4,0x42D0). Four callers, the polling loop, RTS +0x2F86 and all seven inventory records were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x325C.


## 2026-11-28 queue follow-up

COM_20.P +0x325C was closed as DEDUP_SKIPPED with zero parks. Its corrected 58-byte range [0x325C,0x3296) (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b) matches COM_10/11/12/13/14.P and SRUN_A.P [0x45A4,0x45DE). Caller +0x3BC6, 18 instructions, RTS +0x3294, and all seven inventory records were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x3784.


## 2026-11-28 queue follow-up

COM_20.P +0x3784 was closed as DEDUP_SKIPPED with zero parks. Its 162-byte range [0x3784,0x3826) (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136) matches COM_10/11/12/13/14.P. Caller +0x008C, internal calls to +0x3874/+0x3826, both RTS exits, and all six COM inventory records were verified; prior cross-overlay scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x3826.


## 2026-11-28 queue follow-up

COM_20.P +0x3826 was closed as DEDUP_SKIPPED with zero parks. Its 70-byte range [0x3826,0x386C) (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc) matches COM_10/11/12/13/14.P and SRUN_A.P [0x4B6E,0x4BB4). Caller +0x3818, internal BNE.W/BSR.W, RTS +0x386A and all seven inventory records were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x386C.


## 2026-11-28 queue follow-up

COM_20.P +0x386C was closed as DEDUP_SKIPPED with zero parks. Its 8-byte range [0x386C,0x3874) (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b) matches COM_10/11/12/13/14.P and SRUN_A.P [0x4BB4,0x4BBC). Caller +0x3846, two MOVE.B operations, RTS +0x3872 and all seven inventory records were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x3874.


## 2026-11-28 queue follow-up

COM_20.P +0x3874 was closed as DEDUP_SKIPPED with zero parks. Its 358-byte range [0x3874,0x39DA) (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370) matches COM_10/11/12/13/14.P, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E. All nine inventory records, caller +0x3804, in-range branches, 107 instructions and three RTS exits were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x3B40.


## 2026-11-28 queue follow-up

COM_20.P +0x3B40 was closed as DEDUP_SKIPPED with zero parks. Its 62-byte range [0x3B40,0x3B7E) (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121) matches COM_10/11/12/13/14.P and SRUN_A.P [0x30A6,0x30E4). Three callers, BNE.B target +0x3B52, RTS +0x3B7C and all seven inventory records were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_20.P +0x3B7E.


## 2026-11-28 queue follow-up

COM_20.P +0x3B7E was closed as DEDUP_SKIPPED with zero parks. Its 106-byte range [0x3B7E,0x3BE8) (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a) matches COM_10/11/12/13/14.P; SRUN_A.P +0x30E4 is similar but not byte-identical. Six COM inventory records, caller +0x0088, BNE/DBRA paths, indirect JSR +0x3BB6 and RTS +0x3BE6 were verified. Next candidate: COM_20.P +0x9004.


## 2026-11-28 queue follow-up

COM_20.P +0x9004 was closed as DEDUP_SKIPPED with zero parks. Its 50-byte range [0x9004,0x9036) (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88) matches COM_10/11/12/13/14.P and SRUN_A.P [0x4D90,0x4DC2). Absolute callers +0x0092/+0x00C6 map through `$FF0000`; BSR.W +0x2D74, RTS +0x9034, and all seven inventory records were verified. Ownership remains unresolved. Next candidate: COM_20.P +0x9054.


## 2026-11-28 queue follow-up

COM_20.P +0x9054 was closed as DEDUP_SKIPPED with zero parks. Its 22-byte range [0x9054,0x906A) (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682) matches COM_10/11/12/13/14.P and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x0116 maps through `$FF0000`; internal JSR/LEA, tail JMP `$FFE000`, and all seven inventory records were verified. Ownership remains unresolved. Next candidate: COM_20.P +0x906A.


## 2026-11-28 queue follow-up

COM_20.P +0x906A was closed as DEDUP_SKIPPED with zero parks. Its 62-byte range [0x906A,0x90A8) (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011) matches COM_10/11/12/13/14.P. Caller +0x9054, internal JSR +0x9072→+0x90A8, poll loop, RTS +0x90A6 and all six COM inventory records were verified; SRUN_A/M/X match only aligned signatures. Next candidate: COM_20.P +0x90A8.


## 2026-11-28 queue follow-up

COM_20.P +0x90A8 was closed as DEDUP_SKIPPED with zero parks. Its 46-byte range [0x90A8,0x90D6) (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170) matches COM_10/11/12/13/14.P and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072, RTS +0x90D4, and all seven inventory records were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_21.P +0x0102.


## 2026-11-28 queue follow-up

COM_21.P +0x0102 was closed as DEDUP_SKIPPED with zero parks. Its 32-byte range [0x0102,0x0122) (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90) matches COM_10/11/12/13/14/20.P. Caller +0x0030, internal BSR.W to +0x3B40, RTS +0x0120 and all seven inventory records were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_21.P +0x0122.


## 2026-11-28 queue follow-up

COM_21.P +0x0122 was closed as DEDUP_SKIPPED with zero parks. The provisional boundary was already corrected in COM_20 to the 204-byte range [0x0122,0x01EE) (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903); COM_21 matches COM_10/11/12/13/14/20.P. Caller +0x0040, DBRA +0x01BC to +0x01BA, RTS +0x01EC, and all seven inventory records were verified. Next candidate: COM_21.P +0x0224.


## 2026-11-28 queue follow-up

COM_21.P +0x0224 was closed as DEDUP_SKIPPED with zero parks. Its 30-byte range [0x0224,0x0242) (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12) matches COM_10/11/12/13/14/20.P and SRUN_A.P [0x053A,0x0558). Eight callers, BEQ.B poll loop, RTS +0x0240 and all eight inventory records were verified; prior scan evidence was reused. Ownership remains unresolved. Next candidate: COM_21.P +0x157C.

## 2026-11-28 queue follow-up

`COM_21.P [0x157C,0x15AA)` closed as `DEDUP_SKIPPED` with zero parks. The 46-byte range (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x157C, plus SRUN_A.P `[0x1910,0x193E)`. All eight inventory hashes and lengths match; caller +0x0178, DBRA loop and RTS were checked. Ownership remains unresolved. Next candidate: COM_21.P +0x15AA.

## 2026-11-28 queue follow-up

`COM_21.P [0x15AA,0x15DE)` closed as `DEDUP_SKIPPED` with zero parks. The 52-byte dispatcher (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`) is byte-identical to COM_10.P through COM_14.P and COM_20.P at +0x15AA and SRUN_A.P `[0x193E,0x1972)`. All eight inventory hashes and lengths match. Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 reaches +0x15B6 past RTS +0x15B4; BEQ.B +0x15DA loops to +0x15BC; final RTS +0x15DC. Ownership remains unresolved. Next candidate: COM_21.P +0x2D12.

## 2026-11-28 queue follow-up

`COM_21.P [0x2D12,0x2D1A)` closed as `DEDUP_SKIPPED` with zero parks. The eight-byte helper (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`) matches COM_10.P through COM_14.P and COM_20.P at +0x2D12 and SRUN_A.P `[0x405A,0x4062)`. All eight inventory records match. Caller +0x000E is JSR(PC); the body is `MOVE.L #$BD00,D0; RTS` at +0x2D18. Ownership remains unresolved. Next candidate: COM_21.P +0x2E54.

## 2026-11-28 queue follow-up

`COM_21.P [0x2E54,0x2E76)` closed as `DEDUP_SKIPPED` with zero parks. Its 34-byte body (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x2E54. All 46 executable-candidate inventories match. Caller +0x0112 is BSR.W; the five-instruction body ends in RTS +0x2E74. The prior scan recorded 31 exact COM copies and 43 aligned full signatures; authorship remains unresolved. Next candidate: COM_21.P +0x2F7C.

## 2026-11-28 queue follow-up

`COM_21.P [0x2F7C,0x2F88)` closed as `DEDUP_SKIPPED` with zero parks. The 12-byte poll helper (SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x2F7C and SRUN_A.P `[0x42C4,0x42D0)`. All 46 executable-candidate inventory records match. Four callers and the BEQ loop/RTS were confirmed; prior 43-copy scan reused. Ownership remains unresolved. Next candidate: COM_21.P +0x325C.

## 2026-11-28 queue follow-up

`COM_21.P [0x325C,0x3296)` closed as `DEDUP_SKIPPED` with zero parks. The corrected 58-byte routine (SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`) matches COM_10.P through COM_14.P and COM_20.P at +0x325C and SRUN_A.P `[0x45A4,0x45DE)`. All 46 executable-candidate inventory records match. Caller +0x3BC6 is BSR.W; BNE.W stays in range and RTS +0x3294 ends the routine. Prior 35-copy scan reused; ownership remains unresolved. Next candidate: COM_21.P +0x3784.

## 2026-11-28 queue follow-up

`COM_21.P [0x3784,0x3826)` closed as `DEDUP_SKIPPED` with zero parks. Its 162-byte body (SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x3784. All 46 executable-candidate inventories match. Caller +0x008C is JSR(PC); internal BSR.W calls reach +0x3874 and +0x3826; RTS exits are +0x3796 and +0x3824. Ownership remains unresolved. Next candidate: COM_21.P +0x3826.

## 2026-11-28 queue follow-up

`COM_21.P [0x3826,0x386C)` closed as `DEDUP_SKIPPED` with zero parks. Its 70-byte table-walk helper (SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x3826, plus SRUN_A.P `[0x4B6E,0x4BB4)`. All 46 executable-candidate inventories match. Caller +0x3818, BNE.W branch, internal call to adjacent +0x386C and RTS +0x386A were verified. Ownership remains unresolved. Next candidate: COM_21.P +0x386C.

## 2026-11-28 queue follow-up

`COM_21.P [0x386C,0x3874)` closed as `DEDUP_SKIPPED` with zero parks. The eight-byte helper (SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x386C, plus SRUN_A.P `[0x4BB4,0x4BBC)`. All 46 executable-candidate inventories match. Caller +0x3846 is BSR.W; two MOVE.B instructions end in RTS +0x3872. Ownership remains unresolved. Next candidate: COM_21.P +0x3874.

## 2026-11-28 queue follow-up

`COM_21.P [0x3874,0x39DA)` closed as `DEDUP_SKIPPED` with zero parks. Its 358-byte body (SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`) exactly matches COM_10.P through COM_14.P and COM_20.P, SRUN_A.P `[0x4BBC,0x4D22)`, SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E. All 46 executable-candidate inventories match. Caller +0x3804, three RTS exits and branch bounds were checked; prior 34-copy scan reused. Ownership remains unresolved. Next candidate: COM_21.P +0x3B40.

## 2026-11-28 queue follow-up

`COM_21.P [0x3B40,0x3B7E)` closed as `DEDUP_SKIPPED` with zero parks. Its 62-byte initializer (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x3B40 and SRUN_A.P `[0x30A6,0x30E4)`. All 46 executable-candidate inventories match. Three callers, the in-range BNE.B and RTS +0x3B7C were verified; prior 34-copy scan reused. Ownership remains unresolved. Next candidate: COM_21.P +0x3B7E.

## 2026-11-28 queue follow-up

`COM_21.P [0x3B7E,0x3BE8)` closed as `DEDUP_SKIPPED` with zero parks. The 106-byte body (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x3B7E. All 46 executable-candidate inventories match. Caller +0x0088, BNE/DBRA paths, indirect JSR +0x3BB6 and RTS +0x3BE6 were verified. SRUN_A.P +0x30E4 is only a signature near-match. Prior 30-body/34-signature scan reused; authorship unresolved. Next candidate: COM_21.P +0x9004.

## 2026-11-28 queue follow-up

`COM_21.P [0x9004,0x9036)` closed as `DEDUP_SKIPPED` with zero parks. Its 50-byte body (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x9004 plus SRUN_A.P `[0x4D90,0x4DC2)`. All 46 executable-candidate inventories match. Absolute callers +0x0092/+0x00C6 map `$FF9004` to file +0x9004 under base `$FF0000`; +0x2D74 is BSR.W; RTS +0x9034 ends the body. Ownership remains unresolved. Next candidate: COM_21.P +0x9054.

## 2026-11-28 queue follow-up

`COM_21.P [0x9054,0x906A)` closed as `DEDUP_SKIPPED` with zero parks. Its 22-byte trampoline (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x9054 plus SRUN_A.P `[0x4DE0,0x4DF6)`. All 46 executable-candidate inventories match. Caller +0x0116 maps absolute JSR `$FF9054` to file +0x9054 under base `$FF0000`; internal JSR/LEA and tail JMP were verified. Ownership remains unresolved. Next candidate: COM_21.P +0x906A.

## 2026-11-28 queue follow-up

`COM_21.P [0x906A,0x90A8)` closed as `DEDUP_SKIPPED` with zero parks. Its 62-byte poll helper (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x906A. All 46 executable-candidate inventories match. Caller +0x9054, internal JSR to +0x90A8, BTST/BNE poll loop and RTS +0x90A6 were verified. SRUN_A/M/X are signature-only, not exact copies. Ownership remains unresolved. Next candidate: COM_21.P +0x90A8.

## 2026-11-28 queue follow-up

`COM_21.P [0x90A8,0x90D6)` closed as `DEDUP_SKIPPED` with zero parks. Its 46-byte reset helper (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`) exactly matches COM_10.P through COM_14.P and COM_20.P at +0x90A8 plus SRUN_A.P `[0x4E34,0x4E62)`. All 46 executable-candidate inventories match. Caller +0x9072 is JSR(PC); RTS +0x90D4 ends the helper. Ownership remains unresolved. Next candidate: COM_22.P +0x0102.

## 2026-11-28 queue follow-up

`COM_22.P [0x0102,0x0122)` closed as `DEDUP_SKIPPED` with zero parks. Its 32-byte body (SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x0102. All 46 executable-candidate inventory hashes and lengths match. Caller +0x0030 is BSR.W; internal BSR.W reaches +0x3B40; RTS +0x0120 ends the handler. Ownership remains unresolved. Next candidate: COM_22.P +0x0122.

## 2026-11-28 queue follow-up

`COM_22.P [0x0122,0x01EE)` closed as `PARTIAL`, with one park and no new authored match. The 204-byte routine (SHA-256 `41f10cbfdd3fb55d9f031793e598dee00d9e7e9f6df83756c33f005d83552897`) occurs exactly at +0x0122 in COM_22.P and COM_34.P; its 31-instruction mnemonic/size template is aligned in 31 COM overlays. Against COM_10.P through COM_14.P and COM_20.P/COM_21.P, the only byte difference is +0x0141: `$FFA4AE` rather than `$FFA4A6`. All 46 executable-candidate inventory hashes and lengths match. Caller +0x0040 and internal BSR/DBRA/RTS control flow were verified. Ownership remains unresolved. Next candidate: COM_22.P +0x0224.

## 2026-11-28 queue follow-up

`COM_22.P [0x0224,0x0242)` closed as `DEDUP_SKIPPED` with zero parks. Its 30-byte helper (SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x0224 and SRUN_A.P [0x053A,0x0558). All 46 executable-candidate inventories match. Caller +0x004C is JSR(PC); BEQ.B +0x0236 loops to +0x0230; RTS +0x0240 ends the helper. Ownership remains unresolved. Next candidate: COM_22.P +0x157C.

## 2026-11-28 queue follow-up

`COM_22.P [0x157C,0x15AA)` closed as `DEDUP_SKIPPED` with zero parks. Its 46-byte state-copy helper (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x157C and SRUN_A.P [0x1910,0x193E). All 46 executable-candidate inventories match. Caller +0x0178 is BSR.W; DBRA +0x158E loops to +0x158C; RTS +0x15A8 ends the helper. Ownership remains unresolved. Next candidate: COM_22.P +0x15AA.

## 2026-11-28 queue follow-up

`COM_22.P [0x15AA,0x15DE)` closed as `DEDUP_SKIPPED` with zero parks. Its 52-byte dispatcher (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x15AA and SRUN_A.P [0x193E,0x1972). All 46 executable-candidate inventories match. Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 bypasses RTS +0x15B4; BEQ.B +0x15DA loops to +0x15BC; RTS +0x15DC ends the routine. Ownership remains unresolved. Next candidate: COM_22.P +0x2D12.

## 2026-11-28 queue follow-up

`COM_22.P [0x2D12,0x2D1A)` closed as `DEDUP_SKIPPED` with zero parks. Its eight-byte constant-return helper (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x2D12 and SRUN_A.P [0x405A,0x4062). All 46 executable-candidate inventories match. Caller +0x000E is JSR(PC); MOVE.L #$BD00,D0; RTS +0x2D18. Ownership remains unresolved. Next candidate: COM_22.P +0x2E54.

## 2026-11-28 queue follow-up

`COM_22.P [0x2E54,0x2E76)` closed as `DEDUP_SKIPPED` with zero parks. Its 34-byte helper (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x2E54. All 46 executable-candidate inventories match. Caller +0x0112 is BSR.W; five instructions end in RTS +0x2E74. Ownership remains unresolved. Next candidate: COM_22.P +0x2F7C.

## 2026-11-28 queue follow-up

`COM_22.P [0x2F7C,0x2F88)` closed as `DEDUP_SKIPPED` with zero parks. Its 12-byte polling helper (SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x2F7C and SRUN_A.P +0x42C4. All 46 executable-candidate inventories match. Callers +0x003C/+0x0050 are JSR(PC); +0x0170/+0x2DA2 are BSR.W; BEQ.B +0x2F84 loops to +0x2F7C; RTS +0x2F86 ends the helper. Ownership remains unresolved. Next candidate: COM_22.P +0x325C.

## 2026-11-28 queue follow-up

`COM_22.P [0x325C,0x3296)` closed as `DEDUP_SKIPPED` with zero parks. Its 58-byte helper (SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x325C and SRUN_A.P [0x45A4,0x45DE). All 46 executable-candidate inventories match. Caller +0x3BC6 is BSR.W; BNE.W +0x3266 reaches +0x3270; RTS +0x3294 ends the body. Ownership remains unresolved. Next candidate: COM_22.P +0x3784.

## 2026-11-28 queue follow-up

`COM_22.P [0x3784,0x3826)` closed as `DEDUP_SKIPPED` with zero parks. Its 162-byte dispatcher (SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x3784. All 46 executable-candidate inventories match. Caller +0x008C is JSR(PC); internal BSR.W calls reach +0x3874 and +0x3826; 37 instructions have RTS exits +0x3796/+0x3824; branches and DBRA stay in range. Ownership remains unresolved. Next candidate: COM_22.P +0x3826.

## 2026-11-28 queue follow-up

`COM_22.P [0x3826,0x386C)` closed as `DEDUP_SKIPPED` with zero parks. Its 70-byte table-walk helper (SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x3826 and SRUN_A.P [0x4B6E,0x4BB4). All 46 executable-candidate inventories match. Caller +0x3818 is BSR.W; BNE.W +0x3842 reaches +0x384A; internal BSR.W +0x3846 reaches +0x386C; loop bounds and RTS +0x386A were verified. Ownership remains unresolved. Next candidate: COM_22.P +0x386C.

## 2026-11-28 queue follow-up

`COM_22.P [0x386C,0x3874)` closed as `DEDUP_SKIPPED` with zero parks. Its eight-byte helper (SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x386C and SRUN_A.P [0x4BB4,0x4BBC). All 46 executable-candidate inventories match. Caller +0x3846 is BSR.W; body is MOVE.B D2,(A1,D3.W); MOVE.B D3,D2; RTS +0x3872. Ownership remains unresolved. Next candidate: COM_22.P +0x3874.

## 2026-11-28 queue follow-up

`COM_22.P [0x3874,0x39DA)` closed as `DEDUP_SKIPPED` with zero parks. Its 358-byte dispatcher (SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x3874, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E. All 46 executable-candidate inventories match. Caller +0x3804 is BSR.W; 107 instructions; no internal calls; RTS exits +0x38B6/+0x3904/+0x39D8; branches stay in range. Ownership remains unresolved. Next candidate: COM_22.P +0x3B40.

## 2026-11-28 queue follow-up

`COM_22.P [0x3B40,0x3B7E)` closed as `DEDUP_SKIPPED` with zero parks. Its 62-byte initializer (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x3B40 and SRUN_A.P [0x30A6,0x30E4). All 46 executable-candidate inventories match. Callers +0x00B6/+0x0102/+0x017C are BSR.W; BNE.B +0x3B4C reaches +0x3B52; RTS +0x3B7C ends the helper. Ownership remains unresolved. Next candidate: COM_22.P +0x3B7E.

## 2026-11-28 queue follow-up

`COM_22.P [0x3B7E,0x3BE8)` closed as `DEDUP_SKIPPED` with zero parks. Its 106-byte routine (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x3B7E. All 46 executable-candidate inventories match. Caller +0x0088 is JSR(PC); BNE +0x3B84 reaches +0x3BC6; DBRA +0x3BC2 loops to +0x3B9E; indirect JSR +0x3BB6; RTS +0x3BE6. SRUN_A.P +0x30E4 is signature-only, not exact. Ownership remains unresolved. Next candidate: COM_22.P +0x9004.

## 2026-11-28 queue follow-up

`COM_22.P [0x9004,0x9036)` closed as `DEDUP_SKIPPED` with zero parks. Its 50-byte overlay helper (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x9004 and SRUN_A.P [0x4D90,0x4DC2). All 46 executable-candidate inventories match. Absolute JSR callers +0x0092/+0x00C6 map to file +0x9004 under base `$FF0000`; caller +0x2D74 is BSR.W. Eight instructions end at RTS +0x9034. Ownership remains unresolved. Next candidate: COM_22.P +0x9054 (caller +0x0116).

## 2026-11-28 queue follow-up

`COM_22.P [0x9054,0x906A)` closed as `DEDUP_SKIPPED` with zero parks. Its 22-byte trampoline (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x9054 plus SRUN_A.P [0x4DE0,0x4DF6). All 46 executable-candidate inventories match. Caller +0x0116 is JSR $FF9054 and resolves to overlay +0x9054 under base `$FF0000`; the body calls +0x906A, JSRs $FFE010, sets A2 to $A00008 and tail-jumps to $FFE000. Ownership remains unresolved. Next candidate: COM_22.P +0x906A (caller +0x9054).

## 2026-11-28 queue follow-up

`COM_22.P [0x906A,0x90A8)` closed as `DEDUP_SKIPPED` with zero parks. Its 62-byte routine (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`) exactly matches COM_10.P through COM_14.P and COM_20.P/COM_21.P at +0x906A. All 46 executable-candidate inventories match. Caller +0x9054 is JSR(PC); the helper calls +0x90A8, polls the Z80 bus, copies the loader and ROM image, and returns at +0x90A6. SRUN_A/M/X are aligned-signature-only. Ownership remains unresolved. Next candidate: COM_22.P +0x90A8 (caller +0x9072).

## 2026-11-28 queue follow-up

`COM_22.P [0x90A8,0x90D6)` closed as `DEDUP_SKIPPED` with zero parks. Its 46-byte reset helper (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`) exactly matches COM_10.P through COM_14.P, COM_20.P/COM_21.P at +0x90A8 and SRUN_A.P [0x4E34,0x4E62). All 46 executable-candidate inventories match. Caller +0x9072 is JSR(PC); 17 instructions write $0000/$0100 to $A11200 with NOP delay and end in RTS +0x90D4. Ownership remains unresolved. Next candidate: COM_23.P +0x00AC (callers +0x0054/+0x0132/+0x353C).

## 2026-11-28 queue follow-up

`COM_23.P [0x00AC,0x00C8)` closed `PARTIAL` with one park. Its 28-byte helper (SHA-256 `3efb3c1c7adb8b7eda6c5fc7ba88aaef82dd9b472562485e1249b1463733f980`) copies 128 bytes from $200000 to $FFB852, clears the first word and returns. All 46 executable-candidate inventories and callers +0x0054/+0x0132/+0x353C match their expected hashes/targets. Exact body occurs at COM_23/COM_24 +0xAC; aligned seven-instruction size signature appears nine times including COM_42/43/44/53/54 +0xAC and COM_68.P +0xEA. Likely initialization behavior is not proof of authorship; no source-level match. Next candidate: COM_23.P +0x00C8 (caller +0x0030).

## 2026-11-28 queue follow-up

`COM_23.P [0x00C8,0x00E8)` closed `PARTIAL` with one park. Its 32-byte body (SHA-256 `4ef610ddefb7d40a93ddb0c37df98c8b9d0900c5cde523c4297caefdb3071632`) calls +0x2FE6, manipulates SR and $FFB8D2, calls +0x35EA and $FF8942, restores SR and returns at +0x00E6. Exact body occurs only in COM_23/COM_24 +0xC8; the full seven-instruction size signature has 40 aligned occurrences. All 46 executable-candidate inventories match. No authorship or source match is confirmed. Next candidate: COM_23.P +0x00E8 (caller +0x0040).

## 2026-11-28 queue follow-up

`COM_23.P [0x00E8,0x0184)` closed `PARTIAL` with one park. Its 156-byte initializer (SHA-256 `7a5473df481811cf7fa53e54856c84920c6182706b84e4f8a11c9618363f5b4b`) has 24 linear instructions, six nearby calls and RTS +0x0182. Exact bytes occur only at COM_23/COM_24 +0xE8; full instruction-size signature appears at eight aligned starts. All 46 executable-candidate inventories match. Ownership and source match remain unresolved. Next candidate: COM_23.P +0x01BA (caller +0x017E).

## 2026-11-29 queue follow-up

`COM_23.P [0x01BA,0x01E8)` closed `PARTIAL` with one park. Its 46-byte helper (SHA-256 `c10a72024a371ffe7bc7fea26c31b3478a595ca0e0d1aea2568c318d8c220f6c`) writes fixed values to $FFB8B8/$FFB8BA/$FFB8BC, fills $FFB8BE-$FFB8C5 with $DD and returns at +0x01E6. Exact body occurs only in COM_23/COM_24 +0x1BA; aligned instruction-size signature appears at 40 starts. All 46 executable-candidate inventories match. Authorship remains unresolved. Next candidate: COM_23.P +0x01E8 (callers +0x004C/+0x012A/+0x350E/+0x3512/+0x3516/+0x351A/+0x3534/+0x3558).

## 2026-11-29 queue follow-up

`COM_23.P [0x01E8,0x01F8)` closed `PARTIAL` with one park. The 16-byte routine (SHA-256 `be14084aeee3b3ace94b41bf9443a9a1f3f37ade9caf67cf7d0cf76ea14c2ab8`) polls $FFB8F4 until its value changes, then returns at +0x01F6. Eight callers were verified. Exact body occurs only in COM_23/COM_24 +0x1E8; the generic aligned four-instruction signature appears ten times, including SRUN_S.PRG +0x264. All 46 executable-candidate inventories match; no source match or ownership attribution. Next candidate: COM_23.P +0x17F6 (caller +0x0136).

## 2026-11-29 queue follow-up

`COM_23.P [0x17F6,0x1824)` closed `PARTIAL` with one park. Its 46-byte helper (SHA-256 `562f879be0eb77c50bd482d8dba95138ea587823f0f2f4667782294eb1520d10`) copies eight longs from $210000 to $FFC5C0, copies a state long to $FFB90C, clears two flags and returns at +0x1822. Exact bytes occur only in COM_23/COM_24 +0x17F6; the full instruction-size signature appears at 43 starts, including signature-only SRUN_A/M/X +0x1910/+0x1C7E/+0x1660. All 46 executable-candidate inventories match. Authorship and source match remain unresolved. Next candidate: COM_23.P +0x1824 (caller +0x0064).

## 2026-11-29 queue follow-up

`COM_23.P [0x1824,0x1858)` closed `PARTIAL` with one park. Its 52-byte routine (SHA-256 `fc7dffc03004d13f836bc167e9d421575243413dce7158c765772d2966c08eef`) has early and terminal RTS paths, clears state, loops over words and calls indirectly through the table at +0x1858. Exact bytes occur only in COM_23/COM_24 +0x1824; 14-instruction signature occurs at 43 starts including SRUN_A/M/X signatures. All 46 inventories match. No source match or attribution. Next candidate: COM_23.P +0x2FE6 (callers +0x00C8/+0x013A).

## 2026-11-29 queue follow-up

`COM_23.P [0x2FE6,0x3010)` closed `PARTIAL` with one park. Its 42-byte helper (SHA-256 `6ab0d8b1f7865be6cdb6dbbe6cd481f2c682ab4dcb447abc06a99c77d6eaf481`) clears 0x600 longwords at $FFC800 and four words at $23E4F8 with $82 stride. The exact body appears at COM_23/24 +0x2FE6 and COM_42/43/44/53/54/74 +0x3592. All 46 executable-candidate inventories match. No source match or ownership attribution. Next candidate: COM_23.P +0x3010 (caller +0x0068).

## 2026-11-29 queue follow-up

`COM_23.P [0x3010,0x3064)` closed `PARTIAL` with one park. The 84-byte routine (SHA-256 `08b8c445d5fcd8b2e7dbcf7bccdf47d0bbc82f2cd94df81623d47b10f0a767f0`) processes 48 records at $FFC800 with an 0x80 stride, invokes flagged callbacks indirectly, calls +0x3980, updates a 32-byte state table and returns at +0x3062. Exact body/signature occurs only in COM_23/COM_24 +0x3010; all 46 inventories match. No source match or ownership attribution. Next candidate: COM_23.P +0x34A8 (caller +0x000E).


## 2026-11-29 queue follow-up

`COM_23.P [0x34A8,0x34B0)` closed `PARTIAL` at park 1. The eight-byte `$B200` constant-return helper is exact at eight COM overlay positions, but its generic aligned instruction-size signature appears 1,920 times; neither result attributes source or ownership. All 46 executable inventory input hashes and lengths validated. Continue with the generated candidate `COM_23.P +0x35EA` (caller +0x00D8), after checking the dated log.


## 2026-11-29 queue follow-up - +35EA

`COM_23.P [0x35EA,0x360C)` closed `PARTIAL` at park 1. The 34-byte hardware-register initializer is exact at eight COM overlay positions, while its full aligned mnemonic/size signature appears at 43 starts, including SRUN_A/M/X. Source and ownership remain unresolved; preserve the bytes. Continue with `COM_23.P +0x36C2` (callers +0x003C/+0x0050/+0x012E/+0x3538) after checking dated logs.


## 2026-11-29 queue follow-up - +36C2

`COM_23.P [0x36C2,0x36CE)` is a 12-byte exact alias of the previously screened COM/SRUN_A CD-register poll helper (43 copies); it closed `DEDUP_SKIPPED`, with no park or match-count change. The four current callers were verified and do not change attribution. Continue with `COM_23.P +0x3980` (caller +0x3042) after checking dated logs.


## 2026-11-29 queue follow-up - +3980

`COM_23.P [0x3980,0x39BA)` closed `PARTIAL` at park 1. The 58-byte seed-mixing helper is exact only in COM_23/COM_24; its aligned 18-instruction signature appears at 43 starts including SRUN_A/M/X. An RNG-like role is an inference; ownership/source remain unresolved. Continue with `COM_23.P +0x3EBA` (caller +0x006C) after checking dated logs.


## 2026-11-29 queue follow-up - +3EBA

`COM_23.P [0x3EBA,0x3F36)` closed `PARTIAL` at park 1. The 124-byte handler processes a 48-record table and calls +0x3F84/+0x3F36. Exact body and full aligned signature occur only in COM_23/COM_24. Ownership/source remain unresolved. Continue with `COM_23.P +0x3F36` (caller +0x3F28) after checking dated logs.


## 2026-11-29 queue follow-up - +3F36

`COM_23.P [0x3F36,0x3F7C)` closed `PARTIAL` at park 1. The 70-byte nested-loop table walker is exact only in COM_23/COM_24; its size signature occurs at 43 starts including SRUN_A/M/X. No source or ownership attribution was established. Continue with `COM_23.P +0x3F7C` (caller +0x3F56) after checking dated logs.


## 2026-11-29 queue follow-up - +3F7C

`COM_23.P [0x3F7C,0x3F84)` is byte-identical to the previously screened eight-byte COM_22 helper at +0x386C; it closed `DEDUP_SKIPPED` with zero parks. Its caller at +0x3F56 was verified and adds no attribution. Continue with `COM_23.P +0x3F84` (caller +0x3F14) after checking dated logs.


## 2026-11-29 queue follow-up - +3F84

`COM_23.P [0x3F84,0x4078)` closed `PARTIAL` at park 1. The 244-byte object-processing routine is exact only in COM_23/COM_24; its full aligned signature is also unique to those inputs. It appears game-specific, but authorship is unproven. Continue with `COM_23.P +0x88C4` (callers +0x0072/+0x350A) after checking dated logs.


## 2026-11-29 queue follow-up - +88C4

`COM_23.P [0x88C4,0x88F6)` closed `PARTIAL` at park 1. The 50-byte routine sets `$FFB842-$FFB845` and `$FFB8D2`; its exact bytes occur only in COM_23/COM_24, while a size-only setup pattern appears broadly with different register operands. Source and ownership remain unresolved. Continue with `COM_23.P +0x8942` (caller +0x00DC) after checking dated logs.


## 2026-11-29 queue follow-up - +8942

`COM_23.P [0x8942,0x8958)` is an exact alias of the screened COM_22/SRUN_A trampoline, so it closed `DEDUP_SKIPPED` with zero parks. Its absolute caller mapping was verified and adds no new ownership evidence. Continue with `COM_23.P +0x8958` (caller +0x8942) after checking dated logs.


## 2026-11-29 queue follow-up - +8958

`COM_23.P [0x8958,0x8996)` closed `PARTIAL` at park 1. The 62-byte Z80 bus/program transfer helper recurs exactly in COM_23/COM_24; a broader aligned signature appears across COM overlays and SRUN modules. This suggests shared runtime/vendor support; supplier is unconfirmed. Preserve without decompilation. Continue with `COM_23.P +0x8996` (caller +0x8960) after checking dated logs.


## 2026-11-29 queue follow-up - +8996

`COM_23.P [0x8996,0x89C4)` is byte-identical to the previously screened 46-byte COM_22 Z80 reset helper and SRUN_A copy; it closed `DEDUP_SKIPPED` with zero parks. Continue with `COM_24.P +0x00AC` (callers +0x0054/+0x0132/+0x353C) after checking the dated logs for the COM_23 alias.


## 2026-11-29 queue follow-up - COM_24 +00AC

`COM_24.P [0x00AC,0x00C8)` is byte-identical to the previously screened COM_23 +0x00AC helper; it closed `DEDUP_SKIPPED` with zero parks. Callers and inventory were rechecked. Continue with `COM_24.P +0x00C8` (caller +0x0030) after checking dated logs.


## 2026-11-29 queue follow-up - COM_24 +00C8

`COM_24.P [0x00C8,0x00E8)` is byte-identical to the previously screened COM_23 +0x00C8 handler; it closed `DEDUP_SKIPPED` with zero parks. Caller and inventory checks matched. Continue with `COM_24.P +0x00E8` (caller +0x0040) after checking dated logs.

## 2026-11-29 queue follow-up - COM_24 +00E8

`COM_24.P [0x00E8,0x0184)` is byte-identical to the previously screened `COM_23.P [0x00E8,0x0184)` routine (156 bytes, SHA-256 `7a5473df481811cf7fa53e54856c84920c6182706b84e4f8a11c9618363f5b4b`). The prior 24-instruction aligned scan already included COM_24; caller +0x0040 is BSR.W. It closed `DEDUP_SKIPPED` with zero parks; no new source attribution was found. Next: `COM_24.P +0x01BA` (caller +0x017E); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +01BA

`COM_24.P [0x01BA,0x01E8)` is byte-identical to the previously screened `COM_23.P [0x01BA,0x01E8)` routine (46 bytes, SHA-256 `c10a72024a371ffe7bc7fea26c31b3478a595ca0e0d1aea2568c318d8c220f6c`). The prior aligned six-instruction scan already included COM_24; caller +0x017E is BSR.W. It closed `DEDUP_SKIPPED` with zero parks; no new source attribution was found. Next: `COM_24.P +0x01E8` (callers +0x004C/+0x012A/+0x350E/+0x3512/+0x3516/+0x351A/+0x3534/+0x3558); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +01E8

`COM_24.P [0x01E8,0x01F8)` is byte-identical to the previously screened `COM_23.P [0x01E8,0x01F8)` routine (16 bytes, SHA-256 `be14084aeee3b3ace94b41bf9443a9a1f3f37ade9caf67cf7d0cf76ea14c2ab8`). The prior ten-start aligned four-instruction scan included COM_24 and SRUN_S.PRG +0x264; all eight callers resolve to the entry. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x17F6` (caller +0x0136); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +17F6

`COM_24.P [0x17F6,0x1824)` is byte-identical to the previously screened `COM_23.P [0x17F6,0x1824)` routine (46 bytes, SHA-256 `562f879be0eb77c50bd482d8dba95138ea587823f0f2f4667782294eb1520d10`). The prior exact-body and 43-start aligned scan included COM_24 and SRUN_A/M/X templates; caller +0x0136 is BSR.W. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x1824` (caller +0x0064); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +1824

`COM_24.P [0x1824,0x1858)` is byte-identical to the previously screened `COM_23.P [0x1824,0x1858)` routine (52 bytes, SHA-256 `fc7dffc03004d13f836bc167e9d421575243413dce7158c765772d2966c08eef`). The prior 43-start aligned scan included COM_24; caller +0x0064 is JSR(PC). The two RTS exits are +0x182E/+0x1856, and the indirect jump table starts at +0x1858 outside the function. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x2FE6` (callers +0x00C8/+0x013A); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +2FE6

`COM_24.P [0x2FE6,0x3010)` is byte-identical to the previously screened `COM_23.P [0x2FE6,0x3010)` routine (42 bytes, SHA-256 `6ab0d8b1f7865be6cdb6dbbe6cd481f2c682ab4dcb447abc06a99c77d6eaf481`). The prior scan found the same 11-instruction body in COM_23/24 and six other overlays; callers +0x00C8/+0x013A are BSR.W. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x3010` (caller +0x0068); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +3010

`COM_24.P [0x3010,0x3064)` is byte-identical to the previously screened `COM_23.P [0x3010,0x3064)` routine (84 bytes, SHA-256 `08b8c445d5fcd8b2e7dbcf7bccdf47d0bbc82f2cd94df81623d47b10f0a767f0`). The prior exact-body scan found it only at COM_23/24 +0x3010; caller +0x0068 is JSR(PC). The 48-record walker invokes an indirect callback for flagged records, then updates state and returns at +0x3062. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x34A8` (caller +0x000E); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +34A8

`COM_24.P [0x34A8,0x34B0)` is byte-identical to the previously screened `COM_23.P [0x34A8,0x34B0)` eight-byte constant-return helper (SHA-256 `7ed9e4f6cd7021a551b5829ed08b75ecc23e1a1f40bd3232fe058f7954e4cc9d`). The prior exact scan included eight COM overlays; the 1,920-start size-only signature was not useful for attribution and was not repeated. Caller +0x000E is JSR(PC). It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x35EA` (caller +0x00D8); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +35EA

`COM_24.P [0x35EA,0x360C)` is byte-identical to the previously screened `COM_23.P [0x35EA,0x360C)` 34-byte routine (SHA-256 `0a4713f1c394b8dc2c793d2c1c544fd4c19af9507a4e65f1153dcb1a6b7f91ba`). The prior scan already included eight exact COM copies and a 43-start aligned signature; caller +0x00D8 is BSR.W. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x36C2` (callers +0x003C/+0x0050/+0x012E/+0x3538); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +36C2

`COM_24.P [0x36C2,0x36CE)` is byte-identical to the screened `COM_22.P [0x2F7C,0x2F88)` CD-register polling helper (12 bytes, SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). The earlier scan found 43 exact copies across the executable inventory; the four COM_24 callers were rechecked. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x3980` (caller +0x3042); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +3980

`COM_24.P [0x3980,0x39BA)` is byte-identical to the previously screened `COM_23.P [0x3980,0x39BA)` 58-byte state-mixing helper (SHA-256 `2e175e80aa3619112e52c3a2b8912d8f5aeafd8c22d5f8d847090a6065932e81`). The prior exact-body/signature scan already included COM_24 and 43 aligned starts; caller +0x3042 is BSR.W. The RNG-like interpretation remains an inference. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x3EBA` (caller +0x006C); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +3EBA

`COM_24.P [0x3EBA,0x3F36)` is byte-identical to the previously screened `COM_23.P [0x3EBA,0x3F36)` 124-byte record handler (SHA-256 `74f63b246fbe4eb70f2e2b651362341c7f3f7b669893e4352c535fb8945c25c5`). The prior exact-body and full aligned-signature evidence included COM_24; caller +0x006C is JSR(PC), with RTS exits +0x3ECC/+0x3F34. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x3F36` (caller +0x3F28); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +3F36

`COM_24.P [0x3F36,0x3F7C)` is byte-identical to the previously screened `COM_23.P [0x3F36,0x3F7C)` 70-byte table walker (SHA-256 `034498408f9fa82830336b0b43d09d162c68b0b6f15e953a2b250064b7b99395`). The prior exact scan included COM_24; its full 18-instruction-size signature appears at 43 starts including SRUN_A/M/X. Caller +0x3F28 is BSR.W. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x3F7C` (caller +0x3F56); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +3F84

`COM_24.P [0x3F84,0x4078)` is byte-identical to the previously screened `COM_23.P [0x3F84,0x4078)` 244-byte object-record renderer (SHA-256 `f91bb17b3705fb17cdc3a3a6cd2714b55ac00f78ecf13999262710c1fdca65a5`). The full-body and aligned-signature scan already included COM_24 and found only COM_23/24 copies; caller +0x3F14 is BSR.W to +0x3F84. Lead and GPT-6 Luna medium independently verified the body, caller, and all 46 executable inventory hashes/lengths. No new authorship evidence; it closed `DEDUP_SKIPPED` with zero parks. Ownership remains unresolved. Next: `COM_24.P +0x88C4` (callers +0x0072/+0x350A); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +88C4

`COM_24.P [0x88C4,0x88F6)` is byte-identical to the previously screened `COM_23.P [0x88C4,0x88F6)` 50-byte VDP/register setup routine (SHA-256 `d54e992ecd6f6479635808286eda5c7d45686ae828fc70e084e0238774b01f34`). The prior exact-body scan included COM_24 and found only COM_23/24 copies; the 43-start instruction-size scan covered related variants. Callers +0x0072 (absolute JSR `$FF88C4`) and +0x350A (BSR.W) were verified; all 46 executable inventory hashes/lengths match. No new supplier/authorship evidence; it closed `DEDUP_SKIPPED` with zero parks. Ownership remains unresolved. Next: `COM_24.P +0x8942` (caller +0x00DC); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +8942

`COM_24.P [0x8942,0x8958)` is byte-identical to the previously screened `COM_23.P` trampoline and also aliases `COM_22.P +0x9054` and `SRUN_A.P +0x4DE0` (22 bytes; SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). Caller +0x00DC is absolute JSR `$FF8942`; the veneer calls +0x8958 and shared addresses `$FFE010`/`$FFE000`. Lead and GPT-6 Luna medium independently verified the alias and all 46 executable inventory hashes/lengths. It closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved. Next: `COM_24.P +0x8958` (caller +0x8942); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +8958

`COM_24.P [0x8958,0x8996)` is byte-identical to the previously screened `COM_23.P` 62-byte RAM-transfer support routine (SHA-256 `35ce74ebe2b3d1e073765278cc15f57422bb16a74ecb6f72e0d559586ccbe597`). The exact-body and 43-start aligned-signature scan already included COM_24 and SRUN_A/M/X; caller +0x8942 is JSR(PC). It copies 8 bytes from `$FF89C4` and 0x1FF8 bytes from `$220000` to `$A00000`, with RTS +0x8994. All 46 executable inventory hashes/lengths match. No new ownership evidence; it closed `DEDUP_SKIPPED` with zero parks. Next: `COM_24.P +0x8996` (caller +0x8960); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_24 +8996

`COM_24.P [0x8996,0x89C4)` is byte-identical to the previously screened `COM_23.P` reset helper and aliases `COM_22.P +0x90A8` and `SRUN_A.P +0x4E34` (46 bytes; SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). Caller +0x8960 is JSR(PC). All 46 executable inventory hashes/lengths match; no new ownership evidence, so it closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x0102` (caller +0x0030); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +0102

`COM_30.P [0x0102,0x0122)` is byte-identical to the previously screened 32-byte shared COM handler at +0x0102 in COM_10/11/12/13/14/20/21/22 (SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`). Caller +0x0030 is BSR.W to +0x0102; all 46 executable inventory hashes/lengths match. The prior BIOS provenance check found only a common opcode prefix and did not identify source or supplier. No new authorship evidence; it closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x0122` (caller +0x0040); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +0122

`COM_30.P [0x0122,0x01EE)` is byte-identical to the previously screened 204-byte COM initializer at +0x0122 in COM_10/11/12/13/14/20/21 (SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`). The prior scan found 26 exact COM bodies and 31 aligned instruction signatures; caller +0x0040 is BSR.W and RTS is +0x01EC. All 46 executable inventory hashes/lengths match. COM_22's operand variant remains separately documented; this exact alias adds no authorship evidence and closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x0224` (callers +0x004C/+0x016C and +0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +0224

`COM_30.P [0x0224,0x0242)` is byte-identical to the previously screened 30-byte status-loop handler at COM_10/11/12/13/14/20/21/22 +0x0224 and `SRUN_A.P +0x053A` (SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`). The prior scan found 34 exact/template locations. All eight direct callers and the BEQ loop/RTS boundary were verified; all 46 executable inventory hashes/lengths match. It closed `DEDUP_SKIPPED` with zero parks; ownership remains unresolved. Next: `COM_30.P +0x157C` (caller +0x0178); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +157C

`COM_30.P [0x157C,0x15AA)` is byte-identical to the previously screened 46-byte state-copy helper in COM_10/11/12/13/14/20/21/22 and `SRUN_A.P [0x1910,0x193E)` (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`). The prior scan included 33 exact bodies, including COM_30. Caller +0x0178 is BSR.W; RTS is +0x15A8. All 46 executable inventory hashes/lengths match. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x15AA` (caller +0x0084); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +15AA

`COM_30.P [0x15AA,0x15DE)` is byte-identical to the previously screened 52-byte shared state dispatcher in COM_10/11/12/13/14/20/21/22 and `SRUN_A.P [0x193E,0x1972)` (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`). Prior scan found 35 exact bodies and 43 aligned signatures; caller +0x0084, both branch paths, and RTS exits were checked. All 46 executable inventory hashes/lengths match. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x2D12` (caller +0x000E); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +2D12

`COM_30.P [0x2D12,0x2D1A)` is byte-identical to the previously screened eight-byte constant helper in COM_10/11/12/13/14/20/21/22 and `SRUN_A.P [0x405A,0x4062)` (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`). Prior scan found 35 copies; caller +0x000E is JSR(PC), and RTS is +0x2D18. All 46 executable inventory hashes/lengths match. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x2E54` (caller +0x0112); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +2E54

`COM_30.P [0x2E54,0x2E76)` is byte-identical to the previously screened 34-byte COM setup routine at +0x2E54 in COM_10/11/12/13/14/20/21/22 (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`). Prior scans found 31 exact COM bodies and 43 aligned signatures, including COM_30; caller +0x0112 is BSR.W and RTS is +0x2E74. All 46 executable inventory hashes/lengths match. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x2F7C` (callers +0x003C/+0x0050/+0x0170/+0x2DA2); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +2F7C

`COM_30.P [0x2F7C,0x2F88)` is byte-identical to the 12-byte status-poll helper at COM_22.P +0x2F7C and COM_23/24.P +0x36C2 (SHA-256 `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa`). Callers +0x003C/+0x0050 are JSR(PC), and +0x0170/+0x2DA2 are BSR.W; each targets +0x2F7C. The body polls `$A12003` with a short BEQ loop and returns at +0x2F86. The prior 43-copy scan in `20261128-com22-2f7c-luna6m-01` applies; later COM_23/24 audits found no new ownership evidence. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x325C` (caller +0x3BC6); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +325C

`COM_30.P [0x325C,0x3296)` is byte-identical to `COM_20.P +0x325C` (58 bytes; SHA-256 `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b`). The 18-instruction routine ends with RTS at +0x3294; caller +0x3BC6 is BSR.W. The helper verified COM_30 file length/hash against inventory and confirmed the prior seven-input alias scan in `20261128-com20-325c-luna6m-01` applies. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x3784` (caller +0x008C); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +3784

`COM_30.P [0x3784,0x3826)` is byte-identical to the 162-byte dispatcher at COM_20/21/22.P +0x3784 (SHA-256 `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136`). The 37-instruction body has caller +0x008C JSR(PC), internal BSR.W calls at +0x3804/+0x3818, and RTS exits at +0x3796/+0x3824; all branches and loop targets stay in range. The prior 34-copy scan in `20261128-com20-3784-luna6m-01` and follow-up COM_21/22 audits cover this alias. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x3826` (caller +0x3818); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +3826

`COM_30.P [0x3826,0x386C)` is byte-identical to the 70-byte table-walk helper in COM_20/21/22.P +0x3826 and `SRUN_A.P [0x4B6E,0x4BB4)` (SHA-256 `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc`). The 18-instruction body has caller +0x3818 BSR.W, BNE.W +0x3842 to +0x384A, internal BSR.W +0x3846 to +0x386C, and RTS +0x386A. Prior COM_20/21/22 audits and the 35-copy scan cover this alias. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x386C` (caller +0x3846); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +386C

`COM_30.P [0x386C,0x3874)` is byte-identical to the eight-byte helper at COM_20/21/22.P +0x386C and `SRUN_A.P [0x4BB4,0x4BBC)` (SHA-256 `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b`). It decodes as `MOVE.B D2,(A1,D3.W); MOVE.B D3,D2; RTS` at +0x3872; caller +0x3846 is BSR.W. Prior COM_20/21/22 audits cover this helper, with the COM_21 scan verifying all 46 inventory records. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x3874` (caller +0x3804); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +3874

`COM_30.P [0x3874,0x39DA)` is byte-identical to the 358-byte routine at COM_20.P +0x3874, SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA, and SRUN_X.P +0x332E (SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`). The 107-instruction routine has caller +0x3804 BSR.W, no internal BSR/JSR, and RTS exits at +0x38B6/+0x3904/+0x39D8. COM_30 inventory identity was verified. The prior 34-copy scan cited in COM_20/21/22 attempts covers this alias. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x3B40` (callers +0x00B6/+0x0102/+0x017C); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +3B40

`COM_30.P [0x3B40,0x3B7E)` is byte-identical to the 62-byte initializer in COM_20/21/22.P +0x3B40 and `SRUN_A.P [0x30A6,0x30E4)` (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`). Callers +0x00B6/+0x0102/+0x017C are BSR.W to +0x3B40; BNE.B +0x3B4C targets +0x3B52; RTS is +0x3B7C. COM_30 inventory identity was verified; prior COM_20/21/22 attempts reuse the 34-copy scan. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x3B7E` (caller +0x0088); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +3B7E

`COM_30.P [0x3B7E,0x3BE8)` is byte-identical to the 106-byte routine at COM_20/21/22.P +0x3B7E (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`). The similar `SRUN_A.P +0x30E4` body is not byte-identical. The 27-instruction routine has caller +0x0088 JSR(PC), BNE/DBRA paths, indirect JSR +0x3BB6, BSR.W +0x3BC6 to +0x325C, and RTS +0x3BE6. The prior COM_20/21/22 scan covers this exact COM body. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x9004` (callers +0x0092/+0x00C6/+0x2D74); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +9004

`COM_30.P [0x9004,0x9036)` is byte-identical to the 50-byte helper in COM_20/21/22.P +0x9004 and `SRUN_A.P [0x4D90,0x4DC2)` (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`). The eight-instruction body returns at +0x9034. Callers +0x0092/+0x00C6 use absolute JSR `$FF9004`, resolving to file offset +0x9004 under base `$FF0000`; +0x2D74 is BSR.W. COM_30 inventory identity and prior 35-body/43-signature scan were verified. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x9054` (caller +0x0116); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +9054

`COM_30.P [0x9054,0x906A)` is byte-identical to the 22-byte trampoline in COM_20/21/22.P +0x9054 and `SRUN_A.P [0x4DE0,0x4DF6)` (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`). Caller +0x0116 is absolute JSR `$FF9054`, mapping to file offset +0x9054 under base `$FF0000`. The body executes JSR(PC) to +0x906A, JSR `$FFE010`, LEA `$A00008,A2`, then JMP `$FFE000`. COM_30 inventory identity and prior alias evidence are verified. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x906A` (caller +0x9054); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +906A

`COM_30.P [0x906A,0x90A8)` is byte-identical to the 62-byte helper at COM_20/21/22.P +0x906A (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`). The caller at +0x9054 is JSR(PC); internal JSR +0x9072 targets +0x90A8; BTST +0x9076 and BNE +0x907E form the poll loop; RTS is +0x90A6. SRUN_A/M/X have aligned signature matches only, not exact bodies. COM_30 inventory identity and prior COM_20/21/22 audits were verified. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_30.P +0x90A8` (caller +0x9072); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_30 +90A8

`COM_30.P [0x90A8,0x90D6)` is byte-identical to the 46-byte reset helper in COM_20/21/22.P +0x90A8 and `SRUN_A.P [0x4E34,0x4E62)` (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`). Caller +0x9072 is JSR(PC); the 17-instruction body returns at +0x90D4. COM_30 inventory identity and prior COM_20/21/22 alias scans were verified. It closed `DEDUP_SKIPPED` with zero parks. Next: `COM_31.P +0x0102` (caller +0x0030); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +0102

COM_31.P [0x0102,0x0122) is byte-identical to the 32-byte COM interrupt handler at COM_10.P +0x0102 (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Caller +0x0030 is BSR.W; seven instructions end at RTS +0x0120. The 48,384-byte COM_31 file hash matches inventory. The previous scan found 30 exact COM bodies and 40 aligned seven-instruction templates; no occurrence was found in SRUN_A/M/S/X. The attempt closed DEDUP_SKIPPED with zero parks and no new ownership evidence. Next: COM_31.P +0x0122 (caller +0x0040); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +0122

COM_31.P [0x0122,0x01EE) is the same 204-byte COM initializer screened in COM_10/11/12/13/14/20/21/30 (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). Caller +0x0040 is BSR.W; the 31-instruction body returns at +0x01EC. COM_31 length/hash match inventory. The prior scan found 26 exact bodies and 31 aligned signatures; COM_22 has an operand variant. The attempt closed DEDUP_SKIPPED with zero parks and no attribution change. Next: COM_31.P +0x0224 (eight callers); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +0224

COM_31.P [0x0224,0x0242) is a 30-byte exact alias of COM_30.P +0x0224 and SRUN_A.P +0x053A (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). Caller +0x004C is JSR(PC); seven BSR.W callers are +0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2. BEQ +0x0236 loops to +0x0230; RTS is +0x0240. Inventory identity and the prior 34-location alias scan were verified. The attempt closed DEDUP_SKIPPED with zero parks and no new ownership evidence. Next: COM_31.P +0x157C (caller +0x0178); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +157C

COM_31.P [0x157C,0x15AA) is a 46-byte exact alias of COM_30.P +0x157C and SRUN_A.P [0x1910,0x193E) (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). Caller +0x0178 is BSR.W; nine instructions end at RTS +0x15A8, with DBRA +0x158E to +0x158C. Inventory identity and the prior 33-copy scan were verified. The attempt closed DEDUP_SKIPPED with zero parks and no new ownership evidence. Next: COM_31.P +0x15AA (caller +0x0084); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +15AA

COM_31.P [0x15AA,0x15DE) is a 52-byte exact alias of the screened COM_10/11/12/13/14/20/21/22/30 dispatcher and SRUN_A.P [0x193E,0x1972) (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 bypasses RTS +0x15B4; BEQ.B +0x15DA loops to +0x15BC; RTS +0x15DC. The previous scan found 35 exact bodies and 43 aligned signatures. The COM_10 ownership result remains PARTIAL; this copy adds no provenance. It closed DEDUP_SKIPPED with zero parks. Next: COM_31.P +0x2D12 (caller +0x000E); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +2D12

COM_31.P [0x2D12,0x2D1A) is an eight-byte exact alias of the screened helper at COM_30.P +0x2D12 and SRUN_A.P [0x405A,0x4062) (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). Caller +0x000E is JSR(PC); the body is MOVE.L #$BD00,D0 and RTS +0x2D18. Inventory identity and the prior 35-copy scan were verified. The queue initially reported one park because the old parser treated PARTIAL in an earlier log's prose as the row outcome. The parser now reads the outcome column; corrected history is zero prior parks for this function. It closed DEDUP_SKIPPED. Next: COM_31.P +0x2E54 (caller +0x0112); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +2E54

COM_31.P [0x2E54,0x2E76) is a 34-byte exact alias of the screened COM setup helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Caller +0x0112 is BSR.W; the five-instruction routine writes $FFFD0E/$FFFD08 and $A12006, then returns at +0x2E74. COM_31 inventory identity and prior 31-body/43-signature evidence were verified. It closed DEDUP_SKIPPED with zero parks and no new ownership evidence. Next: COM_31.P +0x2F7C (callers +0x003C/+0x0050/+0x0170/+0x2DA2); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +2F7C

COM_31.P [0x2F7C,0x2F88) is a 12-byte exact alias of COM_30.P +0x2F7C, COM_22.P +0x2F7C, and COM_23/24.P +0x36C2 (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). JSR(PC) callers are +0x003C/+0x0050; BSR.W callers are +0x0170/+0x2DA2. The BTST/BEQ loop returns at +0x2F86. Inventory identity and prior 43-copy scan were verified. It closed DEDUP_SKIPPED with zero parks. Next: COM_31.P +0x325C (caller +0x3BC6); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +325C

COM_31.P [0x325C,0x3296) is a 58-byte exact alias of COM_20.P and COM_30.P +0x325C (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Caller +0x3BC6 is BSR.W; 18 instructions end at RTS +0x3294. Inventory identity and prior cross-module evidence were verified. It closed DEDUP_SKIPPED with zero parks and no new authorship evidence. Next: COM_31.P +0x3784 (caller +0x008C); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +3784

COM_31.P [0x3784,0x3826) is a 162-byte exact alias of COM_20/21/22.P +0x3784 (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). Caller +0x008C is JSR(PC); internal BSR.W calls at +0x3804/+0x3818 target +0x3874/+0x3826; RTS exits are +0x3796/+0x3824. The prior 34-copy scan applies. It closed DEDUP_SKIPPED with zero parks. Next: COM_31.P +0x3826 (caller +0x3818); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +3826

COM_31.P [0x3826,0x386C) is a 70-byte exact alias of COM_20/30.P +0x3826 and SRUN_A.P [0x4B6E,0x4BB4) (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc). Caller +0x3818 is BSR.W; the body has 18 instructions, BNE.W +0x3842 to +0x384A, internal BSR.W +0x3846 to +0x386C, and RTS +0x386A. COM_31 inventory identity and the prior 35-copy scan were verified. It closed DEDUP_SKIPPED with zero parks and no new authorship evidence. Next: COM_31.P +0x386C (caller +0x3846); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +386C

COM_31.P [0x386C,0x3874) is an 8-byte exact alias of COM_10/20/21/22/30.P +0x386C and SRUN_A.P [0x4BB4,0x4BBC) (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). Caller +0x3846 is BSR.W; the body is MOVE.B D2,(A1,D3.W), MOVE.B D3,D2, RTS +0x3872. COM_31 inventory identity and the prior 43-copy/45-template scan were verified. It closed DEDUP_SKIPPED with zero parks and no new authorship evidence. Next: COM_31.P +0x3874 (caller +0x3804); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +3874

COM_31.P [0x3874,0x39DA) is a 358-byte exact alias of COM_10/20/30.P +0x3874, SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). Caller +0x3804 is BSR.W; 107 instructions, no internal calls, and RTS exits +0x38B6/+0x3904/+0x39D8. The prior 34-copy scan applies. It closed DEDUP_SKIPPED with zero parks; COM_10's PARTIAL ownership uncertainty remains. Next: COM_31.P +0x3B40 (callers +0x00B6/+0x0102/+0x017C); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +3B40

COM_31.P [0x3B40,0x3B7E) is a 62-byte exact alias of COM_10/20/30.P +0x3B40 and SRUN_A.P [0x30A6,0x30E4) (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Callers +0x00B6/+0x0102/+0x017C are BSR.W; BNE.B +0x3B4C targets +0x3B52; RTS is +0x3B7C. The prior 34-copy/35-signature scan applies. It closed DEDUP_SKIPPED with zero parks and no new ownership evidence. Next: COM_31.P +0x3B7E (caller +0x0088); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +3B7E

COM_31.P [0x3B7E,0x3BE8) is a 106-byte exact alias of COM_10/20/30.P +0x3B7E (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a). Caller +0x0088 is JSR(PC); BNE +0x3B84 reaches +0x3BC6; DBRA +0x3BC2 loops to +0x3B9E; indirect JSR +0x3BB6; BSR.W +0x3BC6 targets +0x325C; RTS +0x3BE6. SRUN_A.P +0x30E4 is similar by signature but not byte-identical. The prior 30-body/34-signature scan applies. It closed DEDUP_SKIPPED with zero parks; COM_10 ownership remains PARTIAL and unresolved. Next: COM_31.P +0x9004 (callers +0x0092/+0x00C6/+0x2D74); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +9004

COM_31.P [0x9004,0x9036) is a 50-byte exact alias of COM_20/30.P +0x9004 and SRUN_A.P [0x4D90,0x4DC2) (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). Eight instructions end at RTS +0x9034. Callers +0x0092/+0x00C6 are absolute JSR $FF9004 mapped under overlay base $FF0000; +0x2D74 is BSR.W. The prior 35-body/43-signature scan applies. It closed DEDUP_SKIPPED with zero parks and no new attribution evidence. Next: COM_31.P +0x9054 (caller +0x0116); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +9054

COM_31.P [0x9054,0x906A) is a 22-byte exact alias of COM_20/30.P +0x9054 and SRUN_A.P [0x4DE0,0x4DF6) (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682). Caller +0x0116 is absolute JSR $FF9054, mapped to +0x9054 under overlay base $FF0000. The body calls +0x906A via JSR(PC), calls $FFE010, loads $A00008 into A2, then jumps to $FFE000. It closed DEDUP_SKIPPED with zero parks; the prior scan applies. Next: COM_31.P +0x906A (caller +0x9054); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +906A

COM_31.P [0x906A,0x90A8) is a 62-byte exact alias of COM_20/30.P +0x906A (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011). Caller +0x9054 is JSR(PC); internal JSR +0x9072 reaches +0x90A8; BTST +0x9076 and BNE +0x907E poll back to +0x9076; RTS +0x90A6. SRUN_A/M/X are signature-only matches. The prior scan found 30 exact bodies/43 signatures. It closed DEDUP_SKIPPED with zero parks; COM_10 ownership remains PARTIAL and unresolved. Next: COM_31.P +0x90A8 (caller +0x9072); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_31 +90A8

COM_31.P [0x90A8,0x90D6) is a 46-byte exact alias of COM_10/20/30.P +0x90A8 and SRUN_A.P [0x4E34,0x4E62) (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170). Caller +0x9072 is JSR(PC); 17 instructions end at RTS +0x90D4. The prior cross-image scan applies. It closed DEDUP_SKIPPED with zero parks and no new authorship evidence. Next: COM_32.P +0x0102 (caller +0x0030); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_32 +0102

COM_32.P [0x0102,0x0122) is a 32-byte exact alias of COM_10/31.P +0x0102 (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Caller +0x0030 is BSR.W; seven instructions include calls to +0x3B40/+0x2E54 and end at RTS +0x0120. The prior survey found 30 exact COM bodies and 40 aligned templates; it applies, with no SRUN occurrence. It closed DEDUP_SKIPPED with zero parks and no new ownership evidence. Next: COM_32.P +0x0122 (caller +0x0040); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +2E54

COM_33.P [0x2E54,0x2E76) is a 34-byte exact alias of the screened COM setup helper at +0x2E54 in COM_10/11/12/13/14/20/21/22/30/31/32.P (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). Caller +0x0112 is BSR.W; five instructions write FF030A/FF0242 to FFFD0E/FFFD08, write A12006, and end at RTS +0x2E74. COM_33 full length/hash match inventory. The prior 31-body/43-signature scan applies. It closed DEDUP_SKIPPED with zero parks and no new ownership evidence. Next: COM_33.P +0x2F7C (callers +0x003C/+0x0050/+0x0170/+0x2DA2); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +2F7C

COM_33.P [0x2F7C,0x2F88) is a 12-byte exact alias of the screened polling helper in COM_31/32.P +0x2F7C and SRUN_A.P [0x42C4,0x42D0) (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). Callers +0x003C/+0x0050 are JSR(PC); +0x0170/+0x2DA2 are BSR.W. BTST.B #0,0xA12003; BEQ.B +0x2F84 loops to +0x2F7C; RTS +0x2F86. COM_33 inventory identity matches, and the prior 43-copy scan applies. It closed DEDUP_SKIPPED with zero parks and no new ownership evidence. Next: COM_33.P +0x325C (caller +0x3BC6); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +325C

COM_33.P [0x325C,0x3296) is a 58-byte exact alias of COM_31/32.P +0x325C and SRUN_A.P [0x45A4,0x45DE) (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Caller +0x3BC6 is BSR.W. Eighteen instructions mix seed state at FFC418/FFC3F4 and return at RTS +0x3294. COM_33 inventory identity matches, and the prior 35-copy scan applies. It closed DEDUP_SKIPPED with zero parks; supplier ownership remains unresolved. Next: COM_33.P +0x3784 (caller +0x008C); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +3784

COM_33.P [0x3784,0x3826) is a 162-byte exact alias of the screened COM body at +0x3784 in COM_10/20/21/22/30/31/32.P (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136). Earlier inventory scanning located exact SRUN_A.P +0x4ACC, SRUN_M.PRG +0x60DA, and SRUN_X.P +0x323E copies; source/supplier attribution remains unresolved. Caller +0x008C is JSR(PC); 37 instructions include BSR.W +0x3804 to +0x3874 and +0x3818 to +0x3826; RTS exits +0x3796/+0x3824. COM_33 inventory identity matches, and the prior 34-location scan applies. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_33.P +0x3826 (caller +0x3818); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +3826

COM_33.P [0x3826,0x386C) is a 70-byte exact alias of the screened COM helper in COM_30/31/32.P +0x3826 and SRUN_A.P [0x4B6E,0x4BB4) (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc). Caller +0x3818 is BSR.W; 18 instructions include BNE.W +0x3842 to +0x384A and BSR.W +0x3846 to +0x386C; RTS +0x386A. COM_33 inventory identity matches, and the prior 35-copy scan applies. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_33.P +0x386C (caller +0x3846); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +386C

COM_33.P [0x386C,0x3874) is an eight-byte exact alias of the screened byte-copy helper in COM_10/20/30/31/32.P +0x386C and SRUN_A.P [0x4BB4,0x4BBC) (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). Caller +0x3846 is BSR.W; instructions move D2 to indexed A1, copy D3 into D2, and RTS at +0x3872. COM_33 inventory identity matches, and the prior 43-copy/45-template scan applies. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_33.P +0x3874 (caller +0x3804); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +3874

COM_33.P [0x3874,0x39DA) is a 358-byte exact alias of the screened COM routine at +0x3874 and SRUN_A.P +0x4BBC, SRUN_M.PRG +0x61CA, and SRUN_X.P +0x332E (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). Caller +0x3804 is BSR.W; Capstone decodes 107 instructions, no internal calls, and RTS exits +0x38B6/+0x3904/+0x39D8. COM_33 inventory identity matches; prior cross-image scan applies. It closed DEDUP_SKIPPED with zero parks and no new provenance. Next: COM_33.P +0x3B40 (callers +0x00B6/+0x0102/+0x017C); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +3B40

COM_33.P [0x3B40,0x3B7E) is a 62-byte exact alias of the screened COM initializer at +0x3B40 and SRUN_A.P [0x30A6,0x30E4) (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Callers +0x00B6/+0x0102/+0x017C are BSR.W; 15 instructions include BNE.B +0x3B4C to +0x3B52 and RTS +0x3B7C. COM_33 inventory identity matches; prior COM cross-image screens apply. It closed DEDUP_SKIPPED with zero parks and no new provenance. Next: COM_33.P +0x3B7E (caller +0x0088); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +3B7E

COM_33.P [0x3B7E,0x3BE8) is a 106-byte exact alias of the screened COM routine at +0x3B7E (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a). SRUN_A.P +0x30E4 is similar but byte-different. Caller +0x0088 is JSR(PC); 27 instructions include BNE +0x3B84 to +0x3BC6, DBRA +0x3BC2 to +0x3B9E, indirect JSR +0x3BB6, and BSR.W +0x3BC6 to +0x325C; RTS +0x3BE6. COM_33 inventory identity matches; prior COM scan applies. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_33.P +0x9004 (callers +0x0092/+0x00C6/+0x2D74); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +9004

COM_33.P [0x9004,0x9036) is a 50-byte exact alias of the screened COM setup helper at +0x9004 and SRUN_A.P [0x4D90,0x4DC2) (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88). Eight instructions end at RTS +0x9034. Callers +0x0092/+0x00C6 use absolute JSR 0xFF9004 mapped to file +0x9004 under overlay base 0xFF0000; +0x2D74 is BSR.W. COM_33 inventory identity matches and prior COM cross-image screens apply. It closed DEDUP_SKIPPED with zero parks and no new provenance. Next: COM_33.P +0x9054 (caller +0x0116); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +9054

COM_33.P [0x9054,0x906A) is a 22-byte exact alias of the screened COM load trampoline at +0x9054 and SRUN_A.P [0x4DE0,0x4DF6) (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682). Caller +0x0116 is absolute JSR 0xFF9054, mapped to file +0x9054 under overlay base 0xFF0000. Four instructions call +0x906A and 0xFFE010, load 0xA00008 into A2, then jump to 0xFFE000. COM_33 inventory identity matches; prior COM cross-image screens apply. It closed DEDUP_SKIPPED with zero parks and no new provenance. Next: COM_33.P +0x906A (caller +0x9054); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +906A

COM_33.P [0x906A,0x90A8) is a 62-byte exact alias of the screened COM Z80 loader helper at +0x906A (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011). Caller +0x9054 is JSR(PC); internal JSR +0x9072 reaches +0x90A8. The routine requests Z80 bus access, polls A11100, copies eight bytes from FF90D6 to A00000 and 0x1FF8 bytes from 0x220000, then returns at RTS +0x90A6. COM_33 inventory identity matches; SRUN_A/M/X are signature-only. Prior COM scan applies. It closed DEDUP_SKIPPED with zero parks and no new authorship evidence. Next: COM_33.P +0x90A8 (caller +0x9072); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_33 +90A8

COM_33.P [0x90A8,0x90D6) is a 46-byte exact alias of the screened Z80 reset helper in COM_10/20/30/31/32.P +0x90A8 and SRUN_A.P [0x4E34,0x4E62) (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170). Caller +0x9072 is JSR(PC); 17 instructions write 0 then 0x0100 to A11200 with a 14-NOP delay, returning at RTS +0x90D4. COM_33 inventory identity matches; prior cross-image screens apply. It closed DEDUP_SKIPPED with zero parks and no new provenance. Next: COM_34.P +0x0102 (caller +0x0030); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_34 +0102

COM_34.P [0x0102,0x0122) is a 32-byte exact alias of the screened COM startup handler at +0x0102 (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90). Caller +0x0030 is BSR.W; seven instructions include calls to +0x3B40/+0x2E54 and RTS +0x0120. COM_34 inventory identity matches. The prior survey found 30 exact COM bodies and 40 aligned templates, with no SRUN occurrence. It closed DEDUP_SKIPPED with zero parks and no new provenance. Next: COM_34.P +0x0122 (caller +0x0040); check dated logs before claiming.
## 2026-11-29 queue follow-up - COM_34 +0122

COM_34.P [0x0122,0x01EE) is a 204-byte exact copy of the operand variant previously examined in COM_22.P (SHA-256 41f10cbfdd3fb55d9f031793e598dee00d9e7e9f6df83756c33f005d83552897). The prior COM_22 attempt already scanned all 46 executable candidates and identified this COM_34 occurrence; it differs from the common COM handler by one address operand byte at +0x0141. Caller +0x0040 is BSR.W; the 31-instruction body returns at +0x01EC. Ownership remains unresolved, so the equivalent attempt closed DEDUP_SKIPPED without helper dispatch or a park. Next: COM_34.P +0x0224 (callers +0x004C/+0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +0224

COM_34.P [0x0224,0x0242) is a 30-byte exact alias of the screened poll helper at +0x0224 in COM_30/31/32/33.P and SRUN_A.P +0x053A (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12). Eight callers were verified: +0x004C JSR(PC), +0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2 BSR.W. The BEQ loop returns to +0x0230; RTS is +0x0240. COM_34 inventory identity matches, and the prior 34-location scan applies. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x157C (caller +0x0178); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +157C

COM_34.P [0x157C,0x15AA) is a 46-byte exact alias of the screened COM helper at +0x157C in COM_30/31/33.P and SRUN_A.P [0x1910,0x193E) (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31). Caller +0x0178 is BSR.W; nine instructions include DBRA +0x158E back to +0x158C and RTS +0x15A8. COM_34 inventory identity matches. The prior 33-body scan applies; it closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x15AA (84 callers); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +15AA

COM_34.P [0x15AA,0x15DE) is a 52-byte exact alias of the screened shared dispatcher at +0x15AA in COM_10/11/12/13/14.P and SRUN_A.P [0x193E,0x1972) (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c). Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 reaches +0x15B6 past RTS +0x15B4, with terminal RTS +0x15DC. COM_34 inventory identity matches. The prior COM_10 scan covered all 46 inputs and reported 35 exact bodies/43 aligned signatures; this copy adds no attribution, so it closed DEDUP_SKIPPED with zero parks. Next: COM_34.P +0x2D12 (caller +0x000E); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +2D12

COM_34.P [0x2D12,0x2D1A) is an 8-byte exact alias of the screened constant-return helper at +0x2D12 in COM_10/11/12/13/14/20/21/22.P and SRUN_A.P [0x405A,0x4062) (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e). Caller +0x000E is JSR(PC); the body loads 0xBD00 into D0 and returns at +0x2D18. COM_34 inventory identity matches. Prior 46-input scan found 35 copies; no new attribution, so it closed DEDUP_SKIPPED with zero parks. Next: COM_34.P +0x2E54 (caller +0x0112); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +2E54

COM_34.P [0x2E54,0x2E76) is a 34-byte exact alias of the screened COM setup helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909). It is byte-identical to COM_33.P at the same range; the broader scan found 31 exact COM bodies and 43 aligned five-instruction signatures across the 46 verified inputs. Its aligned signature also appears in SRUN_A/M/X with different immediate values. Caller +0x0112 is BSR.W; the body writes FFFD0E/FFFD08 and A12006, then RTS +0x2E74. COM_34 inventory identity matches. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x2F7C (callers +0x003C/+0x0050/+0x0170/+0x2DA2); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +2F7C

COM_34.P [0x2F7C,0x2F88) is a 12-byte exact alias of the screened VBlank polling helper at +0x2F7C in COM_10/11/12/13/14/20/21/22/30/31/32/33.P and SRUN_A.P [0x42C4,0x42D0) (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa). Four callers, the BTST/BEQ loop to +0x2F7C and RTS +0x2F86 were verified. COM_34 inventory identity matches; the prior scan found 43 copies. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x325C (caller +0x3BC6); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +325C

COM_34.P [0x325C,0x3296) is a 58-byte exact alias of the screened seed-mix helper at +0x325C in the COM overlays and SRUN_A.P [0x45A4,0x45DE) (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b). Caller +0x3BC6 is BSR.W; 18 instructions return at RTS +0x3294. COM_34 inventory identity matches. The prior cross-image scan found 35 exact bodies; this copy adds no attribution and closed DEDUP_SKIPPED with zero parks. Next: COM_34.P +0x3784 (caller +0x008C); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +3784

COM_34.P [0x3784,0x3826) is a 162-byte exact alias of the screened state-dispatch routine at +0x3784 in the COM overlays and SRUN_A/M/X (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417833f967d503032bb420d136). Caller +0x008C is JSR(PC); the 37-instruction body contains BSR.W calls at +0x3804/+0x3818 and DBRA +0x3814 back to +0x37EE, with RTS exits +0x3796/+0x3824. COM_34 inventory identity matches. The prior scan found 34 exact bodies and aligned signatures; it closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x3826 (caller +0x3818); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +3826

COM_34.P [0x3826,0x386C) is a 70-byte exact alias of the screened table-walk helper in the COM overlays and SRUN_A.P [0x4B6E,0x4BB4) (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc). Caller +0x3818 is BSR.W; 18 instructions include BNE.W +0x3842 to +0x384A, BSR.W +0x3846 to +0x386C, and RTS +0x386A. COM_34 inventory identity matches; prior scan found 35 copies. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x386C (caller +0x3846); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +386C

COM_34.P [0x386C,0x3874) is an 8-byte exact alias of the indexed-byte-copy helper at the same offset in screened COM overlays and SRUN_A.P [0x4BB4,0x4BBC) (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b). Caller +0x3846 is BSR.W; the body copies D2 through indexed A1, copies D3 into D2, and returns at +0x3872. COM_34 inventory identity matches; the prior scan found 43 exact copies/45 template hits. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x3874 (caller +0x3804); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +3874

COM_34.P [0x3874,0x39DA) is a 358-byte exact alias of the screened shared dispatcher in the COM overlays, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370). Caller +0x3804 is BSR.W; 107 instructions have RTS exits +0x38B6/+0x3904/+0x39D8 and no internal calls. COM_34 inventory identity matches; prior scan found 34 exact bodies/signatures. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x3B40 (callers +0x00B6/+0x0102/+0x017C); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +3B40

COM_34.P [0x3B40,0x3B7E) is a 62-byte exact alias of the screened state initializer at +0x3B40 in the COM overlays and SRUN_A.P [0x30A6,0x30E4) (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121). Callers +0x00B6/+0x0102/+0x017C are BSR.W; 15 instructions include BNE.B +0x3B4C to +0x3B52 and RTS +0x3B7C. COM_34 inventory identity matches; the prior full scan found 34 exact bodies and 35 aligned signatures. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x3B7E (caller +0x0088); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_34 +3B7E

COM_34.P [0x3B7E,0x3BE8) is a 106-byte exact alias of the screened COM dispatcher (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a). Caller +0x0088 is JSR(PC); 27 instructions include BNE +0x3B84 to +0x3BC6, DBRA +0x3BC2 back to +0x3B9E, indirect JSR +0x3BB6, BSR.W +0x3BC6 to +0x325C, and RTS +0x3BE6. SRUN_A.P +0x30E4 is similar but not byte-identical. COM_34 inventory identity matches; prior scans found 30 exact COM bodies/34 aligned signatures. It closed DEDUP_SKIPPED with zero parks and no new attribution. Next: COM_34.P +0x9004 (callers +0x0092/+0x00C6/+0x2D74); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_34 +9004

COM_34.P [0x9004,0x9036) is a 50-byte exact alias of the screened COM setup helper (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88), also present in COM_20/30/31/32.P and SRUN_A.P [0x4D90,0x4DC2). COM_34 inventory length and full hash match. Callers +0x0092/+0x00C6 are absolute JSR 0xFF9004 mapping to file +0x9004 under overlay base 0xFF0000; +0x2D74 is BSR.W. Eight instructions end at RTS +0x9034. The prior COM_33 screen covered 35 exact bodies across 46 executable candidates. This alias adds no ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_34.P +0x9054 (caller +0x0116); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_34 +9054

COM_34.P [0x9054,0x906A) is a 22-byte exact alias of the screened load trampoline (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682), also present in COM_20/30/31/32.P and SRUN_A.P [0x4DE0,0x4DF6). COM_34 inventory length and full hash match. Caller +0x0116 is absolute JSR 0xFF9054 mapping to file +0x9054 under overlay base 0xFF0000. Four instructions call the shared loader at +0x906A, call 0xFFE010, load 0xA00008 into A2 and jump to 0xFFE000. The prior COM_33 screen already covered this exact trampoline. This alias adds no ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_34.P +0x906A (caller +0x9054); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_34 +906A

COM_34.P [0x906A,0x90A8) is a 62-byte exact alias of the screened Z80 loader (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011), also present in COM_10/20/30/31/32.P. The COM_34 inventory length and full hash match. Caller +0x9054 is JSR(PC) to +0x906A. The body polls the Z80 bus, copies loader data and returns at +0x90A6. The prior COM_33 cross-image scan already covered these bytes. This alias adds no ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_34.P +0x90A8 (caller +0x9072); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_34 +90A8

COM_34.P [0x90A8,0x90D6) is a 46-byte exact alias of the screened Z80 reset helper (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170), also present in COM_10/20/30/31/32.P and SRUN_A.P [0x4E34,0x4E62). COM_34 inventory length and full hash match. Caller +0x9072 is JSR(PC) to +0x90A8. The helper writes 0 then 0x0100 to 0xA11200, applies its NOP delay and returns at +0x90D4. The previous COM_33 screen already covered these bytes. This alias adds no ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x0102 (caller +0x0030); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +0102

COM_35.P [0x0102,0x0122) is a 32-byte exact alias of the previously screened COM handler (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90), also present at +0x0102 in COM_10/11/12/13/14/20/21/22/30/31/32/33.P. COM_35 inventory length and full hash match. Caller +0x0030 is BSR.W. Seven instructions call +0x3B40 and +0x2E54, set state, call 0xFF9054, restore SR and return at +0x0120. The prior COM_30 survey found 30 exact bodies and 40 aligned templates. Earlier BIOS comparison only found a shared five-byte prefix and did not prove code provenance. This alias adds no ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x0122 (caller +0x0040); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +0122

COM_35.P [0x0122,0x01EE) is a 204-byte exact alias of the screened COM initializer at the same range in COM_31.P and COM_10.P (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903). COM_35 inventory length and full hash match. Caller +0x0040 is BSR.W. The 31-instruction body includes DBRA +0x01BC to +0x01BA and RTS +0x01EC. The prior COM_31 scan covered 26 exact bodies and 31 aligned signatures; COM_22's operand variant remains distinct. The current alias adds no ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x0224 (eight callers); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +0224

COM_35.P [0x0224,0x0242) is a 30-byte exact alias of the screened status-poll helper (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12), matching COM_30/31/33/34.P and the prior cross-overlay screen. COM_35 inventory length and full hash match. Eight callers: +0x004C JSR(PC); +0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2 BSR.W. The helper loops on BEQ +0x0236 to +0x0230 and returns at +0x0240. Prior scans covered 34 exact/template locations; COM_22's operand variant remains distinct. No new ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x157C (caller +0x0178); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +157C

COM_35.P [0x157C,0x15AA) is a 46-byte exact alias of the screened state-copy helper (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31), also present in COM_10/30/31/33/34.P and SRUN_A.P [0x1910,0x193E). COM_35 inventory length and full hash match. Caller +0x0178 is BSR.W; nine instructions include the DBRA loop +0x158E to +0x158C and RTS +0x15A8. The prior 33-copy scan already covered this exact routine. This adds no ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x15AA (caller +0x0084); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +15AA

COM_35.P [0x15AA,0x15DE) is a 52-byte exact alias of the screened event dispatcher (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c), matching COM_10/30/31/33/34.P and SRUN_A.P [0x193E,0x1972). COM_35 inventory length and full hash match. Caller +0x0084 is JSR(PC). The 14-instruction body branches around RTS +0x15B4, dispatches through a table at +0x15DE with JSR(A0), loops via BEQ.B +0x15DA to +0x15BC, and returns at +0x15DC. Prior scans found 35 exact bodies/43 aligned signatures. COM_10 provenance remains partial; no new attribution. DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x2D12 (caller +0x000E); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +2D12

COM_35.P [0x2D12,0x2D1A) is an 8-byte exact alias of the screened constant helper (bytes `20 3C 00 00 BD 00 4E 75`; SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e), matching prior COM aliases and SRUN_A.P [0x405A,0x4062). COM_35 inventory length and full hash match. Caller +0x000E is JSR(PC). The two instructions load #$BD00 into D0 and return at +0x2D18. The prior 46-input scan found 35 exact copies. This alias adds no ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x2E54 (caller +0x0112); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +2E54

COM_35.P [0x2E54,0x2E76) is a 34-byte exact alias of the screened COM setup helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909), matching COM_10/30/31/33/34.P. COM_35 inventory length and full hash match. Caller +0x0112 is BSR.W. Five instructions write $FF030A/$FF0242 to $FFFD0E/$FFFD08, then $FF030A to $A12006, and return at +0x2E74. SRUN_A/M/X have only signature variants with different immediates. The prior 46-input scan found 31 exact COM bodies/43 aligned signatures. No new ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x2F7C (callers +0x003C/+0x0050/+0x0170/+0x2DA2); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +2F7C

COM_35.P [0x2F7C,0x2F88) is a 12-byte exact alias of the screened VBlank poll helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa), matching COM_10/30/31/33/34.P and SRUN_A.P [0x42C4,0x42D0). COM_35 inventory length and full hash match. Four callers: +0x003C/+0x0050 JSR(PC), +0x0170/+0x2DA2 BSR.W. The helper polls bit 0 at $A12003 with BEQ.B +0x2F84 back to +0x2F7C and returns at +0x2F86. Prior scan found 43 exact copies. No new ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x325C (caller +0x3BC6); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +325C

COM_35.P [0x325C,0x3296) is a 58-byte exact alias of the screened seed-mix helper (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b), matching COM_10/30/31/33/34.P and SRUN_A.P [0x45A4,0x45DE). COM_35 inventory length and full hash match. Caller +0x3BC6 is BSR.W. Eighteen instructions save D1, mix/fallback-seed the $FFC418 value with shifts/adds and $FFC3F4, store the state, restore D1, and return at +0x3294. The prior scan found 35 exact bodies. No new ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x3784 (caller +0x008C); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +3784

COM_35.P [0x3784,0x3826) is a 162-byte exact alias of the screened state dispatcher (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136), matching COM_10/30/31/33/34.P. COM_35 inventory length and full hash match. Caller +0x008C is JSR(PC). The 37-instruction body has RTS exits +0x3796/+0x3824, internal BSRs to +0x3874/+0x3826, DBRA +0x3814 to +0x37EE and internal conditional branches. The prior scan found 34 exact bodies/signatures, including SRUN_A/M/X. No new ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x3826 (caller +0x3818); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +3826

COM_35.P [0x3826,0x386C) is a 70-byte exact alias of the screened table-walk helper (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc), matching COM_10/30/31/33/34.P and SRUN_A.P [0x4B6E,0x4BB4). COM_35 inventory length and full hash match. Caller +0x3818 is BSR.W. Eighteen instructions include BNE.W +0x3842 to +0x384A, nested BSR.W +0x3846 to +0x386C, two DBRA loops and RTS +0x386A. The prior scan found 35 exact copies. No new ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x386C (caller +0x3846); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +386C

COM_35.P [0x386C,0x3874) is an 8-byte exact alias of the screened indexed-copy helper (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b), matching COM_10/30/31/33/34.P and SRUN_A.P [0x4BB4,0x4BBC). COM_35 inventory length and full hash match. Caller +0x3846 is BSR.W. The body copies D2 to (A1,D3.W), copies D3 into D2, and returns at +0x3872. Prior scan found 43 exact copies/45 templates. No new ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x3874 (caller +0x3804); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +3874

COM_35.P [0x3874,0x39DA) is a 358-byte exact alias of the screened COM dispatcher (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370), matching COM_10/30/31/33/34.P, SRUN_A.P [0x4BBC,0x4D22), SRUN_M.PRG +0x61CA and SRUN_X.P +0x332E. COM_35 inventory length and full hash match. Caller +0x3804 is BSR.W. The body has 107 instructions, no internal BSR/JSR, and RTS exits +0x38B6/+0x3904/+0x39D8. Prior scan found 34 exact bodies/signatures. COM_10 provenance remains partial; no new ownership evidence. DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x3B40 (callers +0x00B6/+0x0102/+0x017C); check dated logs before claiming.


## 2026-11-29 queue follow-up - COM_35 +3B40

COM_35.P [0x3B40,0x3B7E) is a 62-byte exact alias of the screened memory initializer (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121), matching COM_10/30/31/33/34.P and SRUN_A.P [0x30A6,0x30E4). COM_35 inventory length and full hash match. Three callers +0x00B6/+0x0102/+0x017C are BSR.W. The 15-instruction body includes BNE.B +0x3B4C to +0x3B52, two DBRA loops, and RTS +0x3B7C. The prior scan found 34 exact bodies/35 aligned signatures. No new ownership evidence; DEDUP_SKIPPED, zero parks. Next: COM_35.P +0x3B7E (caller +0x0088); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_35 +3B7E

COM_35.P [0x3B7E,0x3BE8) is a 106-byte exact alias of the screened COM handler (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a), matching COM_10/30/31/33/34.P. COM_35 inventory length and full hash match. Caller +0x0088 is JSR(PC); the 27-instruction body has BNE/DBRA loops, an indirect JSR, BSR.W to +0x325C, and RTS +0x3BE6. SRUN_A.P +0x30E4 is similar but not byte-identical. Prior cross-image scan applies; no new ownership evidence and COM_10 provenance remains unresolved. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_35.P +0x9004 (callers +0x0092/+0x00C6/+0x2D74); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_35 +9004

COM_35.P [0x9004,0x9036) is a 50-byte exact alias of the screened COM setup helper (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88), matching COM_30/31/33/34.P. COM_35 inventory length and full hash match. Callers +0x0092/+0x00C6 are absolute JSR $FF9004, mapping to file +0x9004 under overlay base $FF0000; +0x2D74 is BSR.W. Eight instructions end at RTS +0x9034. Prior COM_33/34 logs and COM_35 scan already cover this helper; it adds no ownership evidence. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_35.P +0x9054 (caller +0x0116); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_35 +9054

COM_35.P [0x9054,0x906A) is a 22-byte exact alias of the screened load trampoline (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682), matching COM_30/31/33/34.P and SRUN_A.P [0x4DE0,0x4DF6). COM_35 inventory length and full hash match. Caller +0x0116 is absolute JSR $FF9054, resolving to file +0x9054 under overlay base $FF0000. Four instructions call +0x906A with JSR(PC), call $FFE010, load $A00008 into A2 and jump to $FFE000. Prior COM_33/34 scan covers it; no new ownership evidence. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_35.P +0x906A (caller +0x9054); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_35 +906A

COM_35.P [0x906A,0x90A8) is a 62-byte exact alias of the screened Z80 loader (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011), matching COM_10/30/31/33/34.P. Caller +0x9054 is JSR(PC); the body calls +0x90A8, polls the Z80 bus with BTST/BNE, copies bytes in loops at +0x9090/+0x90A0 and ends with RTS +0x90A6. COM_35 inventory matches; prior scan found 30 exact bodies/43 signatures, with SRUN_A/M/X signature-only. No new authorship or ownership evidence. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_35.P +0x90A8 (caller +0x9072); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_35 +90A8

COM_35.P [0x90A8,0x90D6) is a 46-byte exact alias of the screened Z80 reset helper (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170), matching COM_30/31/32/33/34.P and SRUN_A.P [0x4E34,0x4E62). COM_35 inventory and caller +0x9072 JSR(PC) were verified. Seventeen instructions write 0 then $0100 to $A11200 with 14 NOPs between and return at +0x90D4. Prior cross-image screen applies; no new ownership evidence. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x0102 (caller +0x0030); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +0102

COM_40.P [0x0102,0x0122) is a 32-byte exact alias of the screened startup handler (SHA-256 2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90), matching COM_10/11/12/13/14/20/21/22/30/31/32/33/34.P. COM_40 inventory identity and caller +0x0030 BSR.W match. Seven instructions call +0x3B40/+0x2E54 and $FF9054, restore SR and return at +0x0120. Prior survey found 30 exact COM bodies/40 aligned templates; no SRUN occurrence. No new provenance. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x0122 (caller +0x0040); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +0122

COM_40.P [0x0122,0x01EE) is the common 204-byte setup-body variant (SHA-256 b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903), exactly matching COM_10/30. COM_22/34 contain the separate operand variant, differing at +0x0141. COM_40 inventory, caller +0x0040 BSR.W, 31 instructions and RTS +0x01EC were verified. Prior source-attribution review applies; no ownership change. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x0224 (callers +0x004C/+0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +0224

COM_40.P [0x0224,0x0242) is a 30-byte exact alias of the screened polling helper (SHA-256 7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12), matching COM_30/31/33/34 and SRUN_A. Its eight callers include JSR(PC) +0x004C and seven BSR.W sites. The body compares $FFC3F4, loops via BEQ and returns at +0x0240; COM_40 inventory matches. Prior 34-location scan applies; no ownership change. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x157C (caller +0x0178); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +157C

COM_40.P [0x157C,0x15AA) is a 46-byte exact alias of the screened state-copy helper (SHA-256 ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31), matching COM_30/31/33/34.P and SRUN_A.P [0x1910,0x193E). Caller +0x0178 is BSR.W. The nine-instruction routine copies ten longwords from $210000 to $FFCE82, stores a pointer, clears state, loops with DBRA and returns at +0x15A8. COM_40 inventory matches; prior scan covers 33 copies. No ownership change. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x15AA (caller +0x0084); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +15AA

COM_40.P [0x15AA,0x15DE) is a 52-byte exact alias of the screened state dispatcher (SHA-256 958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c), matching COM_30/31/33/34 and SRUN_A.P [0x193E,0x1972). Caller +0x0084 is JSR(PC); BEQ.W bypasses RTS +0x15B4, BEQ.B loops to +0x15BC, the dispatch table begins +0x15DE, and terminal RTS is +0x15DC. COM_40 inventory matches; prior scan found 35 exact bodies/43 signatures. No ownership change. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x2D12 (caller +0x000E); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +2D12

COM_40.P [0x2D12,0x2D1A) is an eight-byte exact alias of the screened constant helper (SHA-256 8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e), matching COM_10/11/12/13/14/20/21/22/30/31/34.P and SRUN_A.P [0x405A,0x4062). Caller +0x000E is JSR(PC); MOVE.L #$BD00,D0 and RTS +0x2D18 were verified. COM_40 inventory matches; prior scan found 35 copies. No ownership change. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x2E54 (caller +0x0112); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +2E54

COM_40.P [0x2E54,0x2E76) is a 34-byte exact alias of the screened COM setup helper (SHA-256 45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909), matching COM_10/30/33/34. Caller +0x0112 is BSR.W; five instructions write $FF030A/$FF0242 to $FFFD0E/$FFFD08 and $FF030A to $A12006, then return at +0x2E74. SRUN_A/M/X have immediate variants only. COM_40 inventory matches; prior 31-body/43-signature scan applies. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x2F7C (callers +0x003C/+0x0050/+0x0170/+0x2DA2); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +2F7C

COM_40.P [0x2F7C,0x2F88) is a 12-byte exact alias of the screened VBlank poll helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa), matching COM_33/34 and SRUN_A.P [0x42C4,0x42D0). Four callers were verified: +0x003C/+0x0050 JSR(PC), +0x0170/+0x2DA2 BSR.W. The BTST/B(EQ) loop polls $A12003 and RTS is +0x2F86. COM_40 inventory matches; prior 43-copy scan applies. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x325C (caller +0x3BC6); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +325C

COM_40.P [0x325C,0x3296) is a 58-byte exact alias of the screened seed-mix helper (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b), matching COM_33/34/35 and SRUN_A.P [0x45A4,0x45DE). Caller +0x3BC6 is BSR.W. Eighteen instructions save D1, use a fallback seed, mix state with $FFC3F4, store the result and return at +0x3294. COM_40 inventory matches; prior scan found 35 exact bodies. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x3784 (caller +0x008C); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +3784

COM_40.P [0x3784,0x3826) is a 162-byte exact alias of the screened state dispatcher (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136), matching COM_34/35.P. Caller +0x008C is JSR(PC); 37 instructions include internal BSR.W calls at +0x3804/+0x3818, DBRA +0x3814 to +0x37EE, and RTS exits +0x3796/+0x3824. COM_40 inventory matches; prior scan found 34 exact bodies/signatures. No ownership change. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: COM_40.P +0x3826 (caller +0x3818); check dated logs before claiming.

## 2026-11-29 queue follow-up - COM_40 +3826

COM_40.P [0x3826,0x386C) is a 70-byte exact alias of the screened table-walk helper (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc), matching COM_33/34 and SRUN_A.P [0x4B6E,0x4BB4). Caller +0x3818 is BSR.W. Eighteen instructions include BNE.W +0x3842 to +0x384A, BSR.W +0x3846 to +0x386C, three DBRA loops and RTS +0x386A. COM_40 inventory matches; prior scan applies. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after sync, select the next candidate with `python -m tools.queue next` and review its dated log.

## 2026-11-29 queue follow-up - COM_40 +386C

COM_40.P [0x386C,0x3874) is an eight-byte exact alias of the screened indexed-copy helper (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b), covered by the prior 43-copy/45-template scan. Caller +0x3846 is BSR.W. The body moves a byte using indexed addressing, updates D2 and returns at +0x3872. COM_40 inventory matches; no ownership change. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after sync, select the next candidate with `python -m tools.queue next` and review its dated log.

## 2026-11-29 queue follow-up - COM_40 +3874

COM_40.P [0x3874,0x39DA) is a 358-byte exact alias of the screened shared state dispatcher (SHA-256 `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370`), matching COM_34/35 and SRUN_A/M/X aliases. Caller +0x3804 is BSR.W; 107 instructions have no internal BSR/JSR and return at +0x38B6/+0x3904/+0x39D8. COM_40 inventory length/hash and prior 34-body scan were verified. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_40 +3B40

COM_40.P [0x3B40,0x3B7E) is a 62-byte exact alias of the screened memory initializer (SHA-256 `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121`), matching COM_10/20/30/31/33/34/35 and SRUN_A.P [0x30A6,0x30E4). Callers +0xB6/+0x102/+0x17C are BSR.W; 15 instructions include a BNE.B and two DBRA loops, ending with RTS +0x3B7C. COM_40 inventory matches and the prior 34-body/35-signature scan applies. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_40 +3B7E

COM_40.P [0x3B7E,0x3BE8) is a 106-byte exact alias of the screened COM handler (SHA-256 `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a`), matching COM_10/20/30/31/33/34/35. SRUN_A.P +0x30E4 is similar but not byte-identical. Caller +0x88 is JSR(PC); 27 instructions include BNE +0x3B84 -> +0x3BC6, DBRA +0x3BC2 -> +0x3B9E, indirect JSR +0x3BB6, internal BSR.W +0x3BC6 -> +0x325C, and RTS +0x3BE6. COM_40 inventory matches; prior 30-body/34-signature scan applies. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_40 +9004

COM_40.P [0x9004,0x9036) is a 50-byte exact alias of the screened overlay state helper (SHA-256 `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88`), matching COM_30/31/33/34/35 and SRUN_A.P [0x4D90,0x4DC2). Absolute JSR callers +0x92/+0xC6 target $FF9004, mapping to file +0x9004 under overlay base $FF0000; caller +0x2D74 is BSR.W. Eight instructions end with RTS +0x9034. COM_40 inventory matches; prior scan found 35 exact bodies across 46 candidates. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_40 +9054

COM_40.P [0x9054,0x906A) is a 22-byte exact alias of the screened load trampoline (SHA-256 `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682`), matching COM_30/31/33/34/35 and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x116 is absolute JSR $FF9054, mapping to file +0x9054 under overlay base $FF0000. Four instructions call +0x906A and $FFE010, load $A00008 into A2, and jump to $FFE000. COM_40 inventory matches; prior COM_33/34 scan covers it. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_40 +906A

COM_40.P [0x906A,0x90A8) is a 62-byte exact alias of the screened Z80 loader (SHA-256 `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011`), matching COM_10/20/30/31/32/33/34/35. Caller +0x9054 is JSR(PC); internal JSR +0x9072 reaches +0x90A8, the BTST/BNE pair polls at +0x9076/+0x907E, copy loops start at +0x9090/+0x90A0, and RTS is +0x90A6. COM_40 inventory matches; prior 30-body/43-signature scan applies. SRUN_A/M/X are signature-only. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_40 +90A8

COM_40.P [0x90A8,0x90D6) is a 46-byte exact alias of the screened Z80 reset helper (SHA-256 `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170`), matching COM_10/20/30/31/32/33/34/35 and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072 is JSR(PC); 17 instructions write 0 then $0100 to $A11200 with fourteen NOPs between, then RTS +0x90D4. COM_40 inventory matches; prior cross-image scan applies. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +0102

COM_41.P [0x0102,0x0122) is a 32-byte exact alias of the screened startup handler (SHA-256 `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`), matching COM_10/11/12/13/14/20/21/22/30/31/32/33/34/35/40. Caller +0x0030 is BSR.W; seven instructions call +0x3B40/+0x2E54/$FF9054, set and restore SR, write $FFC3D2, and return at +0x0120. COM_41 inventory matches. Prior survey found 30 exact COM bodies/40 aligned templates with no SRUN occurrence. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +0122

COM_41.P [0x0122,0x01EE) is a 204-byte exact alias of COM_10/30/40.P (SHA-256 `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903`). COM_22/34 carry a separate operand variant, hash `41f10cbfdd3fb55d9f031793e598dee00d9e7e9f6df83756c33f005d83552897`, differing at +0x141. Caller +0x0040 is BSR.W; 31 instructions end at RTS +0x01EC. COM_41 inventory matches; prior attribution review applies. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +0224

COM_41.P [0x0224,0x0242) is a 30-byte exact alias of the screened polling helper (SHA-256 `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12`), matching COM_30/31/33/34/40 and SRUN_A.P +0x053A. Callers: +0x004C JSR(PC) and BSR.W at +0x016C/+0x2D78/+0x2D7C/+0x2D80/+0x2D84/+0x2D9E/+0x2DC2. Six instructions poll $FFC3F4 with a BEQ loop and return at +0x0240. COM_41 inventory matches; prior scan found 34 body/template locations. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +157C

COM_41.P [0x157C,0x15AA) is a 46-byte exact alias of the screened state-copy helper (SHA-256 `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31`), matching COM_30/31/33/34/40 and SRUN_A.P [0x1910,0x193E). Caller +0x0178 is BSR.W; nine instructions copy ten longwords from $210000 to $FFCE82, store a pointer, clear state bytes, loop with DBRA, and return at +0x15A8. COM_41 inventory matches; prior 33-copy scan applies. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +15AA

COM_41.P [0x15AA,0x15DE) is a 52-byte exact alias of the screened state dispatcher (SHA-256 `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c`), matching COM_30/31/33/34/40 and SRUN_A.P [0x193E,0x1972). Caller +0x0084 is JSR(PC); BEQ.W +0x15B0 -> +0x15B6 bypasses RTS +0x15B4, BEQ.B +0x15DA -> +0x15BC, the indexed table begins +0x15DE, and terminal RTS is +0x15DC. COM_41 inventory matches; prior scan found 35 bodies/43 signatures. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +2D12

COM_41.P [0x2D12,0x2D1A) is an eight-byte exact alias of the screened constant helper (SHA-256 `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e`), matching COM_10/11/12/13/14/20/21/22/30/31/34/40 and SRUN_A.P [0x405A,0x4062). Caller +0x000E is JSR(PC); the helper loads $BD00 into D0 and returns at +0x2D18. COM_41 inventory matches; prior 35-copy scan applies. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +2E54

COM_41.P [0x2E54,0x2E76) is a 34-byte exact alias of the screened COM setup helper (SHA-256 `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909`), matching COM_10/30/33/34/40. Caller +0x0112 is BSR.W; five instructions write $FF030A/$FF0242 to $FFFD0E/$FFFD08, then $FF030A to $A12006, and return at +0x2E74. SRUN_A/M/X have immediate-value variants only. COM_41 inventory matches. No ownership or source evidence changed. DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Next: after syncing this checkpoint, select the next candidate with `python -m tools.queue next` and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +2F7C

COM_41.P [0x2F7C,0x2F88) is a 12-byte exact alias of the screened V-blank polling helper (SHA-256 c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa), matching COM_10/30/33/34/40 and SRUN_A.P [0x42C4,0x42D0). Callers +0x003C/+0x0050 are JSR(d16,PC), +0x0170/+0x2DA2 are BSR.W, all targeting +0x2F7C. The helper polls $A12003 bit 0 with a BEQ loop and returns at +0x2F86. COM_41 inventory length/hash matches; no ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-2f7c-luna6m-01 closed DEDUP_SKIPPED, zero parks; game-authored match count remains 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +325C

COM_41.P [0x325C,0x3296) is a 58-byte exact alias of the screened seed-mix helper (SHA-256 2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b), matching COM_40 and independently compared COM_33/34/35, plus SRUN_A.P [0x45A4,0x45DE). Caller +0x3BC6 is BSR.W to +0x325C. Eighteen instructions preserve D1, update $FFC418, mix the fallback seed $2A6D365A and $FFC3F4, then return at +0x3294. COM_41 inventory matches; prior screen found 35 exact bodies. No ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-325c-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +3784

COM_41.P [0x3784,0x3826) is a 162-byte exact alias of the screened state dispatcher (SHA-256 65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136), matching COM_34/35/40. Caller +0x008C is JSR(PC). The 37-instruction body has RTS exits at +0x3796/+0x3824, BSR.W calls +0x3804 -> +0x3874 and +0x3818 -> +0x3826, and DBRA +0x3814 -> +0x37EE. Prior COM34/35 scan found 34 exact bodies/signatures including SRUN_A/M/X. COM_41 inventory matches; no ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-3784-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +3826

COM_41.P [0x3826,0x386C) is a 70-byte exact alias of the screened table-walk helper (SHA-256 a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc), matching COM_33/34/40. Caller +0x3818 is BSR.W to +0x3826; nested call +0x3846 is BSR.W to +0x386C. The 18-instruction body has BNE.W +0x3842 -> +0x384A, DBRA loops at +0x384A/+0x384E/+0x3866 and RTS +0x386A. COM_41 inventory matches; prior scan covers. No ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-3826-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +386C

COM_41.P [0x386C,0x3874) is an eight-byte exact alias of the screened indexed-copy helper (SHA-256 c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b), matching COM_34/40. Caller +0x3846 is BSR.W to +0x386C; the body moves D2 to (A1,D3.W), moves D3 to D2, then returns at +0x3872. Prior COM33/34 scan covers 43 copies/45 templates. COM_41 inventory matches; no ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-386c-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +3874

COM_41.P [0x3874,0x39DA) is a 358-byte exact alias of the screened dispatcher (SHA-256 fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370), matching COM_34/35/40 and prior SRUN_A/M/X evidence. Caller +0x3804 is BSR.W. Capstone decodes 107 instructions, no internal BSR/JSR, and RTS exits at +0x38B6/+0x3904/+0x39D8. COM_41 inventory matches; no ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-3874-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +3B40

COM_41.P [0x3B40,0x3B7E) is a 62-byte exact alias of the screened state initializer (SHA-256 e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121), matching COM_10/20/30/31/33/34/35/40 and SRUN_A.P [0x30A6,0x30E4). Callers +0xB6/+0x102/+0x17C are BSR.W. The loop exits at +0x3B52, DBRA paths return to +0x3B5A/+0x3B6A, and RTS is at +0x3B7C. COM_41 inventory matches; prior scan applies. No ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-3b40-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +3B7E

COM_41.P [0x3B7E,0x3BE8) is a 106-byte exact alias of the screened COM handler (SHA-256 ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a), matching COM_10/20/30/31/33/34/35/40. Caller +0x88 is JSR(PC); the 27-instruction body has BNE/BPL paths, indirect JSR +0x3BB6, DBRA +0x3BC2 -> +0x3B9E, BSR.W +0x3BC6 -> +0x325C, and RTS +0x3BE6. SRUN_A.P [0x30E4,0x314E) is the same length but differs at relative bytes +0x4A/+0x4B (SHA-256 4531993a529c944e7d2351fa9d1734468d58c9e7694891221ac8a4ed0a37d970), so it is not an exact alias. No ownership or source evidence changed; COM_10 attribution remains unresolved. GPT-6 Luna medium attempt 20261129-com41-3b7e-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +9004

COM_41.P [0x9004,0x9036) is a 50-byte exact alias of the screened state helper (SHA-256 e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88), matching COM_30/31/33/34/35/40 and SRUN_A.P [0x4D90,0x4DC2). Absolute JSRs at +0x92/+0xC6 target $FF9004, which maps to file +0x9004 under base $FF0000; BSR.W +0x2D74 also targets it. The eight-instruction helper returns at +0x9034. COM_41 inventory matches; prior scan applies. No attribution or ownership evidence changed. GPT-6 Luna medium attempt 20261129-com41-9004-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +9054

COM_41.P [0x9054,0x906A) is a 22-byte exact alias of the screened loader trampoline (SHA-256 0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682), matching COM_30/31/33/34/35/40 and SRUN_A.P [0x4DE0,0x4DF6). Caller +0x116 is absolute JSR $FF9054, mapping to file +0x9054 under base $FF0000. Four instructions call PC-relative +0x906A, call $FFE010, load $A00008 into A2, and jump to $FFE000. COM_41 inventory matches; no ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-9054-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +906A

COM_41.P [0x906A,0x90A8) is a 62-byte exact alias of the screened Z80 loader (SHA-256 3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011), matching COM_10/20/30/31/32/33/34/35/40. Caller +0x9054 and internal JSR +0x9072 were verified. The 14-instruction body polls at +0x9076/+0x907E, contains DBRA loops at +0x9092/+0x90A2, and returns at +0x90A6. SRUN_A/M/X remain signature-only. COM_41 inventory matches; no ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-906a-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.

## 2026-11-29 queue follow-up - COM_41 +90A8

COM_41.P [0x90A8,0x90D6) is a 46-byte exact alias of the screened Z80 reset helper (SHA-256 98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170), matching COM_10/20/30/31/32/33/34/35/40 and SRUN_A.P [0x4E34,0x4E62). Caller +0x9072 is JSR(PC). Seventeen instructions write zero to $A11200, run fourteen NOPs, write $0100, then return at +0x90D4. COM_41 inventory matches; prior scan applies. No ownership or source evidence changed. GPT-6 Luna medium attempt 20261129-com41-90a8-luna6m-01 closed DEDUP_SKIPPED with zero parks; game-authored matches remain 17. Preserve without decompilation. Next: after syncing this checkpoint, select the next candidate with python -m tools.queue next and check its dated log.
