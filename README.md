# Shadowrun Sega CD exact-matching project

For current function matching, follow [definitions.md](docs/definitions.md) and use the [document and attempt-log index](agent.md).

This repository tracks a native-Windows, source-first reconstruction of the Japanese Compile release of *Shadowrun* for Sega CD. The fixed reference is the user-supplied ISO/WAV/CUE set outside Git. Raw-disc provenance is unresolved; the supplied files themselves are canonical for matching.

## Current state

VERIFIED: reference filenames, sizes, hashes, MODE1/2048 geometry, WAV parameters, CUE layout, filesystem-declared sector count, 450 zero-sector tail, deterministic 1,211-file inventory, exact ignored extraction, pinned tools, the authored 734-byte pilot assembly match, and static rebuilt-disc identity are machine-checkable.

The current static checkpoint verifies 206 authored ranges (one 734-byte pilot plus 205 enrolled assembly units), totaling 18,128 bytes. Historical natural-gate evidence observed pilot execution; later-function runtime coverage and qualification against the current static receipt remain open. Queue expansion is paused; see docs/HANDOFF.md for the exact next unclaimed candidate. Start each session with the [tracked agent instructions](AGENTS.md) and the [documentation index](agent.md).

## Local setup

Copy `config/local.paths.example.json` to ignored `config/local.paths.json` and set the local paths. Implemented commands are CWD-independent when the repository is on `PYTHONPATH`:

```powershell
$env:PYTHONPATH = 'D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO'
python -m pip install -r requirements.txt
python -m tools.doctor
python -m tools.baseline verify
python -m tools.baseline status
python -m tools.baseline inventory
python -m tools.baseline extract
python -m tools.baseline build-pilot
python -m tools.baseline reintegrate
python -m tools.baseline gate --static
python -m tools.baseline gate
python -m tools.bootstrap_tools
python -m tools.qualify_tools
python -m tools.run_blastem
python -m tools.runtime_probe
python -m tools.build_headless_blastem
python -m tools.qualify_headless_blastem
python -m tools.prove_pilot_runtime
python -m tools.diagnose_cd_handshake
python -m tools.compare_sub_observer
python -m tools.qualify_genesis_plus_gx
python -m tools.bootstrap_genesis_plus_gx
python -m unittest discover -s tests -q
```

Python dependencies are pinned in `requirements.txt`; `doctor` checks them along with the local paths, reference hashes, pinned tools, Git state, and HEAD bundle. The tests run with the standard library `unittest` runner; `pytest` is not installed or required. The bootstrap downloads only hash-pinned, project-local dependencies, including the official pinned Genesis Plus GX commit and w64devkit. It verifies existing installations and refuses to replace mismatches. Git for Windows with its OpenSSL backend, the configured Japanese BIOS, Git Perl and Capstone remain prerequisites. `build-pilot` builds from authored source without opening reference inputs, then a separate verifier compares its output with the canonical ISO slice. `reintegrate` creates the ignored rebuilt disc set; `gate --static` repeats the fresh build and proves whole-disc static identity. `runtime_probe` uses BlastEm's localhost GDB stub for a bounded, read-only initial BIOS-state capture. `build_headless_blastem` verifies the pinned CUI/headless tool; `qualify_headless_blastem` captures raw controller/debugger evidence. `prove_pilot_runtime` performs continuous fixed-budget natural boot after one Start pulse. `compare_sub_observer` documents why reset-time main MMIO is an active timing perturbation and cannot count as boot proof. Plain `gate` runs the static checks and a fresh, isolated Genesis Plus GX build and natural pilot execution; it validates the current inputs and capture rather than relying on a historical receipt. The full gate verifies the runtime evidence anew each time; embedded vendor boundaries remain under audit.

See `docs/HANDOFF.md`, `docs/STATUS.md`, and `docs/WORKFLOW.md` before making changes.
