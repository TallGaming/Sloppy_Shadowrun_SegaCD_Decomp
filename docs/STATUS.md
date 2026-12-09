# Status — 2026-12-09

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- The baseline verified four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- The pilot and 3112 assembly units match their reference bytes.
- The static gate verified 190,429,184 ISO bytes and 190,145,926 non-target bytes. ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2.
- **3113 total** accepted spans; total authored coverage is 283,258 bytes from 418 source files. No new ASM was enrolled.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 18,386 entries, 4,562 closed identities and no active claims.
- Strict mapped game code grew from 1,360,354 to 1,603,072 bytes, an increase of 242,718. The 283,144 matched code bytes are 17.66% of the mapped game code; typed pilot data is excluded from this ratio.
- The hash-bound resolver records 1,281 callback target identities and 1,318 possible edges. It rejects 83 candidate edges and keeps all 43 scheduler sites unresolved. Mapped game entry identities increased from 22,841 to 24,134.
- All six requested verification gates passed, including 194 tests. The queue was rebuilt in full.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Runtime was not run. Supplier attribution is unverified.
- The four-word RAM-record test has mapped direct callers in all 43 copies. Eight copies also have 32 unmapped possible direct-call sites; resolve those sites before claiming complete caller coverage. Record and resource bounds remain unproven.
