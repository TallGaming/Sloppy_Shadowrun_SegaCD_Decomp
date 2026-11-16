# Stuck and unresolved

| Item | State | Evidence needed | Next safe action |
|---|---|---|---|
| `MSCDM.BIN` provenance | 72 note values match a reported cross-title table after endian conversion; no shared code or supplier proven | Attributable code bytes, original source, or independently identified driver boundaries | Preserve module and avoid attribution from common numeric data |
| `MSCDS.BIN` provenance | Suspected vendor, supplier unknown; no 24-byte-or-longer exact match in the configured Japanese BIOS | Attributable source/code match or cross-title evidence | Targeted comparison/tracing only; preserve bytes |
| Original toolchain | Unknown | Compiler/assembler signatures or build artifacts | Keep current matching vasm distinct from any provenance claim |
| Raw-disc provenance | Unresolved | Authoritative dump-chain evidence | Keep supplied files canonical; do not overclaim |
| Embedded runtime/vendor ranges | Adjacent helper is shared by 33 executable candidates but has no 24-byte match in the configured Japanese BIOS; supplier and larger library boundary remain unresolved | Cross-title byte identity or authoritative source to distinguish Sega, Compile, or other supplier; broader bounded comparisons | Preserve shared helper and suspected vendor bytes; within-disc reuse alone is not supplier proof |
| BlastEm BIOS RET scheduling | Natural BlastEm run retains RET; reset MMIO caused false progress. Alternate Genesis Plus GX verified game boot and pilot execution | BlastEm cause remains unknown; GX proof does not explain its scheduling | Preserve the GX proof; never use the reset-time wrap artifact to force progress |
