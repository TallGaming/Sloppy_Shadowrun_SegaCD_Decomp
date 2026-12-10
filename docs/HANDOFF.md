# Handoff — 2026-12-10

Marathon Cycle 2 of 16, Phase 1: 10 routines in 9 new sources, 51 spans and 3750 bytes. The pilot and 6944 assembly units cover 6945 spans and 568610 bytes from 1283 sources. Continue with Phase 1 after checking HEAD and the clean tree. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

- Cycle 1: Phase 1, 2 routines, 56 spans, 4080 bytes; f9deee6.
- Cycle 2: Phase 1, 10 routines, 51 spans, 3750 bytes; this commit.

Cycles 1–2 added 12 routines, 11 new sources, 107 spans and 7830 bytes.

Strict mapped game code is 568496 / 1603072 bytes (35.46%). Cataloged-body overlap is 565800 / 1355508 (41.74%). Unique source coverage is 136752 / 328340 (41.65%).

The full queue has 14554 entries and 8393 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes. These counts do not prove provenance.

All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `6063b881a1f668a575f37277104a625cfe140cc48b936acf969bbe4dab8b3a4b`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue the Phase 1 scan across gameplay subsystems; verify all copies and all raw direct-call encodings before enrollment.
2. COM_14.P +0x4F2E was excluded because it has an extra mapped entry at +0x4F32. Audit that entry and its callers before any retry.
3. Preserve COM_10 +0x95B6 and the four-word RAM-record test until their unmapped possible callers are classified. Preserve COM_53 +0x8D86 where the disjoint gap contains a mapped entry.
4. Run the requested final read-only BTL_nn.D loader and executable-volume audit after the last commit.
