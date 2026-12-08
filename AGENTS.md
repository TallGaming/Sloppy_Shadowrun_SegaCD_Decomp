Be brief. Follow ASD-STE100 formatting. Short technically correct answers.

**Game:** Shadowrun (1996, Compile, Japan-only Sega CD / Mega-CD).
**Goal:** Byte-for-byte matching decompilation (exact per-component and whole-ISO match, including the 450 trailing zero sectors) into human-readable, well-commented, fully named hand-written assembly (this game is all ASM; no C compiler fingerprint). Simultaneously maintain the strict M68000 code map (`reference/code_map.json`) as functions and boundaries are resolved.

## Start a session

Use this repository root as the single authoritative checkout and queue. Use repo-relative paths and the ignored `config/local.paths.json` for local inputs. Run the clone's `.venv/Scripts/python.exe -m tools.doctor`. Read [handoff](docs/HANDOFF.md), [progress](docs/PROGRESS.md), [status](docs/STATUS.md), [workflow](docs/WORKFLOW.md) and [definitions](docs/definitions.md). Read relevant prior attempts before a claim. A missing optional tool can fail doctor without invalidating an independently passed static gate.

## Active direction — Assembly Matching + Integrated Code Mapping

Match eligible game-authored functions and maintain the strict M68000 map together. The 2026-12-02 N64-only pause is historical. A queue rank, a complete CFG or a shared signature alone does not establish authorship. Game-authored shared bodies across `SRUN_*` and `COM*` overlays are eligible after complete CFG boundaries and non-vendor provenance are verified.

## Hard preservation rules

- Work within this checkout. Read configured external inputs only; never modify the raw dump, BIOS or backups.
- Keep local paths, game assets, BIOS, extracts, builds, dependencies, `.venv` and scratch files out of Git.
- Permanently preserve `MSCDM.BIN` and `MSCDS.BIN` as mapped canonical bytes; never author, enroll or decompile them. Preserve other confirmed or suspected vendor code.
- Author named, well-commented, human-readable 68000 assembly. Do not substitute raw opcode dumps or original-byte inclusion for source.
- Establish boundaries and ownership evidence before matching. Preserve unresolved classifications and record retry triggers.
- Verify each component and the static whole-ISO gate before claiming a completed match. State separately whether runtime was executed.
- Never rewrite historical ledgers or the historical C and code-map briefs. Do not commit or push without authorization.

## Matching and mapping loop

1. Verify the canonical inputs and inspect the manifest, prior attempts, current queue and map. Use one queue in this checkout.
2. Select an eligible candidate. Confirm complete control-flow boundaries, provenance and exact canonical bytes; review prior outcomes before claiming.
3. For each shared body, write one canonical, named, well-commented ASM source and enroll every occurrence as its own manifest span. Build with pinned tools and verify each span byte-for-byte against its canonical slice and the whole ISO.
4. Update the map as boundaries are resolved. Run `tools.code_map --check`, the static whole-ISO gate and relevant tests. Preserve historical records.
5. Refresh the live summaries with actual results. Preserve unresolved ownership and boundaries until evidence supports a match.

## Document Index

This table covers every tracked Markdown file. Do not create a new Markdown file unless the user approves it and it is registered in this index. Keep historical ledgers unchanged. Replace stale live summaries instead of accumulating old checkpoints.

