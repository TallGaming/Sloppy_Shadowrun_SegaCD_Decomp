# Pragmas and assembly exceptions

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

vasm is configured for documented assembly, but no compiler, pragma policy, or inline-assembly form has been configured.

Future entries must identify the exact source range, byte-level necessity, rejected readable alternatives, and verification result. This file does not pre-authorize pragmas or assembly.

The pilot uses explicit `.L` absolute operands, `.B`/`.W` branch widths, zero-displacement indexed forms, and `org $00FF002A` because those readable forms preserve the original encodings and runtime-relative branches. No instruction is represented as a raw opcode; only the reviewed 114 data bytes use data directives.

## Shared continuation and row setup encodings — 2026-12-08

`SRUN_A.P [0x8CE8,0x8CFE)` and `SRUN_M.PRG [0x7122,0x7138)` require single-register `movem.l (a7)+,d0`: `4cdf0001`. A readable `move.l (a7)+,d0` assembles to `201f` and cannot match. Pinned vasm with `-no-opt` keeps MOVEM; no extra directive or raw opcode is required. The helper call uses `bsr.w entry+$16` (`6100000c`), preserving the displacement at either overlay address. Both 22-byte outputs match their canonical spans.

`SRUN_A.P [0x9C84,0x9CEA)` and `SRUN_M.PRG [0x80BE,0x8124)` require absolute-long `$FFCF54.l`; a shortened absolute operand changes the instruction encoding. The 102-byte outputs match both spans.

## Register bit-clear instruction with vasm

For a register-direct `bclr`, vasm 1.9a rejects the `.b` suffix. Use the unsuffixed form, such as `bclr d7,d2`. The assembled instruction matches the canonical register-bit encoding.
