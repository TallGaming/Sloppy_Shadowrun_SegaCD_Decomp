# Shadowrun Sega CD exact-matching project

This repository tracks a native-Windows, source-first reconstruction of the Japanese Compile release of *Shadowrun* for Sega CD. The fixed reference is the user-supplied ISO/WAV/CUE set outside Git. Raw-disc provenance is unresolved; the supplied files themselves are canonical for matching.

## Current state

VERIFIED: reference filenames, sizes, hashes, MODE1/2048 geometry, WAV parameters, CUE layout, filesystem-declared sector count, 450 zero-sector tail, deterministic 1,211-file inventory, exact ignored extraction, pinned tools, the authored 734-byte pilot assembly match, and static rebuilt-disc identity are machine-checkable.

PLANNED: runtime boot/pilot execution proof and the runtime-dependent full milestone gate. The pilot's game behavior remains unverified; a validated Japanese BIOS is configured locally but has not been used. C feasibility is a later per-unit decision; readable assembly remains valid where exactness requires it.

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
```

The bootstrap downloads only hash-pinned, project-local dependencies. `build-pilot` builds from authored source without opening reference inputs, then a separate verifier compares its output with the canonical ISO slice. `reintegrate` creates the ignored rebuilt disc set; `gate --static` repeats the fresh build and proves whole-disc static identity. The BlastEm command prepares an ignored Japanese-region configuration and reports the future debugger command without launching. Plain `gate` fails until current valid runtime proof exists.

See `docs/HANDOFF.md`, `docs/STATUS.md`, and `docs/WORKFLOW.md` before making changes.
