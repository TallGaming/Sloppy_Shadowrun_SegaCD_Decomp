# Handoff — 2026-12-10

Marathon Cycle 8 of 16, Phase 2: 6 routines in 5 new sources, 12 spans and 1256 bytes. The pilot and 7109 assembly units cover 7110 spans and 575938 bytes from 1335 sources. Continue with Phase 2 after checking HEAD and the clean tree. Use this checkout and local reference paths; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

- Cycle 1: Phase 1, 2 routines, 56 spans, 4080 bytes; f9deee6.
- Cycle 2: Phase 1, 10 routines, 51 spans, 3750 bytes; c21b17e.
- Cycle 3: Phase 1, 5 routines, 5 spans, 128 bytes; 0cccf78.
- Cycle 4: Phase 1, 15 routines, 84 spans, 2970 bytes; 016077f.
- Cycle 5: Phase 1, 15 routines, 46 spans, 2360 bytes; 520361d.
- Cycle 6: Phase 1, 8 routines, 14 spans, 436 bytes; 8fcbde5.
- Cycle 7: Phase 1, 4 routines, 4 spans, 178 bytes; dcb195f.
- Cycle 8: Phase 2, 6 routines, 12 spans, 1256 bytes; this commit.

Cycles 1–8 added 65 routines, 63 new sources, 272 spans and 15158 bytes.

Strict mapped game code is 575824 / 1603072 bytes (35.92%). Cataloged-body overlap is 573128 / 1355508 (42.28%). Unique source coverage is 139168 / 328340 (42.39%).

The full queue has 14389 entries and 8558 closed identities, with no active claims. Track D has 422 unreviewed instances and 173 blocked by enrolled envelopes. These counts do not prove provenance.

All six gates and 211 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `ee757c159d0fc01b69768fb5bf2fd4797e354a48fdde5484384564550e73aa2e`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue the Phase 2 scan across gameplay subsystems; verify all copies and all raw direct-call encodings before enrollment.
2. COM_14.P +0x4F2E was excluded because it has an extra mapped entry at +0x4F32. Audit that entry and its callers before any retry.
3. Preserve COM_10 +0x95B6 and the four-word RAM-record test until their unmapped possible callers are classified. Preserve COM_53 +0x8D86 where the disjoint gap contains a mapped entry.
4. Run the requested final read-only BTL_nn.D loader and executable-volume audit after the last commit.
