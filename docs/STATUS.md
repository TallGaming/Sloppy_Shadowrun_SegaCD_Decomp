# Status — 2026-12-09

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- The baseline verified four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- The pilot and 2849 assembly units match their reference bytes.
- The static gate verified 190,429,184 ISO bytes and 190,165,100 non-target bytes. ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Initial gate receipt SHA-256: caee7f889dad6d53bfc71d64215ceb235235cd9f6ee218487d58531689f25298.
- **2850 total** accepted spans; total authored coverage is 264,084 bytes from 355 source files. The latest eight sources add 65 spans and 4,434 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 18,649 entries, 4,299 closed identities and no active claims.
- All six requested verification gates passed, including 186 tests. Queue closure checks the manifest and verified receipt before the queue rebuild.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Runtime was not run. Supplier attribution is unverified.
- All 65 new spans have complete decoded CFGs and consistent mapped entry sets, mapped direct callers, no vendor hits, no earlier manifest overlaps and no unresolved target blockers. Record, grid and output-buffer bounds remain unproven.
