# Handoff — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use `config/local.paths.json` for read-only reference inputs. Ghidra is not configured. Permanently preserve `MSCDM.BIN` and `MSCDS.BIN`; never author or enroll them.

The pilot and 360 assembly units cover 361 spans / 30,212 bytes using 248 sources. Three shared sources add 113 spans / 5,108 bytes: the display-slot copy, 16-slot queue append and timer continuation. All occurrences have complete decoded CFG extents and at least one mapped direct caller. Additional call-like patterns in unknown regions remain unclassified. See [matching evidence](MATCHING.md).

The static gate reproduced the 190,429,184-byte ISO and SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Its receipt SHA-256 is `529683e132b953f8911480f870ab6d927d9d539319c6e0997bee3f1248b2acbd`. Runtime was not run. All six requested gates passed, including 179 tests. The queue has 21,292 entries, 1,844 closed identities and no active claims.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports that pinned Git Perl is missing. Do not change the configured external reference, BIOS or backup paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Perform the requested read-only caller and shared-candidate recon.
2. Verify CFG boundaries, callers and non-vendor provenance before the next enrollment.
3. Resolve the pinned Git Perl and Python prerequisites only when their corresponding tools are needed.
