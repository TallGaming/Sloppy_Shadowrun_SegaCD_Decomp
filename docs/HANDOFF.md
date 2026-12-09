# Handoff — 2026-12-09

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use config/local.paths.json for read-only reference inputs. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes.

The pilot and 2729 assembly units cover 2730 spans / 248,110 bytes using 331 sources. The latest eight shared sources add 39 spans / 9,144 bytes. Every copy has a complete single-entry decoded CFG and a mapped direct caller. Scene-grid and record data flow support inferred game authorship. See [matching evidence](MATCHING.md).

The initial static gate reproduced the 190,429,184-byte ISO, SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 08b8a815f29faa28b23e69637b611fc6608adfc92bccda7a91d8c22d0c2ba0ef. Runtime was not run. All six requested gates passed, including 186 tests. The full-rebuilt queue has 18,769 entries, 4,179 closed identities and no active claims.

The queue supports atomic JSON batch claims and closures; see [workflow](WORKFLOW.md). MATCH closure validates the current manifest and static receipt before the derived queue is rebuilt. Record, grid and output-buffer bounds remain unproven. The display-frame transfer helper and its COM_50 variant remain preserved.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Screen remaining shared game-code candidates by mapped bytes and blockers.
2. Survey smaller shared bodies and supported unique SRUN functions.
