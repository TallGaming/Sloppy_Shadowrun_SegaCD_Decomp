# Handoff

## Current checkpoint

As of 2026-11-30, there are **128 total authored matches**: the historical 734-byte pilot plus 127 post-pilot assembly units. Total authored coverage is 13,092 bytes.

The static whole-disc gate passed for 128 assembled ranges including the pilot (127 manifest assembly units), preserving 190,416,092 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0b6cadd90e96b2`. Receipt SHA-256: `5c4a3e3c621ab7a5df9fa1da9a21173a1d5e5150018e8ed2be116e198cb25acf`. Runtime execution of the new functions remains unobserved.

The pre-Ghidra 5,861-entry candidate queue had 895 journal closures (691 DEDUP_SKIPPED, 114 MATCH, 63 BLOCKED, 27 PARTIAL). The refreshed candidate inventory has 21,549 entries and the authoritative queue has 1,583 closed identities (1,369 DEDUP_SKIPPED, 121 MATCH, 66 BLOCKED, 27 PARTIAL), with 0 active claims. These are candidates, not a complete-function denominator.

Overnight continuation from the 29-unit checkpoint: 97 additional matched functions, 9,220 bytes. Latest accepted units include SRUN_A.P +0x7DB4 (14 bytes), +0x7AC8 (16 bytes), +0x564A (20 bytes), +0x5CAE (26 bytes), +0x7A14 (26 bytes), +0x132A (28 bytes), and +0x7D98 (28 bytes). Individual entry, boundary and ownership reasoning is recorded in the dated ledgers; ownership classifications remain binary-evidence inferences, with helper/shared bodies preserved.

Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.

SRUN_A.P +0x132A is now a matched 28-byte Tier 1 high-byte lookup. It compares D1's high byte with eight bytes at $FFCF9A, returns a zero-based index on a match, and returns zero on no match; the caller uses D0 at $FFC8A0. The game-specific classification is an inference from the local caller/data path. See [MATCHING.md](MATCHING.md).

User goal remains active: match as many eligible game-authored functions as possible overnight. The current Codex lead continues under the user-authorized model exception and the 10-minute base cap in definitions revision 6.

SRUN_A.P +0x7D98 is now a matched 28-byte Tier 1 carry-return comparison. All eight direct callers test carry with BCC; SRUN_M.PRG +0x0436 initializes $FFBD28 and adjacent SRUN_A routines +0x7DB4/+0x7DC2 adjust and read it. The local cross-overlay state flow supports game-specific ownership as an inference. The value meaning and runtime behavior remain unknown; see [MATCHING.md](MATCHING.md).

## Discovery checkpoint

Discovery covers runtime pointer tables in all 44 game executables and conservative terminal CFG candidates in unclaimed gaps of the four core executables: 222 pointer tables, 6,065 validated pointer targets, 71 new table-target candidates and 58 code-gap candidates. The gap scanner now uses Ghidra function spans to suppress interior case-block starts unless a separate call, table or other entry root exists; this removed 12 internal-block false positives. Bounded indexed JMP/JSR instruction slots are supported; no qualifying direct indexed site was found in this corpus. Each remaining candidate requires boundary and ownership review; see [DISCOVERY.md](DISCOVERY.md).

Ghidra 12.2 and Temurin JDK 25.0.5.1 are installed outside Git in Ubuntu WSL. The ignored `config/local.paths.json` points to the WSL `analyzeHeadless` wrapper, and all scratch projects and reports are under ignored `build/scratch/ghidra/`. The headless candidate pass covered all 44 game executables, exporting 21,479 functions and 59,684 incoming XREFs; it added 20,487 Ghidra-derived queue candidates. The two suspected vendor modules were excluded from candidate generation. Exact-byte and complete instruction-signature uniqueness still compares all 46 files. The comparison-only vendor pass found 12 MSCDM and 5 MSCDS functions, 0 full-span matches, and 32 complete signature matches, all recurring 14-byte COM shapes. This supports shared-template classification only, not supplier attribution. The refreshed candidate inventory contains 21,549 entries across 44 game executables; local boundary and ownership review remains required.

The 2026-11-30 schema-2 census run (`20261130-110315-7cc3f6d2`) exported exact body ranges for all 21,479 entries. Capstone strict M68000 decoding accepted 21,479/21,479 entries and complete bodies, covering 338,277 decoded instructions, with no missing ranges or body/count disagreements. Exact-byte grouping produced 3,320 groups, of which 1,546 recur (18,159 instances beyond each group's first). This is an audited Ghidra-body inventory, not a complete authored-function denominator: entry-root/residual-code and ownership reconciliation remain open. See [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md) and [function_census.json](../reference/function_census.json).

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

1. Reconcile function entry roots and residual executable bytes against the census; classify remaining spans as body, data, or unresolved before publishing a denominator.
2. Run `python -m tools.queue next` and inspect the highest-ranked eligible Tier 1/Tier 2 function. Continue after any local blocker or match; the census's 21,479 entries and 3,320 exact-body groups are discovery counts, not a reason to resume Tier 3 template work.
3. Preserve runtime/vendor uncertainty separately; run the source/static checks, commit coherent verified work and create a fresh verified full-history bundle for each accepted checkpoint.

## Fixed paths and session references

- Canonical checkout: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Authoritative queue: `C:\Users\Yellow\Documents\Codex\ShadowrunAgentWorkspace`
- Immutable dump and append-only backups: parent workspace, `Shadowrun (1996)(Compile)(NTSC)(JP)[!]` and `_backups/`.
- Procedures and ledger index: [agent.md](../agent.md), [WORKFLOW.md](WORKFLOW.md), [definitions.md](definitions.md).
