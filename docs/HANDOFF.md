# Handoff — 2026-12-09

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use config/local.paths.json for read-only reference inputs. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes.

The pilot and 3112 assembly units cover 3113 spans / 283,258 bytes using 418 sources. The latest three unique SRUN sources add 3 spans / 280 bytes. Every copy has a complete single-entry decoded CFG, a mapped direct caller in a matched game-code path and resolved relative control targets. See [matching evidence](MATCHING.md).

The initial static gate reproduced the 190,429,184-byte ISO, SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 6d9bda5c8ee61e90bcff85b7b3d491d20e759584567fcdda20c01cf3e834e7d6. Runtime was not run. All six requested gates passed, including 186 tests. The full-rebuilt queue has 18,386 entries, 4,562 closed identities and no active claims.

The queue supports atomic JSON batch claims and closures; see [workflow](WORKFLOW.md). MATCH closure validates the current manifest and static receipt before the derived queue is rebuilt. Record and resource bounds remain unproven. The display-frame transfer helper and its COM_50 variant remain preserved. COM_42/43/44/53/54/74 [0x6170,0x61EA) is also a protected renderer-family variant.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Next priorities

1. Review deterministic record +0x02 task-callback mapping and the limits of each inferred edge.
2. Screen remaining unique overlay and shared game bodies with direct mapped callers and proven provenance.
