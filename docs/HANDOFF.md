# Handoff

## Current checkpoint

Reference inventory/extraction, pinned tools, readable pilot match, exact reinsertion, and static whole-disc gates are coordinator-accepted through Step 5. The corrected headless tool/control checkpoint is also coordinator-accepted. The official GUI-subsystem binary remains pinned and untouched. One clean seeded build verified exact hashes of all three patched sources and both generated CPU sources before compilation, then produced the pinned native Windows CUI core and guarded launcher. A programmatic ConPTY run against the canonical-named rebuilt CUE captured raw BIOS reset state, frame advances, Start state `0x00 -> 0x80 -> 0x00`, and clean exit without a renderer, desktop input, or dialog. Obsolete UI/window probes are archived only under ignored scratch and are not part of the recommended workflow. This is tool/control qualification, not game boot or pilot execution proof.

## Queue — exactly three tasks

1. After coordinator review, use the qualified true-headless BlastEm control path to boot naturally and capture rigorous loaded-`SRUN_A.P` identity plus pilot execution trace.
2. Bind valid runtime evidence into the full gate and complete the first milestone without weakening static checks.
3. After the milestone, assess C feasibility per game-authored unit while retaining assembly wherever byte matching requires it.

## Fixed paths

- Repository: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Canonical reference: `D:\Shasowrun Sega CD Decomp\Shadowrun (1996)(Compile)(NTSC)(JP)[!]`
- Bundle backups: `D:\Shasowrun Sega CD Decomp\_backups`
- Local path settings: ignored `config/local.paths.json`

## Known constraints

- Step 5 is committed as `29fe58c` with verified full bundle `shadowrun-static-29fe58c.bundle`.
- The validated Japanese BIOS reached its reset-vector stop and native `frames` plus normal controller binding were scripted in true headless mode. The raw transcript and receipt bind source/patch/core/launcher/config/BIOS/disc/ConPTY hashes. Game boot, loaded-overlay identity, and pilot execution are not established.
- Exact provenance of `MSCDS.BIN` is unresolved; preserve it as suspected vendor code.
