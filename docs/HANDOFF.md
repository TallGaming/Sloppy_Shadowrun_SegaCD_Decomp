# Handoff — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use `config/local.paths.json` for read-only reference inputs. Ghidra is not configured. Permanently preserve `MSCDM.BIN` and `MSCDS.BIN`; never author or enroll them.

The pilot and 425 assembly units cover 426 spans / 50,630 bytes using 250 sources. The latest sprite emission and tile frame sources add 65 spans / 20,418 bytes. All 65 occurrences have complete decoded CFG extents, at least one mapped direct caller and no mapped external middle entry. Additional call-like patterns in unknown regions remain unclassified. See [matching evidence](MATCHING.md).

The static gate reproduced the 190,429,184-byte ISO and SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Its receipt SHA-256 is `61b54e8df5a10f55cc84ce3d673484bc1f5d35388528540422c144f69fde0243`. Runtime was not run. All six requested gates passed, including 179 tests. The queue has 21,227 entries, 1,875 closed identities and no active claims.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports that pinned Git Perl is missing. Do not change the configured external reference, BIOS or backup paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Inspect the three Prompt #9 candidates and the task-callback map gap read-only after the local commit.
2. Verify CFG boundaries, callers and non-vendor provenance before any later enrollment.
