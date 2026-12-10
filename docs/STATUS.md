# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 and COM_42 renderer families, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- The baseline verified four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- The pilot and 5544 assembly units match their reference bytes.
- The static gate verified 190,429,184 ISO bytes and 190,008,358 non-target bytes. ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2.
- **5545 total** accepted spans; total authored coverage is 420,826 bytes from 693 source files. The latest cycle added 15 unique routines, 15 spans and 4,770 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 15,954 entries, 6,994 closed identities and no active claims.
- Strict mapped game code is 1,603,072 bytes. The 420,712 matched code bytes are 26.24% of that map; typed pilot data is excluded from this ratio.
- The hash-bound resolver records 1,281 callback targets and 1,318 possible edges. It rejects 83 candidate edges and keeps all 43 scheduler sites unresolved.
- All six requested verification gates passed, including 194 tests. The queue was rebuilt in full.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Cycle 1 tests created and removed scratch files in Windows temporary storage outside the repo. Later tests use repo-local scratch.
- Runtime was not run. Supplier attribution is unverified.
- The four-word RAM-record test has mapped direct callers in all 43 copies. Eight copies also have 32 unmapped possible direct-call sites; resolve those sites before claiming complete caller coverage. Record and resource bounds remain unproven.
