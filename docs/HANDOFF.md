# Handoff — 2026-12-09

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use config/local.paths.json for read-only reference inputs. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, preserved frame-transfer variants, and generic allocators.

The pilot and 1,785 assembly units cover 1,786 spans / 207,078 bytes using 294 sources. The latest six shared sources add 184 spans / 10,664 bytes. Every copy has a decoded CFG, a mapped direct caller and consistent entries. Record and panel data flow support inferred game authorship. See [matching evidence](MATCHING.md).

The initial static gate reproduced the 190,429,184-byte ISO, SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 a20d45beee2a205cb936def9b4ae951104e9f740925fa5c251917f9fa9e10246. Runtime was not run. All six requested gates passed, including 179 tests. The full-rebuilt queue has 19,713 entries, 3,235 closed identities and no active claims.

Record, grid, panel and table bounds remain unproven. The display-frame transfer helper and its COM_50 variant remain preserved.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Rank shared game-code candidates by verified mapped bytes.
2. Verify each candidate's CFG, callers, provenance and overlaps before enrollment.
