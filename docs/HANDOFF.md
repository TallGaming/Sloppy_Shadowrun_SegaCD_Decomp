# Handoff

## Current checkpoint

As of 2026-11-29, there are **39 total authored matches**: the historical 734-byte pilot plus 38 post-pilot units. Total authored coverage is 4,624 bytes.

The static whole-disc gate passed for 39 assembled units, preserving 190,424,560 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `a610ec7a43a6309bd881bc0b1d163db8a0160bef3e4fabdcfc966c3ebf7052e4`. Runtime execution of the new functions remains unobserved.

The 6,096-entry candidate queue has 802 journal closures (691 DEDUP_SKIPPED, 32 MATCH, 52 BLOCKED, 27 PARTIAL), 0 active claims, and 5,278 selectable entries: 187 Tier 1, 17 Tier 2 and 5,074 Tier 3. These are candidates, not a complete-function denominator.

Overnight continuation from the 29-unit checkpoint: 10 additional matched functions, 808 bytes. Latest accepted units: SRUN_A.P +0x7F26 (66 bytes), SRUN_A.P +0x7F98 (70 bytes), SRUN_A.P +0x5FCE (76 bytes), SRUN_A.P +0x618C (80 bytes), SRUN_A.P +0xAA0E (90 bytes), SRUN_A.P +0x7EC8 (94 bytes), SRUN_A.P +0x1562 (100 bytes), SRUN_A.P +0x16D4 (126 bytes). Individual entry, boundary and ownership reasoning is recorded in the dated ledgers; ownership classifications remain binary-evidence inferences, with helper/shared bodies preserved.

Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.

User goal remains active: match as many eligible game-authored functions as possible overnight. The current Codex lead continues under the user-authorized model exception and the 10-minute base cap in definitions revision 6.

Clean overnight source checkpoint `b74f2e0` passed 124 unit tests and all 11 doctor checks with zero warnings or failures. The [overnight static audit](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/evidence.json) binds 10 new matches / 808 bytes to their committed sources and the [whole-disc receipt](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/gate.json). One mixed-entry formatter candidate (+0x7DC2) is preserved BLOCKED at zero parks. The overnight goal remains active; runtime execution remains unobserved.

## Discovery checkpoint

Discovery covers runtime pointer tables in all 44 game executables and conservative terminal CFG candidates in unclaimed gaps of the four core executables: 203 plausible tables, 4,764 queued table targets and 392 code-gap entries. Bounded indexed JMP/JSR instruction slots are supported; no qualifying direct indexed site was found in this corpus. Each candidate requires boundary and ownership review; see [DISCOVERY.md](DISCOVERY.md).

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

1. Review SRUN_A.P +0x8016 (130 bytes, Tier 1) after a shared-queue claim; verify the complete CFG, entry/consumer and game-specific data flow.
2. Continue eligible Tier 1/Tier 2 functions without pausing after a match or local blocker. Log every substantive attempt and checkpoint immediately on MATCH.
3. Preserve runtime/vendor uncertainty separately; run the source/static checks, commit coherent verified work and create a fresh verified full-history bundle for each accepted checkpoint.

## Fixed paths and session references

- Canonical checkout: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Authoritative queue: `C:\Users\Yellow\Documents\Codex\ShadowrunAgentWorkspace`
- Immutable dump and append-only backups: parent workspace, `Shadowrun (1996)(Compile)(NTSC)(JP)[!]` and `_backups/`.
- Procedures and ledger index: [agent.md](../agent.md), [WORKFLOW.md](WORKFLOW.md), [definitions.md](definitions.md).
