# Status — 2026-12-09

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, transfer_vdp_data, the blocked COM_50 renderer family, locked COM_10 families, preserved frame-transfer variants, and generic allocators and mailboxes. The strict M68000 map remains partial.

## Verified on this workstation

- Python 3.12.16, capstone 5.0.7 and pywinpty 3.1.2. Doctor verified the reference inputs and BIOS; pinned Git Perl is missing.
- The baseline verified four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance is unresolved.
- The pilot and 2194 assembly units match their reference bytes.
- The static gate verified 190,429,184 ISO bytes and 190,204,062 non-target bytes. ISO SHA-256: ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Initial gate receipt SHA-256: ca56a19843baac872fb5250b014660d35d9e124ec00657383e1c4e786e92ca5b.
- **2195 total** accepted spans; total authored coverage is 225,122 bytes from 307 source files. The latest seven sources add 220 spans and 9,044 bytes.
- The census records 21,479 cataloged entries and 3,320 exact-body groups. The game-authored denominator remains unknown. The full-rebuilt queue has 19,304 entries, 3,644 closed identities and no active claims.
- All six requested verification gates passed, including 184 tests.

## Warnings and open work

- Python differs from the 3.13.14 headless-build pin. Missing Git Perl does not invalidate the static gate.
- Runtime was not run. Supplier attribution is unverified.
- All 220 new spans have complete single-entry decoded CFGs, mapped direct callers, no vendor hits, no earlier manifest overlaps and no unresolved target blockers. Record, list, panel and grid bounds remain unproven.
