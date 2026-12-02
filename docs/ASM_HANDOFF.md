# Continuing the assembly-matching track

This guide accompanies the 2026-12-02 public handoff. The maintainer's local
session pivoted to N64 static-recompilation mapping, leaving 238 verified
authored units / 24,244 bytes intact. Publishing them is intended to let another
contributor continue the assembly track; this handoff itself performs no new
matching and grants no new vendor/shared-code authoring exception.

## 1. Establish your checkout and inputs

Clone the complete Git history. Treat your clone as your working repository;
the D: and C: paths in historical records are the maintainer's workstation paths,
not required directories. Run native Windows with the pinned Python and tools
listed in [TOOLCHAIN.md](TOOLCHAIN.md). Copy the local-paths example to the ignored
`config/local.paths.json`, edit it for your own original inputs and backup root,
and follow the setup commands in [README.md](../README.md).

Read [AGENTS.md](../AGENTS.md), [agent.md](../agent.md),
[definitions.md](definitions.md), [WORKFLOW.md section 0](WORKFLOW.md#0-hard-gates),
[HANDOFF.md](HANDOFF.md), [STATUS.md](STATUS.md), [LAYOUT.md](LAYOUT.md), and all
dated logs relevant to a candidate. Current HANDOFF priorities describe the
mapping track; use this guide for the independent matching track. Historical
model budgets and multi-agent machine allocations are session records, not
requirements to reproduce someone else's account or hardware.

Run the baseline/doctor checks before analysis once your inputs and dependencies
are configured. A fresh clone without originals cannot reproduce the disc gate.
Never alter your original disc/BIOS files, and never overwrite existing backup
bundles. Keep build outputs and captures ignored.

## 2. Use the right denominator

The [README scope table](../README.md#true-scope-instances-versus-distinct-functions)
summarizes 3,320 exact-distinct catalog bodies / 222 done / 3,098 left. The 238
authored units are manifest ranges, not 238 distinct catalog functions. The
catalog's 21,479 instances include copies across overlays. Normalizing address
differences yields about 2,074 shapes / roughly 1,850 left; that is an estimate,
not permission to reuse an unverified byte sequence.

The [census audit](../reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.json)
and [origin audit](C_MIGRATION_PLAN.md) distinguish instance counts, exact groups,
normalized shapes, and authored range bytes. Some boundaries and missing entries
remain unresolved, so no count establishes a complete executable denominator.

## 3. Select and claim one eligible candidate

The published queue journal and state preserve previous work. Do not erase them
to make old blocked candidates appear new. At publication the recorded active
claims are empty; if a future snapshot has claims, coordinate or explicitly
release them with a recorded reason before taking ownership.

Use one authoritative queue checkout for a coordinated matching effort. An
independent fork has its own authority; do not write into the maintainer's
historical C: checkout. `sync_workspaces` targets that local workflow and is not
needed for a single-clone contributor.

Read-only preview and validation commands:

```powershell
python -m tools.build_function_queue --check
python -m tools.function_census --check
python -m tools.queue dedupe
python -m tools.queue next
python -m tools.queue claim --help
python -m tools.queue close --help
```

`queue next` previews; it does **not** claim automatically. A substantive attempt
uses an explicit owner, unique attempt ID, canonical target hash, evidence
digest, hypothesis, toolchain identity, and current gate receipt hash. Follow
[definitions](definitions.md) for the full record and log the actual worker
identity rather than inventing the availability of an old session model.

Prefer Tier 1 / Tier 2 candidates with complete CFG extents and game-specific
ownership evidence. An empty eligible queue is not game completion. Review
`STUCK.md`, `MATCHING.md`, the queue journal, and the dated ledgers before any
retry. A prior BLOCKED outcome needs changed evidence matching its retry trigger;
a new date or renamed attempt is not new evidence.

At this snapshot, ready Tier 1 and Tier 2 candidates are exhausted; 19,891 open
candidates rank Tier 3. `queue next` may therefore show a preserved shared or
incomplete candidate, not an automatically eligible match. Further progress
needs new boundary/provenance evidence, new discovery, changed blocker triggers,
or an explicit reviewed shared-code scope decision.

## 4. Establish boundaries and ownership

Identity is CPU + canonical file + offset/ranges, not just a RAM PC. Main
programs/COM overlays share the `$FF0000` execution window; `SRUN_S.PRG` uses
`$010000`. Keep file offsets separate from runtime addresses. Exact bytes and
signatures do not establish ownership by themselves.

Follow conditional branches and fallthroughs. BSR/JSR are calls with fallthrough;
do not absorb their callees into a candidate. Stop at terminal RTS/RTE/JMP or a
separately justified next entry. Shared tails, disjoint ranges, coroutine resume
PCs, and branches into a body need explicit evidence. Do not guess an end from
the next convenient instruction or overwrite an unmodeled gap.

Preserve `MSCDM.BIN` / `MSCDS.BIN` and suspected vendor/template routines. The
1,529 distinct COM-engine/SRUN-COM-kernel bodies are important remaining work,
but existing rules also preserve multi-overlay shared routines. Their absence
from the authored count is a scope restriction, not proof they are an external
library. Propose a provenance-backed policy change before authoring them; the
current publication does not grant it.

## 5. Write readable source and verify independently

Use the maintained `src/units/*.asm` as examples. Name the behavior supported by
the evidence, comment the register/carry/task-record contract, label unknown
fields conservatively, and explain unusual instruction encodings. Keep calls
to other routines as calls and do not silently reconstruct preserved helpers.

The qualified assembler is vasm 1.9a with `-Fbin -m68000 -no-opt`. Preserve
explicit branch widths and absolute-address forms where matching requires them.
See [FLAG_EVIDENCE.md](FLAG_EVIDENCE.md) and [PRAGMAS.md](PRAGMAS.md). Original-byte
inclusion, a raw opcode dump, or compiling non-matching C is not an accepted
assembly reconstruction.

Build the source independently, then compare bytes, length, and SHA-256 with the
canonical ISO span. Do not enroll a near match. New entries in
`reference/manifest.json` must identify the correct file, LBA, start/end, runtime
mapping, source, length, and target hash without overlapping existing ranges.
Follow the current manifest schema and validators; do not copy an unrelated
unit's identifiers or receipt.

Fresh integration and regression checks:

```powershell
python -m tools.baseline gate --static
python -m tools.build_function_queue
python -m tools.build_function_queue --check
python -m tools.function_census
python -m tools.function_census --check
python -m tools.doctor --full
```

The whole-disc gate must reproduce data-track SHA-256
`ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`.
A MATCH queue close requires a verified integrated receipt covering the enrolled
unit. Runtime observation is separate; do not label an unobserved new function
as executed because the old pilot was captured.

## 6. Preserve evidence and refresh dependent metadata

Append START/outcome/evidence/retry information to that day's ledger; index a new
Markdown ledger in AGENTS.md and agent.md. Update the source index, STATUS,
three-line PROGRESS, and matching notes. Use exact-duplicate anchors only as
allowed in definitions; do not hide failures by relabeling them as duplicates.

Manifest/source changes invalidate census and mapper hash bindings. Regenerate
and inspect dependent metadata deliberately, including `tools.code_map`, rather
than editing an input hash until a check passes. Keep historical receipts and
audits immutable. The original reconciliation audit checked its own historical
manifest, not every later manifest. Regenerating mapping after further matching
must preserve unresolved reasons and the distinction between baseline catalog
counts and new discoveries.

Commit a coherent verified checkpoint and create a new uniquely named verified
Git bundle. For a contribution, provide source/ranges, byte results, static-gate
result, test result, and limits. Publish hashes and compact receipts, never game
files, a rebuilt disc, BIOS, or raw memory dumps. See [PUBLICATION.md](PUBLICATION.md).

## Open work beyond routine matching

- Prove bounds and register/record producers for 1,495 unresolved indirect sites.
- Resolve nine direct-target CFG gaps and support 3,452 unsupported catalog roots.
- Type the 733,948 unknown bytes with actual control/resource evidence.
- Establish vendor execution bases/CPU and boot/BIOS aliases; staging in RAM is
  not execution proof.
- Add image-attributed positive traces with normal inputs. Unobserved code is
  never excluded just because these limited captures did not reach it.

Each mapping item has a reason and retry trigger in
[reference/code_map.json](../reference/code_map.json). Those are starting points
for further research, not silently completed work.
