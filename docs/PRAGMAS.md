# Pragmas and assembly exceptions

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

vasm is configured for documented assembly, but no compiler, pragma policy, or inline-assembly form has been configured.

Future entries must identify the exact source range, byte-level necessity, rejected readable alternatives, and verification result. This file does not pre-authorize pragmas or assembly.

The pilot uses explicit `.L` absolute operands, `.B`/`.W` branch widths, zero-displacement indexed forms, and `org $00FF002A` because those readable forms preserve the original encodings and runtime-relative branches. No instruction is represented as a raw opcode; only the reviewed 114 data bytes use data directives.
