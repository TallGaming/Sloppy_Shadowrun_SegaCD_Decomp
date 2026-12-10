# Handoff — 2026-12-10

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Use config/local.paths.json for read-only reference inputs. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 and COM_42 renderer families, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes.

The pilot and 5408 assembly units cover 5409 spans / 398,254 bytes using 626 sources. The latest cycle added 13 shared routines across 40 spans / 1,776 bytes. See [matching evidence](MATCHING.md).

The static gate reproduced the 190,429,184-byte ISO, SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 13219b0c5f3f431db1ddd16ba7f8c4966d4a43a21d6fe5f9f18ce3f3982764ea. Runtime was not run. All six requested gates passed, including 194 tests. The full-rebuilt queue has 16,090 entries, 6,858 closed identities and no active claims.

The strict game-code map covers 1,603,072 bytes. The 398,140 matched code bytes are 24.84% of that mapped code. The resolver binds 1,318 possible edges to 1,281 verified callback targets, rejects 83 candidate edges and leaves all 43 scheduler writer sets unresolved. Provenance is in each image's `record_callback_resolution`.

The queue supports atomic JSON batch claims and closures; see [workflow](WORKFLOW.md). MATCH closure validates the current manifest and static receipt before the derived queue is rebuilt. Record and resource bounds remain unproven. The display-frame transfer helper and its COM_50 variant remain preserved. COM_42/43/44/53/54/74 [0x6170,0x61EA) is also a protected renderer-family variant.

The configured Python is 3.12.16; the pinned headless BlastEm build requires 3.13.14. Doctor reports missing pinned Git Perl. Do not change configured external paths. Stage-f mapping uses locked historical BIOS-vector metadata.

## Marathon continuation

Prompt #24: cycle 1 of 36 is recorded by this checkpoint. The starting commit was `757e484`. Continue in Phase 2 with cycle 2 after this commit. Do not push.

## Next priorities

1. Reconcile 32 unmapped possible direct-call sites in eight copies of the four-word RAM-record test before claiming complete caller coverage across its 43 copies.
2. Screen caller-backed shared bodies for complete CFG, non-vendor provenance, protected ranges and prior blockers.
