# Link and reinsertion status

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

No linker or link layout is configured or required for the flat in-file pilot. vlink is present only because the official multi-target archive bundles it; it is inactive.

Reinsertion is implemented without a linker: the fresh 734-byte flat binary replaces only `[0x73102A,0x731308)` in an ignored ISO copy. Static verification proves unchanged ISO9660 extents, all unrelated bytes, total length, 450-sector zero tail, and canonical whole-image hash. Runtime proof remains a separate gate.
