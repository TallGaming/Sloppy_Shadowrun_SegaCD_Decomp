# Handoff — 2026-12-09

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use config/local.paths.json for read-only reference inputs. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes.

The pilot and 3109 assembly units cover 3110 spans / 282,978 bytes using 415 sources. The latest ten shared sources add 44 spans / 2,216 bytes. Every copy has a complete single-entry decoded CFG, a mapped direct caller and resolved relative control targets. The mapped action and scene-record paths support inferred game authorship. See [matching evidence](MATCHING.md).

The initial static gate reproduced the 190,429,184-byte ISO, SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 d26467dc29ade678393f9e422fb6dca0f6109ff4a2f263edbb9b553b4c610cfc. Runtime was not run. All six requested gates passed, including 186 tests. The full-rebuilt queue has 18,389 entries, 4,559 closed identities and no active claims.

The queue supports atomic JSON batch claims and closures; see [workflow](WORKFLOW.md). MATCH closure validates the current manifest and static receipt before the derived queue is rebuilt. Record and index bounds remain unproven. The display-frame transfer helper and its COM_50 variant remain preserved. COM_42/43/44/53/54/74 [0x6170,0x61EA) is also a protected renderer-family variant.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Screen unique SRUN game routines for complete CFGs, direct mapped callers and non-vendor provenance.
2. Survey remaining shared and unique overlay bodies without enrolling protected families.
