# Handoff — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use `config/local.paths.json` for read-only reference inputs. Ghidra is not configured. Permanently preserve `MSCDM.BIN` and `MSCDS.BIN`; never author or enroll them.

The pilot and 489 assembly units cover 490 spans / 67,862 bytes using 252 sources. The latest scene descriptor and scrolled tilemap sources add 64 spans / 17,232 bytes. All copies have complete decoded CFG extents and a mapped direct caller; the tilemap body has a mapped alternate entry at +0x1C in each copy. Additional call-like patterns in unknown regions remain unclassified. See [matching evidence](MATCHING.md).

The static gate reproduced the 190,429,184-byte ISO and SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Its receipt SHA-256 is `60f469eb0e50f26a60e97852c1a11bc95b065960e9df182fdbcd7486d567a56f`. Runtime was not run. All six requested gates passed, including 179 tests. The queue has 21,163 entries, 1,939 closed identities and no active claims.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports that pinned Git Perl is missing. Do not change the configured external reference, BIOS or backup paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Inspect C2 provenance, the tilemap prologue and Prompt #10 candidates read-only after the local commit.
2. Verify CFG boundaries, callers and non-vendor provenance before any later enrollment.
