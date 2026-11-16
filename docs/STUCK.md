# Stuck and unresolved

| Item | State | Evidence needed | Next safe action |
|---|---|---|---|
| `MSCDS.BIN` provenance | Suspected vendor, supplier unknown | Exact source/binary match or cross-title evidence | Targeted comparison/tracing only; preserve bytes |
| Original toolchain | Unknown | Compiler/assembler signatures or build artifacts | Keep current matching vasm distinct from any provenance claim |
| Raw-disc provenance | Unresolved | Authoritative dump-chain evidence | Keep supplied files canonical; do not overclaim |
| Embedded runtime/vendor ranges | Unresolved in PRGs/overlays | Cross-title byte identity, authoritative source, or targeted trace | Preserve candidate bytes until bounded; file labels are not byte-level provenance |
| BlastEm BIOS RET scheduling | Natural BlastEm run retains RET; reset MMIO caused false progress. Alternate Genesis Plus GX verified game boot and pilot execution | BlastEm cause remains unknown; GX proof does not explain its scheduling | Preserve the GX proof; never use the reset-time wrap artifact to force progress |
