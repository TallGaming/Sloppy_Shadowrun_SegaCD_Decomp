# Handoff — 2026-12-09

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use config/local.paths.json for read-only reference inputs. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes.

The pilot and 2690 assembly units cover 2691 spans / 238,966 bytes using 323 sources. The latest eight shared sources add 242 spans / 6,354 bytes. Every copy has a complete single-entry decoded CFG and a mapped direct caller. Selected-record, grid and display data flow support inferred game authorship. See [matching evidence](MATCHING.md).

The initial static gate reproduced the 190,429,184-byte ISO, SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 785e4d75bb9f7b4c6e7196e8efda66648ae862bed1a2d81d1d4a9b8422377e0e. Runtime was not run. All six requested gates passed, including 186 tests. The full-rebuilt queue has 18,808 entries, 4,140 closed identities and no active claims.

The queue supports atomic JSON batch claims and closures; see [workflow](WORKFLOW.md). MATCH closure validates the current manifest and static receipt before the derived queue is rebuilt. Record, list and display bounds remain unproven. The display-frame transfer helper and its COM_50 variant remain preserved.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Screen remaining shared game-code candidates by mapped bytes and blockers.
2. Survey smaller shared bodies and supported unique SRUN functions.
