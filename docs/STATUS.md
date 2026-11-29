# Status

For current matching rules and the audit trail, use [definitions](definitions.md) and the [central document index](../agent.md).

## VERIFIED

- The supplied four-file Japanese dump is the project's canonical byte reference. ISO length is 190,429,184 bytes; SHA-256 is `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Preserve the ISO9660-declared geometry and all 450 trailing zero sectors.
- Strict inventory reconciles 1,211 regular ISO files. The executable-bearing comparison corpus has 46 hash-verified files: 44 game candidates and two suspected-vendor modules. The generated queue has 941 candidate entries; it is not a count of all functions.
- Authored matching count is **24 total**: one historical 734-byte pilot plus 23 post-pilot units (5 `SRUN_A.P`, 5 `SRUN_M.PRG`, 9 `SRUN_S.PRG`, 3 `SRUN_X.P`, and 1 `COM_68.P`). The post-pilot units total 2,562 bytes; total authored coverage is 3,296 bytes.
- The pilot source and all 23 post-pilot units passed the static integrated gate. It preserved all non-target bytes, file layout, WAV/CUE and trailing zero sectors; rebuilt ISO SHA-256 matches canonical. Latest gate receipt SHA-256: `1ef58b4640ca31ca1d646206bc5cf75147657fde7581b646b8477082a01c8139`.
- All 23 post-pilot byte slices and complete aligned mnemonic/size signatures were checked as unique across the 46 executable-bearing files. Two suspected-vendor modules were comparison-only; this does not assign ownership to unclassified code.
- Earlier reconciliation closed 155 direct exact aliases. The CFG-bounded follow-up closed 52 additional aliases (11 direct PARTIAL and 41 direct BLOCKED anchors), plus the corrected 52-byte SRUN_A.P +0x193E dispatcher disposition. Duplicate closures used zero helper calls and zero parks. Current catalog: 941 candidates, 577 closed, 364 open, no active claims; matched entries leave the candidate inventory.
- The pinned native toolchain and Japanese BIOS are qualified. The static gate passed for 24 assembled units: 3,296 authored bytes, 190,425,888 non-target bytes preserved, canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; gate receipt SHA-256 `1ef58b4640ca31ca1d646206bc5cf75147657fde7581b646b8477082a01c8139`. Full doctor for this new checkpoint is pending.
- Historical natural GX evidence captured the pilot and observed Sub-CPU startup paths. It does not show that all 23 post-pilot units execute at runtime.

## OPEN

- No trustworthy total-function denominator is known. Do not report 24/941 as percent complete.
- Exact ownership and boundaries for suspected Sega/Compile/shared code remain unresolved. `MSCDM.BIN`, `MSCDS.BIN`, and multi-overlay template bodies stay byte-preserved and unauthored.
- `COM_42.P +0x00AC` and `+0x00C8` are PARTIAL, each at park 1. The second is a distinct 32-byte operand variant with a recurring seven-instruction mnemonic/size template. No source was written. The requested 10-active-minute helper cap could not be independently confirmed; the dated ledger records the timing limitation.
- `COM_68.P +0x3DB2 [0x3DB2,0x3E1C)` and `+0x39B6 [0x39B6,0x3A58)` are BLOCKED at park 0: their unique bodies are paired generic callback/state scheduler routines, and no authoritative ownership evidence separates them from suspected shared Compile runtime code. Both remain preserved and unauthored.
- Function-by-function runtime observations are incomplete. `COM_68.P +0x3DB2` and `+0x39B6` remain BLOCKED pending ownership evidence. The next preview is Tier 1 `COM_68.P +0x3AA6` (360-byte decoded CFG); inspect logs and caller context, and preserve it if it is part of the shared/vendor scheduler.

## Latest canonical gates

- `python -m tools.doctor --full`: last full run passed 100 unit tests with 11 checks passed, 0 warned and 0 failed on the preceding checkpoint; rerun after this match before reporting READY.
- `python -m tools.baseline gate --static`: passed for 24 units; pilot map 734 bytes/8 spans/620 code/114 data; ISO `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; 190,425,888 non-target bytes preserved; receipt SHA-256 `1ef58b4640ca31ca1d646206bc5cf75147657fde7581b646b8477082a01c8139`.
- The static gate does not check runtime execution. Runtime proof and vendor attribution remain separate open work.
