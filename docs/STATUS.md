# Status — 2026-12-08

The active direction is **Assembly Matching + Integrated Code Mapping**. This repository is the single authoritative checkout. The 2026-12-02 N64-only pause is historical. Use [AGENTS.md](../AGENTS.md) for the document index and current preservation rules.

## Verified on this workstation

- Python 3.12.16 virtual environment; capstone 5.0.7 and pywinpty 3.1.2. The source, emulator and GX core copies match their pinned hashes.
- `tools.baseline verify`: `BASELINE VERIFIED`; four files, 92,983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- `tools.baseline extract`: `EXTRACTION VERIFIED files=1211 file_bytes=188371384`.
- `tools.baseline build-pilot`: the 734-byte pilot and all 243 assembly spans match their canonical bytes.
- `tools.baseline gate --static`: `STATIC WHOLE-DISC GATE VERIFIED iso_bytes=190429184 non_target=190404564 sha256=ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. It verifies the filesystem, padding, system area and 450-sector tail.
- The stage-f code-map, census and queue checks passed. `unittest discover -s tests -q`: 179 tests, OK.
- **244 total** accepted spans; total authored coverage is 24,620 bytes. They use 241 source files; three shared sources cover six spans (376 bytes). The strict map remains partial. Prior census: 21,479 function records and 3,320 exact-body groups; these are not a confirmed game-authored denominator.

The current receipt is `build/disc/static/gate_receipt.json`, in ignored build output. Stage-f map generation uses locked historical BIOS-vector metadata and does not read or reverify a BIOS file. With user approval, 32 source-hash bindings now use LF checkout bytes: 21 formerly expected CRLF and 11 expected LF with a final CRLF. ASM content and mapped ranges were not changed. `.gitattributes` records hash-bound checkout line endings.

## Warnings and open work

- Doctor: `RESULT: NOT READY - 6 passed, 2 warned, 1 failed`. Python 3.12.16 differs from the headless-build pin 3.13.14; the working tree contains the requested changes; pinned Git Perl is absent.
- The locked Perl path points to a different workstation. The installed portable Git has no `usr/bin/perl.exe`. The disassembler qualification therefore remains blocked; static build and gate do not require it.
- No runtime gate was run on this workstation. Historical runtime receipts are separate evidence and do not verify this current static receipt.
- The previous queue checkpoint reports 1,721 closed identities and 19,891 open Tier 3 candidates, with no ready Tier 1 or Tier 2 candidates. These are historical queue measurements, not a game-function denominator.
- Permanently preserve `MSCDM.BIN` and `MSCDS.BIN` as mapped canonical bytes; never author, enroll or decompile them. Shared game-authored `SRUN_*`/`COM*` bodies are eligible after complete CFG and non-vendor provenance checks. Use one named, commented ASM source per body; verify each enrolled span and the whole ISO. Root completeness and ownership remain open.
