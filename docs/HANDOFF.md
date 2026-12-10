# Handoff — 2026-12-10

Marathon Cycle 1 of 16, Phase 1: 2 sources, 56 spans and 4080 bytes. The pilot and 6893 assembly units cover 6894 spans and 564860 bytes from 1274 sources. Cycle 1 is this commit. Continue with Phase 1 after checking HEAD and the clean tree. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

Strict mapped game code is 564746 / 1603072 bytes (35.23%). Cataloged-body overlap is 562050 / 1355508 (41.46%). Unique source coverage is 136200 / 328340 (41.48%).

The full queue has 14605 entries and 8342 closed identities, with no active claims. Track D has 423 unreviewed instances and 173 blocked by enrolled envelopes. These counts do not prove provenance.

All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `9fcbf3533698c9ed734bea8f16d73b613bb0836a739312d19003dca2a2bbf5ab`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue the Phase 1 scan across gameplay subsystems; verify all copies and all raw direct-call encodings before enrollment.
2. COM_14.P +0x4F2E was excluded because it has an extra mapped entry at +0x4F32. Audit that entry and its callers before any retry.
3. Preserve COM_10 +0x95B6 and the four-word RAM-record test until their unmapped possible callers are classified. Preserve COM_53 +0x8D86 where the disjoint gap contains a mapped entry.
4. Run the requested final read-only BTL_nn.D loader and executable-volume audit after the last commit.
