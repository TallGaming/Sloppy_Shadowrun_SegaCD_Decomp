# Handoff — 2026-12-08

Active direction: **Assembly Matching + Integrated Code Mapping**. This clone is the single authoritative checkout. The 2026-12-02 N64-only pause is historical. Use ignored `config/local.paths.json` for the read-only reference, BIOS and backups. Ghidra is not configured.

The clone uses Python 3.12.16 in `.venv`, capstone 5.0.7 and pywinpty 3.1.2. The pinned headless BlastEm build requires Python 3.13.14. Doctor fails only its pinned Git Perl check: the locked absolute path is absent and the installed portable Git contains no Perl. Do not change the read-only backup directory.

The baseline verified 4 local files, 92,983 ISO sectors and 450 trailing zero sectors. The build matched the 734-byte pilot and 243 assembly spans. The static gate verified the 190,429,184-byte ISO and SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Coverage is 244 spans / 24,620 bytes across 241 source files; three new shared sources cover six spans / 376 bytes. The map, census and queue checks passed, and the full test suite passed 179 tests. No runtime gate was executed.

The map binds raw source hashes. Stage-f mapping uses recorded, lock-bound historical BIOS vectors and does not open or reverify the BIOS. With user approval, 32 source-hash bindings were updated for LF checkout bytes: 21 formerly expected CRLF; 11 expected LF with a final CRLF. No ASM content or mapped ranges changed. `.gitattributes` records hash-bound checkout endings.

## Next priorities

1. Permanently preserve `MSCDM.BIN` and `MSCDS.BIN` as mapped canonical bytes; never author, enroll or decompile them. Shared game-authored `SRUN_*`/`COM*` bodies are eligible after complete CFG and non-vendor provenance checks. Use one named, commented source per body and verify each enrolled span and the whole ISO.
2. Review eligible queue entries and resolve function boundaries and ownership. Update the strict M68000 map with new evidence.
3. Resolve the missing pinned Git Perl for disassembler qualification. Install Python 3.13.14 only if the pinned headless BlastEm build is needed.
