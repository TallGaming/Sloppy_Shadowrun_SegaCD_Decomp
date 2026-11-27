# Build-flag evidence

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

## VERIFIED assembler selection

The selected flat-binary flags are `-Fbin -m68000 -no-opt`. A 34-byte fixture at `org $1000` independently checks short and word branches, PC-relative access including zero displacement, absolute word and long operands, and the reversed predecrement MOVEM mask. Its expected-byte SHA-256 is `5544f1918dfe067f3fed638025047841d15c06a33bcb26657e665d67bf9d5492`.

vasm emitted exactly 34 bytes with no `$1000` leading padding. A deliberately wrong expected byte was rejected. scdtools `-vasm` output from explicit instruction addresses reassembled byte-identically with the same vasm flags. The generated evidence and stderr are ignored under `build/tool-qualification/`; `tools/qualify_tools.py` is the reproducible check.

The same flags build the maintained controller source at `org $00FF002A` to exactly 734 compact bytes without leading padding. Explicit absolute and branch widths preserve the canonical encodings; the output matches the canonical slice SHA-256 and contains no literal instruction-opcode fallback.

No linker is required for this flat in-file pilot. No compiler, compiler optimization, memory model, ABI, or pragma has been selected.
