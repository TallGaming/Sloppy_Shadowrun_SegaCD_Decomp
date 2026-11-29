# Handoff

## Current checkpoint

As of 2026-11-29, there are **17 total authored matches**: the historical 734-byte `SRUN_A.P [0x2A,0x308)` pilot plus 16 post-pilot units (5 `SRUN_A.P`, 4 `SRUN_M.PRG`, 5 `SRUN_S.PRG`, and 2 `SRUN_X.P`). Post-pilot source totals 1,648 bytes; total authored coverage including the pilot is 2,382 bytes. This is not a total-function percentage: the 948 generated queue entries are candidate identities, not a complete function denominator.

At canonical commit `f2408d2`, `python -m tools.doctor --full` returned READY (11 passed, 0 warned, 0 failed; 97 unit tests passed), and `python -m tools.baseline gate --static` passed. The rebuilt ISO hash is `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. The verified full-history bundle is `shadowrun-queue-test-fix-f2408d2.bundle` (SHA-256 `940d8cee441fca22565d553fadc8b1cd44846dea69876f7384e56b60a06910d8`). Runtime evidence remains limited to the historical pilot and previously observed Sub-CPU startup paths; no claim is made that all 17 units have been observed at runtime.

## Queue state after the exact-byte batch

The generated queue contains 948 entries from 46 hash-verified executable-bearing files (44 game-candidate files and two suspected-vendor modules). The first deterministic batch proposed 290 exact aliases. Anchor audit retained 114 direct matches to logged PARTIAL/BLOCKED spans and reopened 176 entries whose only source was a prior DEDUP row. A second direct-anchor pass closed 41 more aliases. Net: **155 exact aliases closed**, 176 reopened, zero helper calls, zero parks. Queue state now has 534 closed entries, 414 open entries, and no active claims. Do not interpret any queue or match count as proof of complete function coverage.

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

1. In the shared checkout, run `python -m tools.queue next`; boundary-check the selected candidate before claiming it. The current preview is `SRUN_A.P +0x193E` with a provisional end, so confirm its actual extent and ownership first.
2. Continue the unmatched queue using the uniqueness tiers in [definitions](definitions.md). Review each substantive candidate once per logged hypothesis; keep shared templates and suspected vendor ranges preserved.
3. After five substantive reviews or an immediate MATCH, reconcile the queue/docs, create a uniquely named verified bundle, import it into the canonical checkout, then run the required static checks there. Keep runtime proof and vendor attribution as separate open questions.

## Fixed paths and session references

- Canonical checkout: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Immutable raw dump: `D:\Shasowrun Sega CD Decomp\Shadowrun (1996)(Compile)(NTSC)(JP)[!]`
- Existing bundles: `D:\Shasowrun Sega CD Decomp\_backups` (preserve every existing file)
- Shared queue checkout and complete document/ledger index: [agent.md](../agent.md)
- Current authoritative procedure: [WORKFLOW.md](WORKFLOW.md), [definitions.md](definitions.md)
