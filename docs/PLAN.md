# Plan and accepted decisions

## First milestone

On native Windows: inventory the fixed reference; reconstruct a meaningful game-specific assembly pilot; prove exact component bytes; reinsert without changing any unrelated byte; prove whole-ISO identity; then boot with a user-supplied Japanese BIOS and demonstrate pilot execution.

## Accepted decisions

- The supplied ISO, two WAVs, and CUE are fixed canonical inputs. Raw-disc provenance remains unresolved.
- Preserve MODE1/2048 geometry and the 450 trailing zero sectors.
- Use `SRUN_A.P [0x2A,0x308)` as the reviewed 734-byte code-plus-data pilot, subject to runtime-semantic and vendor-boundary confirmation.
- Reject `MSCDS.BIN` as the pilot; preserve it as suspected vendor code.
- Identify and preserve all Sega, Compile, and third-party libraries, including embedded ranges. Do not reconstruct vendor code.
- Prefer human-readable, well-commented authored C later where feasible. Use assembly where exact matching requires it and explain awkward forms.
- Use the continuous function-matching procedure, model ladder and review process in [definitions.md](definitions.md). The pilot gates below record the foundational milestone.

## Staged gates

1. Reference: manifest validates every supplied file and geometry.
2. Inventory: every filesystem component is reproducibly mapped; provenance labels distinguish confirmed/suspected/unknown.
3. Pilot source — VERIFIED: every pilot byte has a readable source/data representation and documented bounded interface.
4. Component — VERIFIED: rebuilt pilot is byte-identical to the canonical slice.
5. Reinsertion — VERIFIED STATICALLY: output size/layout are unchanged; pilot location matches; unrelated bytes match.
6. Full image — VERIFIED: entire ISO SHA-256 equals the canonical ISO.
7. Runtime — VERIFIED: the rebuilt disc boots with the Japanese BIOS and its exact loaded pilot executes in the pinned headless GX core.

Gates 1–6 pass for the canonical inputs and ignored rebuilt disc set. Gate 2's file-level inventory is complete, while embedded vendor/runtime boundaries remain explicitly unresolved. Gate 7 passes the integrated full gate. This milestone does not resolve the embedded vendor/runtime audit or prove broader gameplay semantics.
