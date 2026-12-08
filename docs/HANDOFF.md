# Handoff — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use `config/local.paths.json` for read-only reference inputs. Ghidra is not configured. Permanently preserve `MSCDM.BIN` and `MSCDS.BIN`; never author or enroll them.

The pilot and 247 assembly units cover 248 spans / 25,104 bytes using 245 sources. Four overlay-specific sources add 484 bytes: the display-row task starters at `SRUN_A.P +0x9C2C` and `SRUN_M.PRG +0x8066`, and the Word RAM refresh helpers at `+0x8CFE` and `+0x7138`. The starter branch targets are internal blocks, not separate matched functions. See [matching evidence](MATCHING.md).

The static gate reproduced the 190,429,184-byte ISO and SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Its receipt SHA-256 is `70d86089d0ca456fca8ac20ea78f9a6e300770c254b88ae64f78a250c9c3f7ad`. No runtime gate was run. All six requested checks passed, including 179 tests. The queue has 21,405 entries, 1,731 closed identities and no active claims.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports that pinned Git Perl is missing. Do not change the configured external reference, BIOS or backup paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Audit the four requested cross-overlay routines read-only and distinguish byte matches from supported code and callers.
2. For a future shared batch, verify each CFG, source encoding, manifest overlap and non-vendor provenance before enrollment.
3. Resolve the pinned Git Perl and Python prerequisites only when their corresponding tools are needed.
