# Shadowrun Sega CD matching project

## Start a session

Work from the tracked repository root. The canonical workstation checkout is `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`; the shared queue checkout is `C:\Users\Yellow\Documents\Codex\ShadowrunAgentWorkspace`. Keep all queue claims in the shared checkout, review its commits, and transfer verified full-history bundles to the canonical checkout when local ISO/BIOS inputs or gates are needed. Never overwrite an existing bundle. Run `python -m tools.doctor`, then read [the handoff](docs/HANDOFF.md), the tail of [progress](docs/PROGRESS.md), [status](docs/STATUS.md), [workflow section 0](docs/WORKFLOW.md), and [definitions](docs/definitions.md). The canonical raw dump is a read-only reference and the Japanese BIOS remains outside Git. The shared checkout contains 46 inventory-hash-verified executable-bearing files under ignored `extracted/full/files/`; do not change them.

## Active direction — 2026-12-02

Public handoff: the user requested publication of the assembly, tools, evidence
and documentation so another contributor can continue the assembly track. Read
[the continuation guide](docs/ASM_HANDOFF.md) and [publication scope](docs/PUBLICATION.md).
The maintainer paths above are historical workstation locations; a contributor
uses their own clone and local configuration. Keep one authoritative queue per
coordinated effort. No vendor/shared authoring exception is granted by publishing.
The publication task changes no accepted assembly or manifest ranges.

Assembly matching and matching queue claims are suspended. Follow [CODE_MAP_BRIEF.md](docs/CODE_MAP_BRIEF.md) for read-only executable/code-data mapping toward a native N64 static-recompilation port. Vendor modules must be mapped, never authored. Preserve all assembly/pilot sources and manifest ranges. Record mapping work in [today’s ledger](docs/code-map-2026-12-02.md).

## Preserved assembly goal (paused)

Reconstruct game-authored Shadowrun Sega CD code with human-readable, well-commented source and exact component and whole-ISO matching. Preserve all bytes outside verified enrolled ranges. The four-file Japanese dump is the canonical byte reference, including its 450 trailing zero sectors. The first pass on suspected Sega, Compile, and shared-library/template code is to identify and mark boundaries and preserve canonical bytes; do not decompile or author those routines.

## Hard rules

- Run natively on Windows. Use WSL only for Linux tools the project actually requires.
- Never modify `D:\Shasowrun Sega CD Decomp\Shadowrun (1996)(Compile)(NTSC)(JP)[!]` or files inside it.
- Never delete or overwrite existing bundles in `D:\Shasowrun Sega CD Decomp\_backups`; use a new unique filename and verify each new bundle.
- Preserve suspected vendor modules (`MSCDM.BIN`, `MSCDS.BIN`) and multi-overlay shared routines. Hashing, exact-byte comparison, boundary evidence, callers, and the queue's mnemonic/size-only signature scan do not authorize source reconstruction.
- Keep authored source readable and commented unless a clearer form prevents exact matching; document any necessary encoding choice.
- Keep the BIOS, extracts, builds, local paths, and scratch files out of Git. Never label a planned gate as verified.

## Mandatory queue loop (suspended during code mapping)

1. Confirm the checkout and read the session documents and all dated pre-park logs before selecting a function.
2. Run `python -m tools.queue dedupe --reconcile` to reopen prior batch closures without a direct valid anchor. Preview `python -m tools.queue dedupe`; apply `python -m tools.queue dedupe --apply` only when candidate and anchor bodies are complete decoded CFG extents and exact SHA-256 slices match canonical spans closed PARTIAL or BLOCKED. Batch journal events and one dated-ledger section; zero parks/helpers. Never anchor on MATCH, NO_MATCH or DEDUP_SKIPPED; do not skip near-matches or operand variants.
3. Run `python -m tools.queue next`. Rank only complete CFG extents: follow reachable conditional branches and fallthroughs, treat BSR/JSR as calls, and stop at RTS/RTE/JMP or the next known entry. Incomplete CFGs have no candidate hash/signature and rank Tier 3 pending manual boundary review. CFG and uniqueness do not prove ownership. Tier 1 is unique bytes plus unique complete signature; Tier 2 is unique bytes with only within-file recurrence or unavailable/incomplete signature; Tier 3 is cross-file exact/template recurrence. Prefer SRUN_A, SRUN_M, SRUN_S, SRUN_X, then COM overlays.
4. Check prior attempts, obtain the authoritative queue claim, then use the model and active-minute budget in [definitions](docs/definitions.md). Record each substantive outcome and next hypothesis in that date's pre-park ledger. Do not call a helper for a known exact duplicate. Do not repeat a logged approach without new evidence.
5. On MATCH, record durable byte/source evidence, update the index and status, remove only that function's active notes, and continue. On BLOCKED, log a testable retry trigger and continue to another eligible function.
6. Batch routine summary-document updates and backup checkpoints after five substantive reviews or immediately on a verified MATCH. `DEDUP_SKIPPED` batch processing updates only the queue journal and dated ledger; do not generate one summary paragraph or bundle per duplicate. Preserve the dated audit trail. Continue after a MATCH or local blocker; stop only when all eligible functions are matched or one external blocker prevents all remaining work.

