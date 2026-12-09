# Handoff — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use `config/local.paths.json` for read-only reference inputs. Ghidra is not configured. Permanently preserve `MSCDM.BIN` and `MSCDS.BIN`; never author or enroll them. Preserve the blocked `transfer_vdp_data` family.

The pilot and 581 assembly units cover 582 spans / 89,334 bytes using 255 sources. The latest three shared sources add 92 spans / 21,472 bytes. Each copy has a complete decoded CFG, a mapped direct caller, no mapped mid-body entry, and identical mapped relative helper bodies. Game-record and scene-grid links support inferred game authorship. See [matching evidence](MATCHING.md).

The static gate reproduced the 190,429,184-byte ISO and SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Its receipt SHA-256 is `6debda646277d8310304dcab968f7315fdbb8cf22bba59a28d42b9c7bff22925`. Runtime was not run. All six requested gates passed, including 179 tests. The full-rebuilt queue has 21,071 entries, 2,031 closed identities and no active claims.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports that pinned Git Perl is missing. Do not change the configured external reference, BIOS or backup paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Review Prompt #11 record-value candidates and clean shared candidates before any claim.
2. Verify CFG boundaries, callers and non-vendor provenance before any later enrollment.
