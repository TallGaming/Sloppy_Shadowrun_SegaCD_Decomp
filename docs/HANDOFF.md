# Handoff — 2026-12-10

Assembly Matching + Integrated Code Mapping is active in this authoritative checkout. Read `config/local.paths.json` for reference inputs; never modify those external files. Preserve `MSCDM.BIN`, `MSCDS.BIN`, the locked renderer and COM_10 families, frame-transfer variants, generic allocators, and mailboxes.

The pilot and 6208 assembly units cover 6209 spans and 470,490 bytes from 1198 sources. Track D adds tooling and tests only; it does not enroll or modify assembly units. The strict map retains its historical counters and covers 1,603,072 bytes of game code; 470,376 matched code bytes are 29.34% of that map. Runtime was not run.

The full queue has 15,290 entries, 7,658 closed identities, and no active claims. It records 191 distinct Track D bodies in 828 instances: 36,098 unique code bytes and 133,366 mapped bytes. Of these, 119 bodies in 655 instances need provenance review; 72 bodies in 173 instances are blocked by enrolled envelopes. Queue identity counts do not establish game ownership. See [workflow](WORKFLOW.md) for the range, entry, gap and verification format.

`SRUN_A.P +0x5966` has three code ranges and two preserved six-byte gaps. Its prior range-support retry trigger is met by Track D. The +0x4F86 table slot and +0x1F8C dispatcher support its entry; the +0x5A54 callback is a second mapped entry. Verify provenance and use a changed evidence digest before a new claim. Do not change either gap.

All six gates passed, including 210 tests. The static gate reproduced 190,429,184 ISO bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `483785e9860209efb90c3974dc734161e3c9b0977256ad7adcfc3b65dc2d7a0b`. Doctor reports missing pinned Git Perl and a Python 3.12.16 versus 3.13.14 headless-build warning; these do not invalidate the static gate. The hash-bound resolver retains 1,318 possible edges to 1,281 callback targets, rejects 83 edges and leaves 43 scheduler writer sets unresolved.

## Next priorities

1. Review complete Track D bodies and caller-backed helpers for game-specific provenance. Exclude the protected families and all vendor targets.
2. Reconcile 32 unmapped possible direct-call sites in eight copies of the four-word RAM-record test before claiming complete caller coverage. Record and resource bounds remain unproven.
