# Binary layout

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

## Reference geometry

- Data track: MODE1/2048, 92,983 sectors, 190,429,184 bytes.
- ISO9660 declared volume: 92,533 sectors.
- Preservation tail: 450 zero sectors.
- System/boot area: bytes `0x0000–0x8000`, preserved whole; mixed bootstrap/security provenance remains unknown.
- Volume descriptors: LBAs 16–17; little/big path-table sectors: LBAs 18/19, 10 declared bytes plus 2,038 bytes sector padding each.
- Root directory: LBA 20, 55,296 bytes / 27 sectors; 1,211 regular records plus dot records and 27 checked zero-padding regions.
- File extents occupy the remainder of the declared volume with no unallocated sector gaps; exact file ends contain 1,039,944 aggregate bytes of sector padding.
- The 450-sector tail begins at the declared-volume end and is outside ISO9660 file extents.

Runtime addresses such as `$FF0000` are evidence about loaded execution and are not disk offsets. Inventory offsets are always derived from LBA and exact file-relative positions.

Main-CPU overlay address mapping: executable overlay files with the copy/relocation header are analyzed at runtime base `$FF0000`. The queue converts absolute `$FFxxxx` calls back to file offsets by subtracting that base; for example, `JSR $FF9004` reaches file offset `+0x9004`. This is static address mapping, not a separate BIOS entry.


## Reviewed pilot

`SRUN_A.P` is at LBA 3682. Pilot `[0x2A,0x308)` maps to disc bytes `[0x73102A,0x731308)`.

| File span | Kind |
|---|---|
| `0x02A–0x192` | reachable controller code |
| `0x192–0x1AE` | seven relocated pointers |
| `0x1AE–0x1FE` | seven variable-length word-ID arrays |
| `0x1FE–0x254` | state-handler code |
| `0x254–0x25A` | three-word table |
| `0x25A–0x2AE` | state-handler code |
| `0x2AE–0x2C0` | internally called clear routine |
| `0x2C0–0x308` | transition-handler code |

`0x308` begins a separate generic copy helper and is excluded.

The authored controller uses a multi-state dispatch, mutable overlay globals, a relocated seven-pointer table, and embedded variable-length ID lists. That bounded structure supports treating this range as a game-controller candidate rather than the adjacent generic helper. It does not prove Sega/Compile/third-party authorship, and runtime gameplay semantics remain unverified.

## Adjacent shared helper - bounded audit

`SRUN_A.P [0x308,0x32c)` decodes as one 36-byte 68000 routine: it saves D0/A1/A2, copies 32 longwords from `$200000` to `$FFC352`, clears the word at `$FFC352`, restores registers, and returns. The exact byte string occurs at the offsets recorded in `build/scratch/vendor-audit/receipt.json` in 33 other inventoried executable candidates. A filtered normal-boot trace captured the pilot call-site and helper entry in sequence. The supplier and any larger library boundary are unknown; retain these bytes and do not infer that all embedded libraries have been identified.

The [Sega Mega-CD software manual](https://segaretro.org/images/archive/6/6f/20190509144929%21Mega-CD_Software_Development_Manual.pdf), section 2 main CPU mapping, identifies address `$200000` as the Word RAM window under its documented 1M/2M memory modes. This supports interpreting the shared helper's 128-byte input as read from Word RAM; it does not establish who authored the routine or its larger provenance.

## Shared MSCDM routine - bounded static interface

`MSCDM.BIN [0x98E,0xA36)` corresponds exactly to Robo Aleste `MAINSYS. [0x3A1A,0x3AC2)`. In each file a `BSR.W` at `0xEE` / `0x319A` resolves to the respective start after an identical D7-bit gate. Static control flow from the start covers 57 decoded instructions, with all 12 conditional branch targets inside the range and six returns. Relative to caller-supplied A0, the routine reads words at `+0x16` and `+0x1C`, reads bytes at `+0x0E` and `+0x20`, and writes only the word at `+0x16`; D0-D4 and flags may be clobbered. This static interface is neither a runtime execution claim nor proof of a larger library boundary or supplier.
