# Handoff — 2026-12-10

Marathon checkpoint: Cycle 1 of 24, Phase 1. Continue with Cycle 2 after verifying the committed HEAD and a clean tree. Use this checkout and local paths only for reference inputs; never modify external files. Preserve both vendor modules, the locked VDP-transfer, renderer and COM_10 families, frame-transfer variants, allocators and mailboxes.

The pilot and 6311 assembly units cover 6312 spans and 515920 bytes from 1206 sources. The strict map covers 1603072 game-code bytes; 515806 matched bytes are 32.18%. Cataloged-body overlap is 513110 / 1355508 (37.85%). Unique source coverage is 126202 / 328340 (38.44%).

Cycle 1 added 8 routines, 103 spans and 45430 bytes. SRUN_A.P +0x5966 has three code ranges and two six-byte gaps; the static gate preserves both gaps. The full queue has 15187 entries and 7760 closed identities, with no active claims. Track D has 552 unreviewed instances and 173 blocked by enrolled envelopes. These counts are not provenance proof.

All six gates and 211 tests passed. The static gate reproduced the canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `3aa37fc061da704b1cc8583e1f45766f2d41d997869ea7bd99b25fd869f97fed`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning.

## Next priorities

1. Continue Phase 1, ranking clean complete Track D bodies by mapped bytes. Recheck caller coverage, provenance, blockers, protected signatures and all shared copies.
2. Review COM_42/53 +0x4F54 and +0xA95E/+0xAACE, COM_42 +0x476E, and COM_23 +0x9744/+0x4AB8. Skip any candidate that fails a gate.
3. Preserve the four-word RAM-record test until the 32 unmapped possible calls in eight copies are classified.
