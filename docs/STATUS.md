# Status — 2026-12-11

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 7423 assembly units cover 7424 spans and 579680 bytes from 1347 sources. The Track E tooling change added no assembly spans.
- **7424 total** accepted spans; total authored coverage is 579680 bytes from 1347 source files.
- Strict mapped game code is 579566 / 1603072 bytes (36.15%). Cataloged-body overlap is 576870 / 1355508 (42.56%). Unique source coverage is 139308 / 328340 (42.43%).
- The full queue has 15255 entries and 8872 closed identities, with no active claims. Track C2 adds 1180 callback identities in 237 distinct bodies; 1178 are contiguous and two are disjoint. Ownership remains open.
- All six gates and 227 tests passed. Static ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt SHA-256 `dd71777efe64ac29f64801fd531b986c80a38646c535d49f902a188d7835a8a8`.
- A 40000-frame GX trace observed the SRUN_M to SRUN_A handoff in 2M mode. It did not observe a COM request or COM header copy. The mode at COM entry remains unproved.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. No in-file script producer has been proved. Unmapped and indirect writers remain unresolved.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
