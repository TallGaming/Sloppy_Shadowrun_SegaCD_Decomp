# Shadowrun Sega CD exact-matching project

This repository tracks a native-Windows, source-first reconstruction of the Japanese Compile release of *Shadowrun* for Sega CD. The fixed reference is the user-supplied ISO/WAV/CUE set outside Git. Raw-disc provenance is unresolved; the supplied files themselves are canonical for matching.

## Current state

VERIFIED: reference filenames, sizes, hashes, MODE1/2048 geometry, WAV parameters, CUE layout, filesystem-declared sector count, 450 zero-sector tail, deterministic 1,211-file inventory, exact ignored extraction, pinned tools, the authored 734-byte pilot assembly match, and static rebuilt-disc identity are machine-checkable.

PLANNED: runtime boot/pilot execution proof and the runtime-dependent full milestone gate. The pilot's game behavior remains unverified. The validated Japanese BIOS has reached its reset-vector stop in the separately derived true-headless debugger tool, but this is not game boot proof. C feasibility is a later per-unit decision; readable assembly remains valid where exactness requires it.

## Local setup

Copy `config/local.paths.example.json` to ignored `config/local.paths.json` and set the local paths. Implemented commands are CWD-independent when the repository is on `PYTHONPATH`:

```powershell
$env:PYTHONPATH = 'D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO'
python -m tools.baseline verify
python -m tools.baseline status
python -m tools.baseline inventory
python -m tools.baseline extract
python -m tools.baseline build-pilot
python -m tools.baseline reintegrate
python -m tools.baseline gate --static
python -m tools.bootstrap_tools
python -m tools.qualify_tools
python -m tools.run_blastem
python -m tools.runtime_probe
python -m tools.build_headless_blastem
python -m tools.qualify_headless_blastem
```

The bootstrap downloads only hash-pinned, project-local dependencies. `build-pilot` builds from authored source without opening reference inputs, then a separate verifier compares its output with the canonical ISO slice. `reintegrate` creates the ignored rebuilt disc set; `gate --static` repeats the fresh build and proves whole-disc static identity. `runtime_probe` uses BlastEm's localhost GDB stub for a bounded, read-only initial BIOS-state capture against the rebuilt CUE. `build_headless_blastem` verifies the separately pinned Windows CUI/headless-debugger tool; `qualify_headless_blastem` captures raw, hash-bound native controller/debugger evidence against the canonical-named rebuilt CUE. Plain `gate` fails until current valid game/pilot runtime proof exists.

See `docs/HANDOFF.md`, `docs/STATUS.md`, and `docs/WORKFLOW.md` before making changes.
