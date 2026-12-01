# Candidate discovery beyond direct calls

`python -m tools.build_function_queue` builds the direct-call inventory and
then runs `tools.queue_discovery.augment_to_fixed_point`. Use
`python -m tools.build_function_queue --check` to reproduce the saved result
from the canonical ISO, inventory, manifest and reviewed ledger boundaries.
`python -m tools.queue_discovery --check` checks an already enriched queue.
The current counts and gates are in [STATUS.md](STATUS.md).

## Address tables

Scan both even longword alignments in all four core executables and all
`COM_*.P` overlays. Main-CPU files require the verified copy header mapping
them to `$00FF0000`; pointer values must lie in `$00FF0000..$00FFFFFF` and
resolve inside the actual file. `SRUN_S.PRG` uses the independently established
Sub Program-RAM base `$00010000`, with pointers below `$00014000`. Odd and
out-of-image targets are rejected.

A conservative run needs at least four pointers and four distinct targets.
At least half of its distinct targets, and at least four, must have complete
decoded CFG extents and complete instruction signatures. Only valid targets
are promoted. Each entry retains table bounds, slot index and provisional
target extent. A plausible address run can still contain data pointers; this
is candidate evidence requiring manual confirmation of its consumer.

Enrolled ranges and canonical hash-verified screened spans are excluded.
Suspected vendor modules are never discovery inputs; they remain part of the
46-file comparison corpus used for uniqueness and shared-template detection.

## Indexed JMP/JSR tables

Inspect instruction starts reached from file roots and discovered entries.
For a direct PC-indexed or address-register-indexed JMP/JSR, recover a table
only from a contiguous local ANDI mask and index scaling, with an established
PC base or LEA base. Require fixed-width, complete BRA/JMP instruction slots
whose destinations stay inside the file and outside the slots. An independent
entry or branch that bypasses the mask invalidates the bound. Missing bounds,
unknown writes, offset-table encodings and unsupported layouts remain
explicitly unresolved; neighboring bytes are never guessed as destinations.

The checked corpus has no qualifying direct indexed JMP/JSR instruction site.
Its observed indirect consumers instead use indexed MOVEA to fetch an
absolute pointer and then JMP through an address register. Those targets are
harvested by the address-table scan above. For example:

| Table in SRUN_A.P | Consumer evidence | Accepted handlers in this task |
|---|---|---|
| `[0x4F82,0x4FDE)` | `+0x1F8C/+0x1F9A` scale D0; indexed MOVEA loads A2; JMP (A2). The second path fetches a longword script operand. | `+0x5DC6`, `+0x60A8`, `+0x60D4` |
| `[0x5008,0x5028)` | `+0x5000` scales D0; `+0x5002` loads A1 from the PC-indexed table; `+0x5006` JMPs through A1. | `+0x55F6` |

## Unclaimed core-code gaps

For `SRUN_A.P`, `SRUN_M.PRG`, `SRUN_S.PRG` and `SRUN_X.P`, subtract enrolled
ranges, verified screened ranges, qualified pointer-table bytes and complete
queued CFG extents. Discovery v6 applies three mandatory filters to every new
code-gap candidate:

1. Capstone must decode at least three consecutive valid instructions through
   the candidate span, and the final instruction must be an unambiguous
   `RTS`, `RTE` or `JMP` exit. A complete CFG or plausible first instruction
   alone is insufficient.
2. The entry must have explicit incoming-reference evidence: a direct-call
   XREF whose instruction and in-file destination were decoded and validated,
   or a target from a validated function-pointer/jump table.
3. The candidate span must not overlap any existing Ghidra function body
   range, including disjoint body blocks.

These filters deliberately suppress unrooted linear decodes, internal branch
blocks and operand starts. The scan currently retains 9 code-gap candidates;
each still requires manual boundary and ownership review.

The gap scan also checks aligned BSR/JSR encodings within uncovered intervals.
The scanner accepts a call root only after Capstone decodes the instruction at
that address to the same even, in-file destination; repeated aligned call
sites are required before the scanner treats an otherwise-unmapped target as
an incoming XREF. A complete CFG may exit by tail-branching to another
independently established entry, including a preserved helper, but the v6
linear decode must itself finish on an allowed exit. Conditional-branch
targets remain excluded unless independently rooted. A BLOCKED record
explicitly saying its candidate is not a complete function does not screen
those bytes from a possible enclosing CFG.

When a validated schema-2 Ghidra function/XREF catalog is present, every exact
disjoint body range suppresses an overlapping code-gap candidate, even when
the candidate has an independent call or table root. This prevents
switch-case blocks such as SRUN_A.P +0x6A0C, +0x6B76, and the body block at
+0x6F2A from being ranked as separate routines. The scanner records the
current gap filters as v6 (queue discovery algorithm version 11).


Gap candidates are hypotheses, not established entries. Aligned call-shaped
bytes can still occur in data, and linear decoding can land on an interior
instruction. Verify call-site instructions, the entry, both branch paths, the
true terminator and surrounding data boundary before authoring. These
heuristics do not claim to find every small routine, every table encoding or
all code.

## Ranking and acceptance

