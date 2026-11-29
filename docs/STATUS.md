# Status

For current matching rules and the audit trail, use [definitions](definitions.md) and the [central document index](../agent.md).

## VERIFIED

- The supplied four-file Japanese dump is the project's canonical byte reference. ISO length is 190,429,184 bytes; SHA-256 is `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Preserve the ISO9660-declared geometry and all 450 trailing zero sectors.
- Strict inventory reconciles 1,211 regular ISO files. The executable-bearing comparison corpus has 46 hash-verified files: 44 game candidates and two suspected-vendor modules. The generated queue has 943 candidate entries; it is not a count of all functions.
- Authored matching count is **22 total**: one historical 734-byte pilot plus 21 post-pilot units (5 `SRUN_A.P`, 5 `SRUN_M.PRG`, 9 `SRUN_S.PRG`, and 2 `SRUN_X.P`). The post-pilot units total 2,284 bytes; total authored coverage is 3,018 bytes.
- The pilot source and all 21 post-pilot units passed the static integrated gate. It preserved all non-target bytes, file layout, WAV/CUE and trailing zero sectors; rebuilt ISO SHA-256 matches canonical. Gate receipt SHA-256: `d973872619c7cc6c175a65d3cf5beaecffaa78a373424ba5725f8ab12bf7d06d`.
- All 21 post-pilot byte slices and complete aligned mnemonic/size signatures were checked as unique across the 46 executable-bearing files. Two suspected-vendor modules were comparison-only; this does not assign ownership to unclassified code.
- Earlier reconciliation closed 155 direct exact aliases. The CFG-bounded follow-up closed 52 additional aliases (11 direct PARTIAL and 41 direct BLOCKED anchors), plus the corrected 52-byte SRUN_A.P +0x193E dispatcher disposition. Duplicate closures used zero helper calls and zero parks. Current catalog: 943 candidates, 577 closed, 366 open, no active claims.
- The pinned native toolchain and Japanese BIOS are qualified. The static gate passed for 22 assembled units: 3,018 authored bytes, 190,426,166 non-target bytes preserved, canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; gate receipt SHA-256 `d973872619c7cc6c175a65d3cf5beaecffaa78a373424ba5725f8ab12bf7d06d`. The last clean full doctor passed 11 checks and 100 tests at the previous checkpoint; run it on this five-match batch.
- Historical natural GX evidence captured the pilot and observed Sub-CPU startup paths. It does not show that all 21 post-pilot units execute at runtime.

## OPEN

- No trustworthy total-function denominator is known. Do not report 22/943 as percent complete.
- Exact ownership and boundaries for suspected Sega/Compile/shared code remain unresolved. `MSCDM.BIN`, `MSCDS.BIN`, and multi-overlay template bodies stay byte-preserved and unauthored.
- `COM_42.P +0x00AC` and `+0x00C8` are PARTIAL, each at park 1. The second is a distinct 32-byte operand variant with a recurring seven-instruction mnemonic/size template. No source was written. The requested 10-active-minute helper cap could not be independently confirmed; the dated ledger records the timing limitation.
- Function-by-function runtime observations are incomplete. The next preview is Tier 1 SRUN_X.P +0x0298 [0x298,0x302), a complete 106-byte decoded CFG extent; check dated logs and ownership before claim.

## Latest canonical gates

- `python -m tools.doctor --full`: last clean full run passed 100 unit tests with 11 checks passed, 0 warned and 0 failed at the previous checkpoint; final five-match run is pending.
- `python -m tools.baseline gate --static`: passed for 22 units; pilot map 734 bytes/8 spans/620 code/114 data; ISO `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; 190,426,166 non-target bytes preserved; receipt SHA-256 `d973872619c7cc6c175a65d3cf5beaecffaa78a373424ba5725f8ab12bf7d06d`.
- The static gate does not check runtime execution. Runtime proof and vendor attribution remain separate open work.
