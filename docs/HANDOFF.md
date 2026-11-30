# Handoff

## Current checkpoint

As of 2026-11-29, there are **25 total authored matches**: the historical 734-byte SRUN_A.P [0x2A,0x308) pilot plus 24 post-pilot units (5 SRUN_A.P, 5 SRUN_M.PRG, 9 SRUN_S.PRG, 3 SRUN_X.P, and 2 COM_68.P). Post-pilot source totals 2,922 bytes; total authored coverage including the pilot is 3,656 bytes. The 940 queue entries are candidates, not a complete-function denominator.

The static whole-disc gate passed after syncing this queue/parser checkpoint: 25 assembled units, 190,425,528 non-target bytes preserved, and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0b6cadd90e96b2. python -m tools.doctor --full ran 110 tests and passed 10 checks with 0 failures; its single pre-commit warning was the expected uncommitted-path warning. A clean post-commit doctor and bundle check are pending. Runtime execution was not checked.

## Queue state after legacy-history reconciliation

The queue has 940 candidates from 46 hash-verified executable-bearing files. The journal records 784 closures (688 DEDUP_SKIPPED, 18 MATCH, 51 BLOCKED, 27 PARTIAL), no active claims, and 156 entries without journal closures. Dated-history filtering leaves 123 currently selectable candidates; all rank Tier 3, with no Tier 1 or Tier 2.

The history parser reads legacy middle-dot and pipe outcomes, including Markdown-wrapped fields, then verifies exact CFG extents and hashes before accepting BLOCKED/PARTIAL spans as dedup anchors. Since the prior checkpoint, deterministic exact-byte batches closed 160 aliases with zero helper calls and parks. The five latest GPT-6 Luna medium reviews added no matches: COM_11/12 +0x2A remain incomplete shared dispatchers, COM_68 +0xEA/+0x236 are repeated copy/poll templates, and COM_50 +0x122 is a near-identical initializer in 31 COM overlays. The Tier 3 scorer now ranks complete bodies globally by exact-byte recurrence, signature recurrence, extent length, then module/offset; incomplete roots follow complete bodies. Preserve suspected shared code. Next preview: COM_50.P +0x3BCE, 106 bytes, with its aligned signature in 34 files.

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

1. Check the dated ledger and journal for COM_50.P +0x3BCE, verify the complete CFG extent and ownership evidence, and preserve it if shared-code provenance remains unresolved.
2. Continue in queue order; use exact-anchor batches only for complete byte-identical CFG extents, preserve suspected shared/vendor bodies, and checkpoint every five substantive reviews or on MATCH.
3. Keep runtime execution evidence and vendor attribution as separate open milestones; do not treat byte-matching as runtime proof or ownership evidence.

## Fixed paths and session references

- Canonical checkout: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Immutable raw dump: `D:\Shasowrun Sega CD Decomp\Shadowrun (1996)(Compile)(NTSC)(JP)[!]`
- Existing bundles: `D:\Shasowrun Sega CD Decomp\_backups` (preserve every existing file)
- Shared queue checkout and complete document/ledger index: [agent.md](../agent.md)
- Current authoritative procedure: [WORKFLOW.md](WORKFLOW.md), [definitions.md](definitions.md)
