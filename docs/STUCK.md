# Stuck and unresolved

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

| Item | State | Evidence needed | Next safe action |
|---|---|---|---|
| `MSCDM.BIN` provenance | A complete 168-byte routine and corresponding gated call sites match Robo Aleste; a 27-byte numeric run matches Final Fight CD, but supplier and whole-module origin remain unknown | Attributable original source or independently established driver provenance and boundaries | Preserve entire module; cross-title reuse does not prove supplier |
| `MSCDS.BIN` provenance | Exact cross-title runs include a 120-byte decoded sample and a 444-byte suffix match in Robo Aleste; supplier unknown | Attributable source or independently established driver provenance and boundaries | Preserve entire module; do not infer supplier from reuse alone |
| `COM_10.P [0x102,0x122)` ownership | 32-byte handler is called from +0x30; its exact bytes recur at +0x102 in 30 COM overlays and its full seven-instruction mnemonic/size template appears 40 times in COM overlays. It is absent from SRUN_A/M/S/X. Hash `2cd3d5a0f7b9d04385ca9c10cc05a934b580e1524dc58b77b65f7800fda05c90`. Read-only Luna audit, 2026-11-28. | Independent source/library attribution or distinguishing interface evidence | Keep the range out of game-authored matches; inspect broader COM overlay provenance and preserve bytes. Shared bytes alone establish reuse, not supplier. |
| Original toolchain | Unknown | Compiler/assembler signatures or build artifacts | Keep current matching vasm distinct from any provenance claim |
| Raw-disc provenance | Unresolved | Authoritative dump-chain evidence | Keep supplied files canonical; do not overclaim |
| Embedded runtime/vendor ranges | Helper has no 24-byte match in the tested BIOS or Robo Aleste, Shining Force, Final Fight, and After Burner III data tracks; supplier and larger boundary remain unresolved | Cross-title byte identity or authoritative source to distinguish Sega, Compile, or other supplier; broader bounded comparisons | Preserve shared helper and suspected vendor bytes; within-disc reuse alone is not supplier proof |
| BlastEm BIOS RET scheduling | Natural BlastEm run retains RET; reset MMIO caused false progress. Alternate Genesis Plus GX verified game boot and pilot execution | BlastEm cause remains unknown; GX proof does not explain its scheduling | Preserve the GX proof; never use the reset-time wrap artifact to force progress |
