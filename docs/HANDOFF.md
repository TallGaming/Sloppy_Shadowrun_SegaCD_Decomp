# Handoff

## Current checkpoint

As of 2026-11-29, there are **29 total authored matches**: the historical 734-byte pilot plus 28 post-pilot units. Total authored coverage is 3,816 bytes.

The static whole-disc gate passed for 29 assembled units, preserving 190,425,368 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `7623d9e9d4e08e7fba91dd6bec551043f1f531e962b6d62b0fd26eafd2ba77eb`. Runtime execution of the new handlers was not observed.

The 6,106-entry candidate queue has 791 journal closures (691 DEDUP_SKIPPED, 22 MATCH, 51 BLOCKED, 27 PARTIAL), 0 active claims, and 5,289 selectable entries: 198 Tier 1, 17 Tier 2 and 5,074 Tier 3. These are candidates, not a complete-function denominator.

COM_50.P +0x0122 is closed BLOCKED: [0x122,0x1EE), 204 bytes, initializer signature in 31 COM overlays, parks 0. Journal and dated ledger agree. Stop Tier 3 template reviews unless new supplier/provenance evidence emerges.

The clean source checkpoint `048a49a` passed `python -m tools.doctor --full`: 124 tests, 11 checks, zero warnings and zero failures. The [static audit](../reference/static-checkpoints/indirect-handlers-2026-11-29/evidence.json) binds the four handlers, canonical ranges, source hashes, uniqueness counts and [whole-disc receipt](../reference/static-checkpoints/indirect-handlers-2026-11-29/gate.json) to that revision.

## Discovery checkpoint

Discovery covers validated runtime pointer tables in all 44 game executables and terminal CFG candidates in unclaimed gaps of the four core executables: 203 plausible tables, 4,774 queued table targets and 392 code-gap entries. Bounded masked/scaled indexed JMP/JSR instruction-slot tables are supported; no qualifying indexed instruction site was found in this corpus. Unknown index bounds remain unresolved. Every candidate requires boundary and ownership review.

Current indirect-handler batch: +0x60A8 (20 bytes), +0x55F6 (46 bytes), +0x5DC6 (46 bytes), +0x60D4 (48 bytes); 4 accepted units, 160 bytes. Game-specific classification is inferred from the local dispatch/data paths plus full-corpus uniqueness; no external symbols are available. Shared helper bodies remain preserved.

User-authorized model exception for this task: current Codex lead, with the 10-minute matching cap and actual identity recorded under definitions revision 6.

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

1. Review SRUN_A.P +0x5CC8 (50 bytes, Tier 1) after a shared-queue claim; verify the complete CFG, table consumer and game-specific data flow.
2. Continue new Tier 1/Tier 2 candidates; preserve shared routines and record every attempt. Checkpoint immediately on MATCH.
3. Keep runtime execution and vendor attribution separate; repeat the source/static gates and create a new verified full-history bundle on the next accepted match. The requested batch is complete: three new handlers plus one recovered handler.

## Fixed paths and session references

- Canonical checkout: `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`
- Authoritative queue: `C:\Users\Yellow\Documents\Codex\ShadowrunAgentWorkspace`
- Immutable dump and append-only backups: parent workspace, `Shadowrun (1996)(Compile)(NTSC)(JP)[!]` and `_backups/`.
- Procedures and ledger index: [agent.md](../agent.md), [WORKFLOW.md](WORKFLOW.md), [definitions.md](definitions.md).
