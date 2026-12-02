# Public handoff and publication audit — 2026-12-02

## User direction

Publish the maintained assembly, documentation, tools, tests, and research
metadata to `TallGaming/Sloppy_Shadowrun_SegaCD_Decomp` so another contributor can
continue assembly matching. Explain the actual catalog scope and the difference
between repeated game-engine code and confirmed cross-title vendor modules.
This is a publication task, not a new matching or recompilation pass.

The accepted source checkpoint is `6a64d18cf5c49ab176d2e176d416c4c301d991f0`.
Its 238 units / 24,244 bytes and manifest ranges are unchanged by publication.
The README replaces an outdated 206-unit summary. New contributors should use
[ASM_HANDOFF.md](ASM_HANDOFF.md); the local N64 mapping history remains preserved.

## Included

- All 238 maintained `.asm` sources (237 units and the pilot).
- Build, reinsertion, verification, queue, discovery, census, mapping, and
  runtime-observation tools, tests, and the maintained headless-debugger patch.
- The source manifest, file/hash inventory, function/XREF catalogs, candidate
  queue, queue journal/state, dated logs, and compact historical receipts.
- The partial code/data/entry map, selected instruction evidence, positive
  trace metadata, vendor residency metadata, and per-image PC exports.
- Documentation, setup/lock files, this publication record, and rights notices.
- The upstream GPL license text accompanying the maintained BlastEm patch,
  copied verbatim from its hash-verified source archive.

Hash lists, filenames, addresses, structural metadata, and selected instruction
excerpts support verification and research. They are not original disc tracks,
complete extracted executable modules, or raw memory captures. Source matching
does not make the underlying game public domain.

## Excluded

Original game disc tracks/CUE, extracted executables (including vendor modules),
BIOS images, game art/audio/text assets, rebuilt discs, binary patches carrying
the game, emulator/dependency binaries, full dependency source trees, raw
RAM/VRAM dumps, screenshots, save states, local-path configuration, credentials,
and backup bundles. These are not added to Git or uploaded as release assets.
Dependencies are fetched separately under their upstream licenses. No blanket
license is newly assigned to game-derived material; see [NOTICE.md](../NOTICE.md).

## History review

The HEAD ancestry of the accepted checkpoint was audited before publication:

| Item | Result |
|---|---:|
| Reachable commits | 644 |
| Historical paths / tracked files at checkpoint | 614 / 614 |
| Distinct historical blobs reviewed | 5,677 |
| Decoded historical blob bytes scanned | 3,163,217,964 |
| Binary blobs detected | 0 |
| Excluded media/build/credential paths detected | 0 |
| High-confidence credential-pattern detections | 0 |

The scan inspected all HEAD-reachable blobs for NUL-containing binary data,
private-key headers, common provider token formats, and credential-bearing
URLs. Historical paths were checked for original-media, extracted-output,
dependency, local-configuration, and private-key filenames. Current JSON fields
and assembly inclusion directives were also reviewed for full input-file
payloads. This is a bounded automated/manual review, not a guarantee about every
secret format or a legal determination about all reverse-engineering uses.

Only the reviewed publication branch and its ancestry are intended for push.
Do not use `--mirror`, `--all`, or indiscriminate tag pushes: local backup/shared
refs are not part of the public handoff. Retaining the reviewed ancestry keeps
historical receipt source/manifest revisions available without rewriting them.
The original 614 tracked files are carried forward without dropping evidence;
publication changes only documentation, the documentation index, and ignore
rules, plus the new handoff/notice files and the patch's upstream GPL text.

## Reproduction and limits

The source checkpoint passed 169 tests, full doctor, explicit static ISO gate,
and deterministic map/export checks. The publication checkpoint repeats those
checks. The data-track hash is
`ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`.
No new runtime/emulator session or assembly claim is part of this publication.
The final Git commit and check results identify the publication snapshot; local
verified full-history bundles remain private backups.

Reproduction needs user-supplied local originals and configured tools. Compact
historical receipts do not include unpublished raw capture files. A public
clone can inspect source and check committed historical receipts; it cannot
rerun game-dependent checks without the required inputs. Mapping remains
partial and no complete recompiler recipe, N64 memory fit, or finished port is
claimed.

## Verified publication checks

The prepared public tree passed full doctor (169 tests), a separate static
whole-ISO gate, deterministic code-map/export checking, candidate-queue and
census checks, and all six committed historical receipts. The census still
reports `RECONCILIATION_REQUIRED` / unknown game-authored denominator; that is
an explicit research limit, not a failed byte-identity gate. All new local
Markdown link targets and documentation index rows were checked. Protected
assembly, manifest ranges, and matching queue/journal are unchanged from the
accepted checkpoint. The upstream GPL text was verified against its pinned
archive. Final clean-tree and unique-bundle checks follow the commit.
