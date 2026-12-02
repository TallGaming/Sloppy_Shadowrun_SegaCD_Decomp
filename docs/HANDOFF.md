# Handoff — code mapping, 2026-12-02

Public assembly continuation is documented in [ASM_HANDOFF.md](ASM_HANDOFF.md);
[README](../README.md) explains exact-distinct versus overlay-instance scope.
The local mapping priorities below remain separate from that contribution track.

Assembly matching and matching claims are paused. Native N64 static recompilation is the active direction. The 238 exact matches / 24,244 bytes remain frozen.

The requested baseline is reproduced exactly. The current map has 73,213 distinct known-runtime instruction keys after discovery, 733,948 unknown program bytes (see generated brief for authoritative counts), vendor file-offset maps and per-image explicit PC exports. This is a partial map with explicit UNRESOLVED reasons, not a complete recipe or N64 memory-fit qualification.

## Next three priorities

1. Trace/bound the 1,495 indirect sites and nine unresolved direct targets; use each site’s stored slice, reason and retry trigger. Resume stores and caller record producers need image-attributed control-flow evidence.
2. Establish vendor execution CPU/load bases and IP/SP/BIOS loader/vector mappings. MSCDM residency at Sub PRG-RAM 0x5D000 does not establish an execution base.
3. Type residual ranges and support the remaining catalog roots using typed resource producers and broader positive GX captures. Keep unsupported/unobserved distinctions; export only verified address coordinates.

At most two Ares/GX instances for this chat; none launched during this pass. Full evidence: [brief](CODE_MAP_BRIEF.md), [ledger](code-map-2026-12-02.md), [map](../reference/code_map.json).
