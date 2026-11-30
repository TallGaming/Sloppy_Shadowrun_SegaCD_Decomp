# Handoff

## Current checkpoint

As of 2026-11-30, there are **122 total authored matches**: the historical 734-byte pilot plus 121 post-pilot assembly units. Total authored coverage is 12,948 bytes.

The static whole-disc gate passed for 122 assembled units, preserving 190,416,236 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `d8e3206da57299e6baf4ee444c596b477c6e680e3b20309a13e4da23c6e45c9f`. Runtime execution of the new functions remains unobserved.

The pre-Ghidra 5,861-entry candidate queue had 895 journal closures (691 DEDUP_SKIPPED, 114 MATCH, 63 BLOCKED, 27 PARTIAL). The expanded catalog now has 21,567 entries and 896 journal closures (691 DEDUP_SKIPPED, 115 MATCH, 63 BLOCKED, 27 PARTIAL), with 0 active claims. Current ranking reports 135 Tier 1, 22 Tier 2 and 21,367 Tier 3 candidates. These are candidates, not a complete-function denominator.

Overnight continuation from the 29-unit checkpoint: 93 additional matched functions, 9,132 bytes. Latest accepted units: SRUN_X.P +0x3A6E (94 bytes), SRUN_X.P +0x3F76 (126 bytes), SRUN_X.P +0x39AA (144 bytes), SRUN_X.P +0x3628 (294 bytes), COM_22.P +0xA570 (146 bytes), COM_30.P +0xA562 (36 bytes), COM_31.P +0xA4DE (56 bytes), COM_32.P +0xA512 (40 bytes), and SRUN_A.P +0x7DB4 (14 bytes). Individual entry, boundary and ownership reasoning is recorded in the dated ledgers; ownership classifications remain binary-evidence inferences, with helper/shared bodies preserved.

Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.

User goal remains active: match as many eligible game-authored functions as possible overnight. The current Codex lead continues under the user-authorized model exception and the 10-minute base cap in definitions revision 6.

## Discovery checkpoint

Discovery covers runtime pointer tables in all 44 game executables and conservative terminal CFG candidates in unclaimed gaps of the four core executables: 222 pointer tables, 6,065 validated pointer targets, 71 new table-target candidates and 70 code-gap candidates. Bounded indexed JMP/JSR instruction slots are supported; no qualifying direct indexed site was found in this corpus. Each candidate requires boundary and ownership review; see [DISCOVERY.md](DISCOVERY.md).

Ghidra 12.2 and Temurin JDK 25.0.5.1 are installed outside Git in Ubuntu WSL. The ignored `config/local.paths.json` points to the WSL `analyzeHeadless` wrapper, and all scratch projects and reports are under ignored `build/scratch/ghidra/`. A full headless pass completed for all 44 game executables (vendor modules excluded), exporting 21,479 functions and 59,684 incoming XREFs. Import added 20,487 Ghidra-derived candidates; after enrolling SRUN_A.P +0x7DB4, the catalog has 21,567 entries and current ranking reports 135 Tier 1, 22 Tier 2 and 21,367 Tier 3 candidates. Import verified input hashes and left the journal unchanged; the later MATCH is recorded below. These remain discovery hypotheses requiring local boundary and ownership review.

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

1. Review the next Ghidra-ranked Tier 1, SRUN_A.P +0x7AC8 (16 bytes); verify its complete CFG, digit-table data flow, and already matched caller at +0x7A2E.
2. Continue eligible Tier 1/Tier 2 functions without pausing after a match or local blocker. Log every substantive attempt and checkpoint immediately on MATCH.
3. Preserve runtime/vendor uncertainty separately; run the source/static checks, commit coherent verified work and create a fresh verified full-history bundle for each accepted checkpoint.

## Fixed paths and session references

- Canonical checkout: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Authoritative queue: `C:\Users\Yellow\Documents\Codex\ShadowrunAgentWorkspace`
- Immutable dump and append-only backups: parent workspace, `Shadowrun (1996)(Compile)(NTSC)(JP)[!]` and `_backups/`.
- Procedures and ledger index: [agent.md](../agent.md), [WORKFLOW.md](WORKFLOW.md), [definitions.md](definitions.md).
