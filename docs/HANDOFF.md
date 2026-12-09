# Handoff — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use `config/local.paths.json` for read-only reference inputs. Ghidra is not configured. Permanently preserve `MSCDM.BIN`, `MSCDS.BIN` and the blocked `transfer_vdp_data` family.

The pilot and 701 assembly units cover 702 spans / 110,154 bytes using 259 sources. The latest four shared record-value sources add 120 spans / 20,820 bytes. Every copy has a complete decoded CFG, mapped direct callers and identical mapped relative helper bodies. The panel updater has five consistent mapped entries. Record-specific value producers support inferred game authorship. See [matching evidence](MATCHING.md).

The static gate reproduced the 190,429,184-byte ISO, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `07d5015b4960905182e6e302b216ed51c270c3daf550396d2acc2554357d84cf`. Runtime was not run. All six requested gates passed, including 179 tests. The full-rebuilt queue has 20,861 entries, 2,151 closed identities and no active claims.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports that pinned Git Perl is missing. Do not change the configured external reference, BIOS or backup paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Review `run_record_value_sequence` and the next clean shared candidates under Prompt #12.
2. Verify CFG boundaries, callers and non-vendor provenance before later enrollment.
