# Shadowrun Sega CD matching project

## Goal

Reconstruct the supplied Japanese *Shadowrun* Sega CD program code with exact component and whole-ISO matching. The supplied four-file dump is the fixed canonical reference. Preserve its filesystem layout and all 450 trailing zero sectors.

## Hard rules

- Work natively on Windows. Keep the reference dump and user-supplied Japanese BIOS outside Git.
- Prefer readable, well-commented C where feasible later. Use documented assembly when exact bytes require it. Exactness wins over syntax preferences; explain awkward matching forms.
- Identify every Sega, Compile, and third-party vendor library, including embedded ranges. Mark and preserve vendor bytes; do not reconstruct them. Targeted disassembly and tracing may establish provenance, boundaries, and interfaces. Keep suspected provenance distinct from confirmed fact.
- Do not modify files in the reference directory. Derived files, extracts, builds, scratch data, dependencies, local paths, and BIOS files stay ignored.
- The accepted pilot is `SRUN_A.P [0x2A,0x308)`, a 734-byte code-plus-data unit. `MSCDS.BIN` is not a pilot and remains suspected vendor code pending evidence.
- Each implementation step uses exactly one `gpt-5.6-sol` worker and one coordinator review. Do not create additional workers. Stop at the assigned checkpoint for review.
- User approval covers the accepted project workflow and in-scope queued implementation. Never interpret an arbitrary `ok` as unlimited approval or a scope change.

## Communication

Be brief and technically exact. Report completed evidence or a concrete blocker, not routine narration.

## Mandatory loop

1. Read `docs/HANDOFF.md`, `docs/PROGRESS.md`, `docs/STATUS.md`, then `docs/WORKFLOW.md` section 0.
2. Perform only the first queued task. Keep exactly three next tasks in `docs/HANDOFF.md`.
3. Run the proportionate verification gates. Never label PLANNED work VERIFIED.
4. Update `docs/STATUS.md`, append a three-line entry to `docs/PROGRESS.md`, and update `docs/MATCHING.md` or `docs/STUCK.md` when applicable.
5. Commit only coherent, verified changes. After a valid commit, create and verify a bundle in `D:\Shasowrun Sega CD Decomp\_backups`. Do not use a `verified-N` label until the pilot match and runtime gates pass.

## Documentation and scratch

Do not add root or `docs/` Markdown/text files without explicit approval. The fixed set is the files already present. Put temporary work under ignored `build/scratch/`; promote reusable scripts into `tools/`.

## Implemented commands

From the repository, or from any directory with the repository on `PYTHONPATH`:

```powershell
python -m tools.baseline verify
python -m tools.baseline status
python -m tools.baseline inventory
python -m tools.baseline extract
python -m tools.baseline build-pilot
python -m tools.bootstrap_tools
python -m tools.qualify_tools
python -m tools.run_blastem
```

The tool bootstrap is pinned and project-local. `build-pilot` assembles the maintained source and separately compares it with the canonical ISO slice. `tools.run_blastem` prepares and reports the future Japanese-region debugger launch without opening a window; `--launch` requires the ignored local configuration to name a validated Japanese BIOS. Reintegration and full gate commands remain unimplemented and must fail explicitly.
