# Handoff — 2026-12-09

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use config/local.paths.json for read-only reference inputs. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes.

The pilot and 3065 assembly units cover 3066 spans / 280,762 bytes using 405 sources. The latest ten shared sources add 34 spans / 2,456 bytes. Every copy has a complete decoded CFG with consistent mapped entries and a mapped direct caller. Scene-grid and record data flow support inferred game authorship. See [matching evidence](MATCHING.md).

The initial static gate reproduced the 190,429,184-byte ISO, SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 f382bc742190e0ba294df47e5ddf2cad73129bcb2950201b2c717d1d954e2f94. Runtime was not run. All six requested gates passed, including 186 tests. The full-rebuilt queue has 18,433 entries, 4,515 closed identities and no active claims.

The queue supports atomic JSON batch claims and closures; see [workflow](WORKFLOW.md). MATCH closure validates the current manifest and static receipt before the derived queue is rebuilt. Record, grid and output-buffer bounds remain unproven. The target action display has a labeled internal entry at +0x6D7E. The COM_23 action display has a labeled internal entry at +0x69A2. Both incoming branches for each entry are mapped in every copy. The display-frame transfer helper and its COM_50 variant remain preserved. COM_42/43/44/53/54/74 [0x6170,0x61EA) is also a protected renderer-family variant.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Screen remaining shared game-code candidates by mapped bytes and blockers.
2. Survey smaller shared bodies and supported unique SRUN functions.
