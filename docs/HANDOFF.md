# Handoff — 2026-12-09

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use `config/local.paths.json` for read-only reference inputs. Preserve `MSCDM.BIN`, `MSCDS.BIN`, `transfer_vdp_data`, the blocked COM_50 renderer family, and generic allocators.

The pilot and 1,229 assembly units cover 1,230 spans / 168,610 bytes using 276 sources. The latest six shared sources add 186 spans / 16,780 bytes. Each copy has a complete decoded CFG and a mapped direct caller. The digit routine maps both `+0x00` and `+0x04`; the other routines have no mapped mid-body entry. Record, display and grid data flow support inferred game authorship. See [matching evidence](MATCHING.md).

The initial static gate reproduced the 190,429,184-byte ISO, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `773290a141a1d42502b2bc4b228a58810cc334ebf2d64e128d4b0af92b9652b7`. Runtime was not run. All six requested gates passed, including 179 tests. The full-rebuilt queue has 20,269 entries, 2,679 closed identities and no active claims.

The digit and label tables match across copies, but caller input bounds remain unproven. The display-frame transfer helper and its COM_50 variant remain preserved. The result-list count and indexes are not bounded by this audit.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Review the read-only Prompt #15 reconnaissance.
2. Verify each candidate's CFG, callers, provenance and overlaps before enrollment.
