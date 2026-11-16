# Handoff

## Current checkpoint

Reference inventory/extraction, pinned tools, readable pilot match, exact reinsertion, static gates, and corrected headless control are coordinator-accepted. Headless tooling is committed as `9a9debb` with verified full bundle `shadowrun-headless-9a9debb.bundle` (SHA-256 `4d88d134ed57dec64a9a9cf17e9b8b7ffdb5206240e93cabbc82346da2854b5c`). An uninterrupted fixed-budget run allowed BIOS initialization and one Start pulse, installed `$FF002A`, and then used `continue` with no periodic reads; it exhausted 7,200 emulated frames without a hit. A controlled observer comparison isolated the earlier false progress: a main gate-array read at reset cycle zero alone changed the final state from `$3F66/$2A01` to `$1C38/$2A02`; no reset I/O, Sub registers, and Sub gate I/O all retained `$3F66/$2A01`. Pinned source shows that main gate reads invoke refresh accounting and `scd_run`; unsigned cycle-zero subtraction wraps and produces the exact earlier `$03C87732` Sub-cycle fingerprint. The alternate Genesis Plus GX capture was independently reviewed. The fresh-build full gate passes with the exact loaded overlay and 131 pilot PC/opcode records; the coordinator directed final verification and commit. The BlastEm RET diagnosis remains unresolved.

## Queue — exactly three tasks

1. Audit pilot runtime semantics and unresolved embedded vendor boundaries using targeted evidence; preserve suspected vendor bytes.
2. Assess C feasibility per game-authored unit while retaining assembly wherever exact matching requires it.
3. Choose the next bounded game-authored unit after provenance and boundary review; verify component and full-disc matching.

## Fixed paths

- Repository: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Canonical reference: `D:\Shasowrun Sega CD Decomp\Shadowrun (1996)(Compile)(NTSC)(JP)[!]`
- Bundle backups: `D:\Shasowrun Sega CD Decomp\_backups`
- Local path settings: ignored `config/local.paths.json`

## Known constraints

- Step 5 is committed as `29fe58c` with verified full bundle `shadowrun-static-29fe58c.bundle`.
- BlastEm produced no valid `$FF002A` hit or overlay dump; `pilot-proof/20261111-082228/` remains its preferred natural-run evidence. Alternate Genesis Plus GX scratch evidence is in `build/scratch/gx-probe/`, receipt SHA-256 `91ff3bf659320f7df37e1029c650e0c3d5f71552d8de83018a73cd4820a94256`. `observer-comparison/20261111-082522/` proves the old diagnostic transition was caused by the reset-time main `$A12000/$A12002` read, not by Sub register or Sub gate reads. That emulated MMIO access must not be used to force runtime progress.
- Exact provenance of `MSCDS.BIN` is unresolved; preserve it as suspected vendor code.
