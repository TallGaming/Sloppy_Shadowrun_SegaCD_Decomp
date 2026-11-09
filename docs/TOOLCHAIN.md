# Toolchain

## VERIFIED active tools

- `vasmm68k_mot.exe` reports vasm 1.9a, M68k backend 2.5a, Motorola syntax 3.15d, and binary output 2.1. The active flat-binary invocation is `-Fbin -m68000 -no-opt`. Executable SHA-256: `5e6203179a14b4750158f7c8342e284e3e228cfeed6b1f7ca47599ec49437d65`.
- The official multi-target Windows x64 archive is pinned as SHA-256 `eb0d7ba26e01b103fbc6d78d2631936de0f7aed546656c3666450dc2413418b7`. Its official page label (19/03/2021) is stale relative to the selected executable, which reports 1.9a and has a 2022 ZIP timestamp; hashes and the reported banner are authoritative. Bundled vbcc and vlink are inactive.
- `scddisassemble` is pinned to classiccoding/scdtools commit `653b45e22216e41a1c954fb9a85b59c505d7519d`, script SHA-256 `c2be970a7d1eb899d7f8c796e7e3eee731f3ad2aa2cc7a3ef72befc6c1d08e0f`, using pinned Git Perl 5.42.3. Only explicit code points with `-68000 -vasm -strict` are qualified; default all-data-as-code and `scdasmall` optimization defaults are excluded.
- Capstone 5.0.7 remains an independent bounded decoder and instruction-boundary verifier.
- BlastEm 1.0.0 Windows x64 is pinned: archive SHA-256 `fa9d988e2c7d0eb7fa2ccda8337918c46b9dcd3106222fbcdb0020505f121908`, executable SHA-256 `348e10d943f8e4a4eb8daf718fa2f475fa09b4b9f7583cdf048ff6e805859e54`. The README/CHANGELOG identify 1.0.0; PE metadata says FileVersion 1.0 and the older ProductVersion 0.6.3-pre. SDL2 and the default configuration are separately hash-pinned.

`config/tools.lock.json` is the machine-readable authority. `python -m tools.bootstrap_tools` downloads only those pinned artifacts into ignored `dependencies/`, refuses mismatches, and never silently upgrades. Sources: [vasm package page](http://www.compilers.de/vasm.html), [official archive](http://www.ibaug.de/vbcc/vbcc_win_x64.zip), [BlastEm downloads](https://www.retrodev.com/blastem/downloads.html), and [scdtools snapshot](https://github.com/classiccoding/scdtools/tree/653b45e22216e41a1c954fb9a85b59c505d7519d).

## Licenses and runtime status

The vasm package license permits unmodified redistribution and non-commercial use; other commercial use requires written consent. scdtools is GPL-2.0-or-later. BlastEm is GPL-3.0-or-later, with bundled SDL/GLEW retaining their included licenses.

`python -m tools.run_blastem` creates an ignored configuration that forces Japanese region and routes saves/configuration under `build/runtime/`. The pinned BlastEm source exposes both `maincpu [COMMAND]` and `subcpu [COMMAND]`; the pilot is main-68000 code. A validated Japanese BIOS is now configured locally, but no emulator boot is claimed.

No original Compile/Sega toolchain provenance has been established. No C compiler is selected; C remains a later option where feasible.