| Document | Purpose | Read when | Update & stale-info rule |
|---|---|---|---|
| [agent.md](agent.md) | Source index and key project records. | At session start or when locating a source. | Refresh the checkpoint and record links; remove stale instructions. |
| [AGENTS.md](AGENTS.md) | Session rules, workflow and this index. | Every session. | Keep standing rules current; put checkpoint facts in live summaries. |
| [docs/ASM_HANDOFF.md](docs/ASM_HANDOFF.md) | Assembly continuation guidance. | Before starting a matching session. | Refresh operational rules; preserve historical evidence. |
| [docs/C_MIGRATION_PLAN.md](docs/C_MIGRATION_PLAN.md) | Historical code-origin and migration audit. | For assembly-origin or toolchain evidence. | Historical: preserve unchanged; its C roadmap is superseded. |
| [docs/code-map-2026-12-02.md](docs/code-map-2026-12-02.md) | Dated code-map evidence. | For historical mapping measurements. | Historical ledger: preserve unchanged. |
| [docs/CODE_MAP_BRIEF.md](docs/CODE_MAP_BRIEF.md) | 2026-12-02 code-map measurements and unresolved work. | For historical mapping and ownership evidence. | Historical: preserve unchanged; its N64-only direction is superseded. |
| [docs/definitions.md](docs/definitions.md) | Outcomes, queue rules and decision history. | Before a claim, retry or interpreting results. | Record approved decisions; mark superseded rules. |
| [docs/DISCOVERY.md](docs/DISCOVERY.md) | Entry and candidate discovery methods. | Before discovery or interpreting candidate counts. | Update verified methods; remove stale current claims. |
| [docs/FLAG_EVIDENCE.md](docs/FLAG_EVIDENCE.md) | Assembler and compiler flag experiments. | Before changing flags or diagnosing encodings. | Add verified evidence; mark rejected options. |
| [docs/FUNCTION_CENSUS.md](docs/FUNCTION_CENSUS.md) | Function count definitions and open denominator. | Before quoting coverage or census totals. | Refresh only from reproducible evidence; keep unknown totals explicit. |
| [docs/HANDOFF.md](docs/HANDOFF.md) | Current workstation state and priorities. | At session start or handoff. | Replace stale gates, blockers and next actions. |
| [docs/LAYOUT.md](docs/LAYOUT.md) | Disc geometry, offsets and load maps. | Before address or range work. | Update only with verified evidence. |
| [docs/LINKER.md](docs/LINKER.md) | Linker and relocation constraints. | Before changing link layout. | Keep current status and evidence accurate. |
| [docs/MATCHING.md](docs/MATCHING.md) | Matching method and function evidence. | Before matching or reviewing an outcome. | Keep evidence; correct only with traceable proof. |
| [docs/PERMUTER.md](docs/PERMUTER.md) | Permuter scope and status. | Before proposing a search tool. | Update only after a bounded experiment. |
| [docs/PLAN.md](docs/PLAN.md) | Milestones and accepted decisions. | Before project-wide planning. | Separate current, historical and planned gates. |
| [docs/PRAGMAS.md](docs/PRAGMAS.md) | Exceptional directives and encoding choices. | Before using a forced encoding. | Record verified rationale and byte proof. |
| [docs/pre-park-2026-11-26.md](docs/pre-park-2026-11-26.md) | 2026-11-26 attempts and baseline. | Before a related retry. | Historical ledger: preserve unchanged. |
| [docs/pre-park-2026-11-27.md](docs/pre-park-2026-11-27.md) | 2026-11-27 attempts and Sub-CPU mapping. | Before a related retry. | Historical ledger: preserve unchanged. |
| [docs/pre-park-2026-11-28.md](docs/pre-park-2026-11-28.md) | 2026-11-28 attempts and escalation. | Before a related retry. | Historical ledger: preserve unchanged. |
| [docs/pre-park-2026-11-29.md](docs/pre-park-2026-11-29.md) | 2026-11-29 attempts and deduplication. | Before a related retry. | Historical ledger: preserve unchanged. |
| [docs/pre-park-2026-11-30.md](docs/pre-park-2026-11-30.md) | 2026-11-30 attempts and retry evidence. | Before a related retry. | Historical ledger: preserve unchanged. |
| [docs/pre-park-2026-12-01.md](docs/pre-park-2026-12-01.md) | 2026-12-01 attempts and recovery. | Before a related retry. | Historical ledger: preserve unchanged. |
| [docs/PROGRESS.md](docs/PROGRESS.md) | Three-line State/Evidence/Next checkpoint. | At session start or reporting. | Replace exactly three lines; do not append. |
| [docs/PUBLICATION.md](docs/PUBLICATION.md) | Publication scope and exclusions. | Before publication or redistribution. | Re-audit new content and history. |
| [docs/REFERENCE.md](docs/REFERENCE.md) | Canonical input fingerprints and terms. | Before reference or byte verification. | Update only from verified primary evidence. |
| [docs/STATUS.md](docs/STATUS.md) | Current gates, counts and blockers. | Before reporting project status. | Replace stale current claims; distinguish static and runtime. |
| [docs/STUCK.md](docs/STUCK.md) | Ownership and technical blockers. | Before retrying blocked work. | Refresh retry triggers; retain historical proof. |
| [docs/TOOLCHAIN.md](docs/TOOLCHAIN.md) | Pinned tools, hashes and runtime setup. | Before installing or qualifying tools. | Separate pinned requirements from current workstation status. |
| [docs/WORKFLOW.md](docs/WORKFLOW.md) | Matching, mapping and verification procedures. | Before authoring, gates or queue changes. | Keep commands and preservation rules current. |
| [NOTICE.md](NOTICE.md) | Rights and third-party notices. | Before redistribution or adding dependencies. | Preserve notices and attribution. |
| [README.md](README.md) | Project overview and setup. | First setup or project overview. | Keep scope and commands current; label historical claims. |

## Implemented Commands

Run these from the repository root with `.venv/Scripts/python.exe -m`:

```text
tools.doctor
tools.doctor --full
tools.baseline verify
tools.baseline status
tools.baseline extract
tools.baseline build-pilot
tools.baseline reintegrate
tools.baseline gate --static
tools.code_map --check
tools.queue next
tools.queue dedupe
tools.queue_discovery --check
tools.build_function_queue --check
tools.function_census --check
unittest discover -s tests -q
```

`tools.baseline gate` without `--static` also runs the separate runtime qualification. `tools.sync_workspaces` is a legacy optional utility; it is not part of this single-checkout workflow.
