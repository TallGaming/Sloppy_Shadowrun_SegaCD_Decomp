# Handoff — 2026-12-08

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use `config/local.paths.json` for read-only reference inputs. Ghidra is not configured. Preserve `MSCDM.BIN`, `MSCDS.BIN`, `transfer_vdp_data`, and the blocked COM_50 renderer family.

The pilot and 859 assembly units cover 860 spans / 131,758 bytes using 264 sources. The latest five shared sources add 158 spans / 21,604 bytes. Every copy has a complete decoded CFG and a mapped direct caller. The fixed frame maps three entries; the record-value sequence maps two. Their record, grid and tile-index links support inferred game authorship. Preserve external helpers. See [matching evidence](MATCHING.md).

The static gate reproduced the 190,429,184-byte ISO, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `881b3b5f2badba283e4ed96835356a090aa35af0c1c41fade3204b4f40b97505`. Runtime was not run. All six requested gates passed, including 179 tests. The full-rebuilt queue has 20,669 entries, 2,309 closed identities and no active claims.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Review `run_selected_record_action` for Prompt #13, including its indirect table call.
2. Verify candidate CFGs, callers and non-vendor provenance before enrollment.
