# Status — 2026-12-10

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 and COM_42 renderer families, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- The baseline verified four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- The pilot and 6208 assembly units match their reference bytes. No assembly units were enrolled for Track D.
- The static gate verified 190,429,184 ISO bytes and 189,958,694 non-target bytes. ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2.
- **6209 total** accepted spans; total authored coverage is 470,490 bytes from 1198 source files. The latest cycle added 2 game routines, 12 spans and 168 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 15,290 entries, 7,658 closed identities and no active claims.
- Strict mapped game code is 1,603,072 bytes. The 470,376 matched code bytes are 29.34% of that map; typed pilot data is excluded from this ratio.
- The hash-bound resolver records 1,281 callback targets and 1,318 possible edges. It rejects 83 candidate edges and keeps all 43 scheduler sites unresolved.
- Track D records 191 distinct bodies across 828 instances: 36098 unique code bytes and 133366 mapped code bytes. Of these, 655 instances need provenance review; 173 are blocked by enrolled envelopes. The full queue was rebuilt.
- All six requested verification gates passed, including 210 tests. Runtime was not run.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Cycle 1 tests created and removed scratch files in Windows temporary storage outside the repo. Later tests use repo-local scratch.
- Runtime was not run. Supplier attribution is unverified.
- The four-word RAM-record test has mapped direct callers in all 43 copies. Eight copies also have 32 unmapped possible direct-call sites; resolve those sites before claiming complete caller coverage. Record and resource bounds remain unproven.
