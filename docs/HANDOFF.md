# Handoff

## Current checkpoint

As of 2026-11-29, there are **24 total authored matches**: the historical 734-byte `SRUN_A.P [0x2A,0x308)` pilot plus 23 post-pilot units (5 `SRUN_A.P`, 5 `SRUN_M.PRG`, 9 `SRUN_S.PRG`, 3 `SRUN_X.P`, and 1 `COM_68.P`). Post-pilot source totals 2,562 bytes; total authored coverage including the pilot is 3,296 bytes. The 941 generated queue entries are candidates, not a complete-function denominator.

The static whole-disc gate passed for 24 assembled units, preserving 190,425,888 non-target bytes and reproducing canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Current gate receipt SHA-256 is `1ef58b4640ca31ca1d646206bc5cf75147657fde7581b646b8477082a01c8139`. Runtime execution of the new COM_68 unit is not observed; rerun `python -m tools.doctor --full` at the next checkpoint.

## Queue state after the exact-byte batch

The generated queue now contains 941 candidate entries from 46 hash-verified executable-bearing files (44 game-candidate files and two suspected-vendor modules). The CFG-bounded follow-up batch closed 52 direct-anchor exact aliases with zero helper calls and zero parks. `SRUN_A.P +0x193E` is a 52-byte shared-dispatcher DEDUP_SKIPPED. Seven functions were added on 2026-11-29: `SRUN_M.PRG +0x0348`, `SRUN_S.PRG +0x00EE`, `SRUN_S.PRG +0x0124`, `SRUN_S.PRG +0x15FE`, `SRUN_S.PRG +0x123C`, `SRUN_X.P +0x0298`, and `COM_68.P +0x0126`. `COM_68.P +0x3DB2` and `+0x39B6` were preserved as BLOCKED pending ownership evidence; both show generic callback/state-scheduler structure. Current queue state: 577 closed, 364 open, and no active claims; matched entries leave the candidate inventory.

`COM_42.P +0x00AC` is `PARTIAL` at park 1; its bytes are a distinct operand variant, and no source was written. `COM_42.P +0x00C8` is also `PARTIAL` at park 1: its 32 bytes differ from the screened COM_23/24 version, while its seven-instruction mnemonic/size template recurs. The bounded helper review was requested for 10 active minutes, but active elapsed time could not be independently measured; the ledger records that limit transparently. Both remain preserved and unauthored.

## Screened COM_10–COM_41 shared overlay skeleton

These 19 exact body hashes summarize the screened shared offsets. They identify byte reuse only; they do not prove Sega, Compile, or third-party ownership. Preserve the canonical bytes and do not decompile these routines.

| Offset | Bytes | SHA-256 |
|---:|---:|---|
| `0x0102` | 32 | `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90` |
| `0x0122` | 204 | `b70bc2185edf70cdcfbae5d6ec83e651f3f0df3364b04cd196caf62bd1e6d903` |
| `0x0224` | 30 | `7a95cf1b1c46d62b3f261c86f3df627a15f084c9e53ffc2205cc1edda1857d12` |
| `0x157C` | 46 | `ba46843bd875b5ac42efa4b53ba8d363f5bf08856d3aca198084c9c814eafa31` |
| `0x15AA` | 52 | `958783b4c53c9ca4db0aa594d2507f671041374c362debd184a57bc08194827c` |
| `0x2D12` | 8 | `8e1dec4fa78e295fe3627b1876b4242deb3f09fba37f7a8caaca7ffaddeed36e` |
| `0x2E54` | 34 | `45c23487f3cb41105e4710e6ceba2007dbf404e0bb4b2638c682395cebc95909` |
| `0x2F7C` | 12 | `c0718e62a22b36a2f531039000e747e7b24da2d069784fa022c18845a890b8fa` |
| `0x325C` | 58 | `2de0ba7f7cbb89d45ab190666f4e3ccaf3aef7bc3047053d97aedc0b0514bc9b` |
| `0x3784` | 162 | `65782d870b5b6d50e4343cf56b4e609700a417487833f967d503032bb420d136` |
| `0x3826` | 70 | `a80ab5bde5e179852c7d154d3b362837545e919160f7ee136d8be1a94bde10cc` |
| `0x386C` | 8 | `c3c51615b67c32fa876738af542bafc1d0ba89fdf67439ba24fa36a8f404213b` |
| `0x3874` | 358 | `fe88380ae6af2f3cf751b47fb5969d811e0c3e6dfbe3c7178aeac171c3c8c370` |
| `0x3B40` | 62 | `e79c050eecd09b092f199b5c29589b12c36663ba62ec97a8f025e750a3714121` |
| `0x3B7E` | 106 | `ffd89fc35a85e4dfa406444d929a576c2a4cecfdd51503744e32f1c82c30df5a` |
| `0x9004` | 50 | `e187642c787b84c65f9e39aa1d477c5b219e8eb6d01c43aa49581271b0ba7e88` |
| `0x9054` | 22 | `0016c5f3a9cc9b117dd45f647eb5ba14b45ebc0e2ca3526ff2bec866f821f682` |
| `0x906A` | 62 | `3361b39047fb909035795c2a957671058f2d2a46565e302ee7553656f2f9a011` |
| `0x90A8` | 46 | `98c74709841519ed62f56d575bf4691d8c0898fcb94cdd8a6aa3231f5f422170` |

## Next three tasks

1. In the shared checkout, run `python -m tools.queue next`; the current Tier 1 preview is `COM_68.P +0x3AA6` (360-byte decoded CFG), called from the preserved scheduler path. Check dated logs and ownership before claiming; preserve it if it belongs to the shared/vendor scheduler.
2. Continue unmatched game-candidate functions with the CFG-boundary and uniqueness tiers in [definitions](definitions.md); preserve shared templates and suspected-vendor ranges.
3. After five substantive reviews or an immediate MATCH, reconcile queue/docs, create a uniquely named verified bundle, import it into the canonical checkout, then run required checks there. Runtime proof and vendor attribution remain separate open questions.

## Fixed paths and session references

- Canonical checkout: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Immutable raw dump: `D:\Shasowrun Sega CD Decomp\Shadowrun (1996)(Compile)(NTSC)(JP)[!]`
- Existing bundles: `D:\Shasowrun Sega CD Decomp\_backups` (preserve every existing file)
- Shared queue checkout and complete document/ledger index: [agent.md](../agent.md)
- Current authoritative procedure: [WORKFLOW.md](WORKFLOW.md), [definitions.md](definitions.md)