## Documentation index

[agent.md](agent.md) is the central index for every project document, procedure, queue record, and dated pre-park ledger. Update it when a document is added, a procedure changes, or a match is accepted.

Live summaries must remove superseded counts, receipts, gate claims and next actions after each checkpoint. Preserve historical outcomes in append-only ledgers and immutable evidence. Add every new Markdown file to this index and to agent.md.

### Document index

| Document | What it holds | Read when | Update and stale-information rule |
|---|---|---|---|
| [AGENTS.md](AGENTS.md) | Session startup order, hard rules, queue loop, commands and this index. | Every session start and whenever a path, preservation rule or command is unclear. | Change standing rules only; keep checkpoint facts in live summary documents. |
| [agent.md](agent.md) | Central project index, current match checkpoint, maintained-source table and record/tool index. | Immediately after this file and when resuming work. | Update after matches or workflow/document changes; remove old live counts and next steps while retaining ledger history. |
| [docs/ASM_HANDOFF.md](docs/ASM_HANDOFF.md) | Public assembly continuation: setup, queue authority, boundaries, ownership, byte gates, and contribution evidence. | Before continuing matching from a new clone. | Refresh supported commands and constraints; preserve historical evidence. |
| [docs/PUBLICATION.md](docs/PUBLICATION.md) | Public-source scope, history audit, excluded inputs, and reproduction limits. | Before publishing or redistributing the project. | Re-audit new content/history; publish only reviewed branch ancestry. |
| [NOTICE.md](NOTICE.md) | Original-game rights boundary, unselected project license, and upstream dependency/patch notices. | Before reuse, redistribution, or adding third-party material. | Preserve attribution; do not assert rights over game/BIOS content. |
| [README.md](README.md) | Project purpose, setup, quickstart and top-level commands. | First setup or when entry points change. | Update setup, commands or high-level verified state; remove obsolete instructions. |
| [docs/definitions.md](docs/definitions.md) | Match outcomes, worker rules, budgets, parks, ranking, dedupe and decision history. | Before every new claim, retry or queue-result interpretation. | Record approved rules/assumptions with dates; retain history and mark superseded rules. |
| [docs/HANDOFF.md](docs/HANDOFF.md) | Current checkpoint, discovery state, constraints and next three priorities. | Before candidate selection or a session handoff. | Refresh after matches, material queue/tool changes or blockers; replace stale counts, receipts and priorities. |
| [docs/PROGRESS.md](docs/PROGRESS.md) | Exactly three current State/Evidence/Next lines. | When resuming or reporting the latest checkpoint. | Replace all three lines at each match/checkpoint; never accumulate stale summaries. |
| [docs/STATUS.md](docs/STATUS.md) | Verified results, open questions, queue/census metrics and current gates. | Before reporting counts, gate status, ownership or completion. | Refresh verified/open claims after each match or gate; remove stale live figures and retain historical proof elsewhere. |
| [docs/WORKFLOW.md](docs/WORKFLOW.md) | Hard gates and source/build/reintegration/receipt/backup/runtime procedures. | Before authoring, builds, gates, commits, bundles or runtime claims; always read section 0. | Update changed acceptance rules and verified procedures; remove obsolete commands. |
| [docs/DISCOVERY.md](docs/DISCOVERY.md) | Pointer tables, indexed dispatch, code-gap filters, body-range enrollment exclusion, ranking and limitations. | Before indirect/gap discovery, enrollment or interpreting candidate counts. | Update algorithm, thresholds and counts only after discovery checks pass; remove superseded methods. |
| [docs/FUNCTION_CENSUS.md](docs/FUNCTION_CENSUS.md) | Function/body/authored denominator definitions, staged plan and current census. | For game-function totals, coverage percentages, Ghidra counts or census work. | Check steps only after evidence passes; refresh after catalog/manifest changes; keep denominator open until exit criteria pass. |
| [Vendor evidence](reference/code_map_vendor_evidence.json) / [trace evidence](reference/code_map_trace_evidence.json) | Hash-bound vendor residency and positive pinned-GX capture evidence; execution bases remain unresolved. | When reviewing vendor addresses or runtime reachability. | Revalidate inputs; never infer execution from residency or absence from traces. |
| [tools/code_map.py](tools/code_map.py) / [GX importer](tools/code_map_runtime.py) / [reference/code_map.json](reference/code_map.json) / [PC lists](reference/code_map_pc_lists.json) | Deterministic strict-M68000 map, hash bindings, unresolved reasons and explicit per-image PCs. | During code mapping/recompiler work. | Regenerate and run --check; preserve source/manifest ranges. |
| [docs/code-map-2026-12-02.md](docs/code-map-2026-12-02.md) | Code-map measurements, stage checkpoints, evidence and unresolved retry triggers. | During code mapping. | Append results; never rewrite historical evidence. |
| [docs/CODE_MAP_BRIEF.md](docs/CODE_MAP_BRIEF.md) | 2026-12-02 function counts (instances, exact/normalized distinct, done/left by ownership class), per-file roles, overlay families, and the code-map gaps for N64 static recompilation. | Before code-mapping, recompiler-recipe work, or quoting function totals/ownership. | Replace counts only from a reproducible run; move closed gaps to dated evidence; keep inferences labeled. |
| [docs/C_MIGRATION_PLAN.md](docs/C_MIGRATION_PLAN.md) | 2026-12-02 code-origin and toolchain audit (hand-written assembly, no C compiler fingerprint), true routine scope, and the gated C/readable-assembly migration roadmap. | Before proposing C sources, a compiler, mixed-language manifest changes, or a project-wide strategy change. | Append dated phase results; replace the verdict only with new measured evidence; keep planned phases labeled PLANNED. |
| [docs/FLAG_EVIDENCE.md](docs/FLAG_EVIDENCE.md) | Verified compiler/assembler flags, byte effects, fixtures and rejected choices. | Before changing flags or diagnosing encoding mismatches. | Record bounded verified experiments; retire unsupported current claims. |
| [docs/LAYOUT.md](docs/LAYOUT.md) | Disc geometry, file offsets, load bases and mapping evidence. | Before address/file-offset conversions or span changes. | Update verified/corrected maps and boundaries; mark superseded mappings clearly. |
| [docs/LINKER.md](docs/LINKER.md) | Linker status, relocation constraints and reinsertion layout. | Before introducing a linker or changing link layout. | Update verified linker/relocation evidence; remove inactive plans. |
| [docs/MATCHING.md](docs/MATCHING.md) | Per-function boundaries, callers, uniqueness, ownership inference, source and gate evidence. | Before changing matching procedure or reviewing prior match evidence. | Append outcomes; correct only with dated evidence and remove obsolete current-summary text, not audit history. |
| [docs/PERMUTER.md](docs/PERMUTER.md) | Permuter status and scope limits. | Before proposing or using compiler/permuter search. | Update only after a justified, bounded experiment; remove stale install/planning status. |
| [docs/PLAN.md](docs/PLAN.md) | Project milestones, scope decisions and acceptance gates. | Before project-wide prioritization or scope changes. | Update scope/decision changes and verified milestones; distinguish planned, static and runtime proof. |
| [docs/PRAGMAS.md](docs/PRAGMAS.md) | Exceptional assembler directives and exact-encoding rationale. | Before an exceptional directive or forced encoding. | Add verified exceptions with byte proof; remove unneeded current guidance while preserving rationale. |
| [docs/REFERENCE.md](docs/REFERENCE.md) | Canonical ISO/WAV/CUE and BIOS fingerprints plus address terminology. | Before baseline, identity, inventory or byte-comparison work. | Change only after input verification or stronger primary evidence; remove superseded claims. |
| [docs/STUCK.md](docs/STUCK.md) | Active provenance, ownership and dependency blockers with retry triggers. | Before revisiting blocked work or vendor/shared attribution. | Update changed evidence/triggers; remove resolved issues from the live list and keep resolution in ledger. |
| [docs/TOOLCHAIN.md](docs/TOOLCHAIN.md) | Pinned tools, versions, hashes, licenses, invocations and runtime setup. | Before tool install/update or reproducing a build/runtime qualification. | Update verified tool/config changes; remove stale versions and invocations. |
| [docs/pre-park-2026-11-26.md](docs/pre-park-2026-11-26.md) | 2026-11-26 attempts, initial baseline and decisions. | Before retry/park reconstruction involving that date. | Append evidence corrections only; never delete or rewrite attempts. |
| [docs/pre-park-2026-11-27.md](docs/pre-park-2026-11-27.md) | 2026-11-27 attempts and Sub-CPU mapping correction. | Before retry or mapping review involving that date. | Append evidence corrections only; never delete or rewrite attempts. |
| [docs/pre-park-2026-11-28.md](docs/pre-park-2026-11-28.md) | 2026-11-28 attempts, ladder decisions and retry evidence. | Before retry/park reconstruction involving that date. | Append authorized corrections only; never delete or rewrite attempts. |
| [docs/pre-park-2026-11-29.md](docs/pre-park-2026-11-29.md) | 2026-11-29 attempts, escalation transitions and dedup batches. | Before retry/park reconstruction involving that date. | Append authorized corrections only; preserve the historical sequence. |
| [docs/pre-park-2026-11-30.md](docs/pre-park-2026-11-30.md) | 2026-11-30 attempt starts, outcomes, evidence and retry hypotheses. | Before retry/park reconstruction involving that date; also read prior ledgers. | Append START/CLOSE/corrections; never overwrite the audit trail. |
| [docs/pre-park-2026-12-01.md](docs/pre-park-2026-12-01.md) | 2026-12-01 recovery, attempts and evidence. | Before current-day selection/retry; also read prior ledgers. | Append corrections/outcomes; never overwrite audit history. |

