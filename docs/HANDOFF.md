# Handoff — 2026-12-10

Marathon Cycle 3 of 16, Phase 1: 5 routines in 5 new sources, 5 spans and 128 bytes. The pilot and 6949 assembly units cover 6950 spans and 568738 bytes from 1288 sources. Continue with Phase 1 after checking HEAD and the clean tree. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

- Cycle 1: Phase 1, 2 routines, 56 spans, 4080 bytes; f9deee6.
- Cycle 2: Phase 1, 10 routines, 51 spans, 3750 bytes; c21b17e.
- Cycle 3: Phase 1, 5 routines, 5 spans, 128 bytes; this commit.

Cycles 1–3 added 17 routines, 16 new sources, 112 spans and 7958 bytes.

Strict mapped game code is 568624 / 1603072 bytes (35.47%). Cataloged-body overlap is 565928 / 1355508 (41.75%). Unique source coverage is 136880 / 328340 (41.69%).

The full queue has 14549 entries and 8398 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes. These counts do not prove provenance.

All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `a20f8fd2738aff49a18adc1f2134e7aefb0fe6f9e50ec4e471902695838557ac`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue the Phase 1 scan across gameplay subsystems; verify all copies and all raw direct-call encodings before enrollment.
2. COM_14.P +0x4F2E was excluded because it has an extra mapped entry at +0x4F32. Audit that entry and its callers before any retry.
3. Preserve COM_10 +0x95B6 and the four-word RAM-record test until their unmapped possible callers are classified. Preserve COM_53 +0x8D86 where the disjoint gap contains a mapped entry.
4. Run the requested final read-only BTL_nn.D loader and executable-volume audit after the last commit.