Run queue dedup reconciliation and preview before selecting work. Exact
aliases close only against direct canonical PARTIAL/BLOCKED anchors with
complete CFG extents; no near-match or operand-variant skips. New candidate
kinds participate in the existing exact-byte and aligned mnemonic/size
signature ranking across all 46 hash-verified executable-bearing files.
Tier 1 and Tier 2 sort ahead of Tier 3. Incomplete extents have no candidate
hash/signature and remain Tier 3.

Uniqueness and CFG validity do not establish ownership. The accepted handlers
are classified as game-specific by inference from their local table consumer,
record/script data path, distinct state writes and full-corpus uniqueness.
External ownership symbols are unavailable; shared helper bodies and all
unrelated bytes remain preserved. No new handler has runtime execution proof.

Regression coverage is in `tests/test_queue_discovery.py` and
`tests/test_queue_pipeline.py`: address mappings, invalid targets, enrollment
exclusion, gap/table separation, bounded JMP/JSR slots, bypassed or missing
bounds, invalid slot encodings, uniqueness order, authorized worker identity
and final integrated gate receipts. See [definitions.md](definitions.md) for
matching acceptance and the task-scoped model exception.

The [2026-11-29 static audit](../reference/static-checkpoints/indirect-handlers-2026-11-29/evidence.json) records the completed four-handler checkpoint and clean doctor result against committed source revision `048a49a`. Its companion `gate.json` is static evidence only.

## Ghidra headless functions and XREFs

Set `ghidra_install` in ignored `config/local.paths.json` to the Ghidra
installation directory. For a WSL installation, also set
`ghidra_wsl_distribution` (for example, `Ubuntu`). The wrapper accepts either
the installation directory or the `analyzeHeadless` launcher path.

Run `python -m tools.ghidra_discover` to analyze the 44 hash-verified game
executables from `extracted/full/files/`. It excludes `MSCDM.BIN` and
`MSCDS.BIN`, imports main-CPU overlays at `$00FF0000` with code seeded at
file offset `0x2A`, and imports `SRUN_S.PRG` at `$00010000` with its file root
as the seed. Ghidra uses processor `68000:BE:32:default`, `BinaryLoader`, and
read-only headless projects. Per-binary function/XREF JSON, logs, and any
temporary project files stay under ignored `build/scratch/ghidra/`.

Import a completed run into the reproducible candidate catalog with
`python -m tools.queue ghidra-import --report-dir <run>/reports`. The import
verifies each report's input hash, base address, and file bounds, then stores
the normalized metadata in `reference/ghidra_function_discovery.json`. The
queue builder merges its function entries without editing the append-only
closed/active queue journal. Ghidra spans remain hypotheses; `queue_priority`
independently decodes each CFG and only ranks or deduplicates a Ghidra
`[start,end)` span when its end agrees with that decoded complete CFG. It then
ranks each entry against the full 46-file corpus, and `queue_dedupe` screens
exact aliases. Run `python -m tools.queue dedupe
--reconcile`, `python -m tools.queue dedupe`, and `python -m tools.queue next`
after import. A Ghidra `switch_or_jump_table` flag records computed flow or a
validated in-file pointer run; each function still needs local boundary and
ownership review.

The function-census workflow is specified in [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md).
New schema-2 Ghidra reports export each exact disjoint function-body range,
body byte count, and instruction count; schema-1 reports remain importable but
cannot establish exact-body or total-function counts. Run
`python -m tools.function_census` to validate catalog entries against the
canonical ISO, check entries and exported bodies with strict Capstone M68000
decoding, group only complete exact bodies, and write
`reference/function_census.json`.
Enrollment exclusion also intersects those actual body ranges. An accepted
unit lying only in a gap between body blocks does not remove the unrelated
function entry. Full discovery and incremental enrollment use the same range
parser, with the enclosing span retained only as a schema-1 fallback. Algorithm
version 11 invalidates prior discovery snapshots after this correction.
Ghidra 12.2's `68000:BE:32:default` language maps to its 68040 Sleigh definition,
so strict M68000 decoding is an independent census gate, not an assumption
about the Ghidra language ID.

### Comparison-only suspected-vendor analysis

Run `python -m tools.ghidra_vendor_compare` for a separate, read-only Ghidra
function/XREF pass over `MSCDM.BIN` and `MSCDS.BIN`. It hash-checks both
inputs against inventory, imports them at neutral file-relative base 0 because
their runtime mapping is unresolved, and writes the normalized comparison to
`reference/ghidra_vendor_comparison.json`. Per-binary reports and Ghidra
projects stay under ignored
`build/scratch/ghidra/vendor-comparison-only/`; this command never imports
entries into the candidate queue. Neutral-base analysis follows relative flow
but can miss roots that depend on absolute runtime pointers.

The 2026-11-30 pass found 12 functions in `MSCDM.BIN` and 5 in `MSCDS.BIN`
and compared their Ghidra spans with 21,479 game functions. It found no exact
function-span matches and 32 complete instruction-signature matches (at least
8 bytes and 4 instructions): two 14-byte spans in `MSCDM.BIN`, each repeated
across eight COM overlays. Those repeated instruction shapes support the
existing shared-template demotion: the example COM functions rank Tier 3
(8 byte occurrences and 11 instruction-signature files in the 46-file corpus).
They do not identify a supplier or author.