## Implemented commands

Run at the repository root:

```powershell
python -m pip install -r requirements.txt
python -m tools.doctor
python -m tools.doctor --full
python -m tools.baseline verify
python -m tools.baseline status
python -m tools.baseline inventory
python -m tools.baseline extract
python -m tools.baseline build-pilot
python -m tools.baseline reintegrate
python -m tools.baseline gate --static
python -m tools.bootstrap_tools
python -m tools.qualify_tools
python -m tools.run_blastem
python -m tools.runtime_probe
python -m tools.build_headless_blastem
python -m tools.qualify_headless_blastem
python -m tools.prove_pilot_runtime
python -m tools.diagnose_cd_handshake
python -m tools.compare_sub_observer
python -m tools.bootstrap_genesis_plus_gx
python -m tools.qualify_genesis_plus_gx
python -m tools.compare_vendor_bios
python -m tools.compare_afterburner_table
python -m tools.queue next
python -m tools.queue dedupe --reconcile
python -m tools.queue dedupe
python -m tools.queue dedupe --apply
python -m tools.compare_robo_aleste --track <user-owned-raw-track-1>
python -m tools.compare_shining_force_cd --track <user-owned-raw-track-1>
python -m tools.compare_final_fight_cd --track <user-owned-raw-track-1>
python -m tools.compare_afterburner3 --track <user-owned-raw-track-1>
python -m tools.map_shared_sound_interface --track <user-owned-raw-track-1>
python -m tools.queue_discovery --check
python -m tools.build_function_queue --check
python -m tools.build_function_queue --incremental
python -m tools.sync_workspaces
python -m tools.sync_workspaces --check
python -m tools.function_census
python -m tools.function_census --check
python -m unittest discover -s tests -q
```

`python -m tools.doctor --full` runs the full unit suite and static whole-disc checks. Run `python -m tools.baseline gate --static` separately when the checkpoint requires an explicit static gate result. The full runtime gate is separate and requires the configured BIOS/emulator inputs.
