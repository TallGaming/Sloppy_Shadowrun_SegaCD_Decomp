# Handoff

## Current checkpoint

The dated ledger and [agent.md](../agent.md) track the current function-matching exercise. On 2026-11-27 fourteen post-pilot functions passed the static integrated gate; the latest is `SRUN_S.PRG [0x13A6,0x13F0)`, a 74-byte tile expander. `SRUN_S.PRG [0x12D2,0x13A6)` is the 212-byte record expander; `SRUN_S.PRG [0x0314,0x0386)` the 114-byte table/vector initializer; `SRUN_S.PRG [0x0216,0x0238)` the 34-byte exception-vector installer; `SRUN_S.PRG [0x0166,0x018C)` the 38-byte SR-mode initialization wrapper; `SRUN_M.PRG [0x458,0x4F2)` is the 154-byte startup field initialization; `[0x220,0x2D8)` is the two-path startup initialization, `[0x310,0x348)` the RAM clear and `[0x436,0x458)` the counter initialization. `SRUN_S.PRG [0x18C,0x19E)` is withheld: its complete clear-loop sequence is shared with `SRUN_M.PRG`. The adjacent `SRUN_A.P [0x1E78,0x1ED6)` transition routine is withheld because its instruction template recurs in 32 overlays and `SRUN_M.PRG`. The following paragraph records the foundational milestone and earlier library audit.

Full static and natural runtime gates are committed as `551ddd6`, with verified full bundle `shadowrun-gx-551ddd6.bundle` (SHA-256 `18be66e806522f84374db191e358555f34d76584f066e180557b0fc0d56534ef`). The GX run booted the rebuilt disc using the Japanese BIOS, captured an exact `SRUN_A.P` overlay, and observed authored pilot execution. A bounded follow-up found the excluded helper at `[0x308,0x32c)` shared by 33 other executable candidates; its supplier and larger library boundary are unknown. The coordinator reviewed the comparison and requested a scan of all match offsets; the corrected scan finds no 32-byte matches for the 241 tested pilot-code windows. A bounded comparison against the configured Sega BIOS found one short numeric-sequence match in `MSCDM.BIN`; an independently reported After Burner note table now matches a longer set of 72 word values after endian conversion. The coordinator accepted this bounded result; it does not identify the supplier. A hash-identified user-local Robo Aleste track now shows long exact cross-title ranges in both suspected sound modules; the bounded result was reviewed and does not by itself identify their supplier. A bounded scan of an independently hash-identified Shining Force CD data track found no 24-byte matches to either module or the helper; the coordinator accepted this one-title negative with its limits; it does not establish exclusive provenance. A bounded Final Fight CD track-1 scan finds only one short descending numerical match; the coordinator accepted this bounded result; it does not identify code provenance. An After Burner III track-1 scan found no 24-byte sound-module or helper matches; the coordinator accepted this bounded result; it cannot identify supplier. A complete 168-byte shared MSCDM routine and corresponding call sites are now statically mapped in both games; the coordinator accepted the bounded result; it does not identify the supplier. BlastEm's unobserved RET scheduling remains unresolved.

## Queue — exactly three tasks

1. Continue with `SRUN_X.P` and the remaining sequence-unique candidates; claim before matching, correct linear extents at branch and tail-jump boundaries, and check exact bytes plus the full mnemonic/size sequence.
2. Continue the `SRUN_A.P` state-table/indirect audit and the remaining queue; park shared templates and preserve suspected vendor bytes.
3. Verify each accepted unit through component and reintegration checks, update the ledger and central index, then dispatch the next function.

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

Use the [shared matching workflow](WORKFLOW.md) and [document index](../agent.md). Check the immutable receipts, queue freshness and dated ledger. The natural rerun at `2f31642` verified the historical pilot with five additional units enrolled; the current working checkpoint adds `SRUN_M.PRG +0x0220`, `+0x0310`, `+0x0436` and `+0x0458`, plus `SRUN_S.PRG +0x0166`, `+0x0216`, `+0x0314`, `+0x12D2` and `+0x13A6`; `SRUN_S.PRG +0x18C` is parked on a shared clear-loop template. Continue with `SRUN_X.P` and the indirect-entry ownership audit from the latest dated attempt.
