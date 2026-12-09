# Handoff — 2026-12-09

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use config/local.paths.json for read-only reference inputs. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, preserved frame-transfer variants, and generic allocators.

The pilot and 1,601 assembly units cover 1,602 spans / 196,414 bytes using 288 sources. The latest six shared sources add 185 spans / 12,566 bytes. Every copy has a decoded CFG and a mapped direct caller; the resume routine has consistent entries at +0x00/+0x08. Record, panel and grid data flow support inferred game authorship. See [matching evidence](MATCHING.md).

The initial static gate reproduced the 190,429,184-byte ISO, SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 2968ea8ea1e5943f82120e24e4b40b453b02552d0089d7b360d8950c09c08772. Runtime was not run. All six requested gates passed, including 179 tests. The full-rebuilt queue has 19,897 entries, 3,051 closed identities and no active claims.

Record, grid, panel and table bounds remain unproven. The display-frame transfer helper and its COM_50 variant remain preserved.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Rank shared game-code candidates by verified mapped bytes.
2. Verify each candidate's CFG, callers, provenance and overlaps before enrollment.
