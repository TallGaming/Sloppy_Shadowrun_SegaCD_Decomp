# Workflow

## 0. Hard gates

- Never modify the canonical raw dump, BIOS or configured backup directory. Work inside the single authoritative checkout and keep local artifacts out of Git.
- Permanently preserve `MSCDM.BIN` and `MSCDS.BIN` as mapped canonical bytes; never author, enroll or decompile them. Preserve other suspected vendor code. Shared game-authored `SRUN_*`/`COM*` bodies are eligible after complete CFG and non-vendor provenance checks. Use one named, commented ASM source and verify each enrolled span and the whole ISO. Hashing or ranking alone does not establish ownership.
- Never report PLANNED work as VERIFIED. Prefer readable, human-commented source where exact matching permits it; explain any encoding constraint that forces another form.
- Read `definitions.md` and every dated pre-park log before selecting work. Keep one authoritative queue checkout. The lead reviews each substantive result and continues after matches and blockers.
- Before queue review, run `python -m tools.queue dedupe --reconcile` to reopen prior batch closures without a direct valid anchor, then preview `python -m tools.queue dedupe`. Apply `python -m tools.queue dedupe --apply` only when candidate bodies are complete decoded CFG extents and exact SHA-256 slices match canonical spans closed PARTIAL or BLOCKED. Record the batch in the journal and an approved record; zero parks/helpers. Never anchor on MATCH, NO_MATCH or DEDUP_SKIPPED, and do not skip near-matches or operand variants.
- `python -m tools.queue next` ranks only complete decoded CFG bodies by exact-byte and aligned mnemonic/size uniqueness across all 46 hash-verified executable-bearing files. It reads structured dated-ledger outcomes, so legacy BLOCKED and DEDUP_SKIPPED spans are not repeatedly offered; a later explicit queue claim with new evidence supersedes that disposition. A file-entry `BRA` that only transfers control to another cataloged entry is omitted as a function candidate. Within Tier 3, rank complete CFG bodies globally by exact-byte occurrence count, then aligned-signature file/occurrence counts, longer extent, and finally module priority/offset. Incomplete CFG entries have no verified extent or uniqueness score, so place them after all complete bodies and order them by module/offset for manual boundary review. Follow reachable conditional branches and fallthroughs; BSR/JSR continue at fallthrough without traversing the callee; RTS/RTE/JMP and the next known entry end the body. An incomplete CFG has no candidate hash/signature and is placed in Tier 3 for manual boundary review. CFG and uniqueness are not ownership evidence. Tier 1 requires unique bytes and a unique complete signature; Tier 2 is byte-unique with only within-file recurrence or unavailable/incomplete signature; cross-file recurrence takes Tier 3 precedence.
- Queue claims are required before substantive analysis. Start the active-minute budget at claim time. For an unknown end boundary, claim the `extent-pending` identity and provisional hash, verify the true boundary during the attempt, and correct the same attempt ID if needed. A claim failure or equivalent prior attempt means skip analysis and select another candidate.
- For each substantive attempt, record the outcome, elapsed time, model/effort, evidence, park count, reason and retry trigger in an approved record; keep existing historical ledgers unchanged. A `DEDUP_SKIPPED` requires a cited prior attempt ID and changes no park count. `NO_MATCH` or `PARTIAL` closes the attempt and increments the park count once by distinct attempt ID. Use the model ladder and cap in `definitions.md`.
- On a verified MATCH, update approved current records, `agent.md`, STATUS, MATCHING/PROGRESS and any source manifest, then advance to the next eligible function. On BLOCKED, log a category and observable retry trigger and continue with unaffected work.
- Refresh live summaries after material results. Keep historical ledgers and backups unchanged. New Markdown requires user approval and an AGENTS.md index entry.

Definition of done for the first milestone: manifest verification, reproducible inventory, exact pilot component, exact reinserted ISO, full canonical ISO hash, successful Japanese-BIOS boot, and trace evidence that the pilot executes.

The manifest identifies enrolled ranges and sources. The generated inventory records discovered entries, including unknown ownership; queue entries are candidates, not a complete-function denominator. Run `python -m tools.build_function_queue --check` after enrollment. HANDOFF sets priorities; STATUS separates verified results from open questions; dated ledgers retain attempts. Runtime traces prove execution only for captured instructions.

## 1. Reference and inventory

Run `python -m tools.baseline verify`. Inventory directly from the immutable ISO, recording name, LBA, length, hash, and classification. Targeted extracts go under ignored `extracted/`. Do not dump unrelated assets into logs or Git.

## 2. Provenance boundary

Classify code as confirmed vendor, suspected vendor, game-authored, or unknown. Claims require byte/source matches, authoritative documentation, or targeted tracing; filenames and generic hardware access are insufficient. Preserve confirmed and suspected vendor bytes.

## 3. Per-unit source loop

On 2026-12-08, the user approved one canonical ASM unit for a verified multi-entry or fallthrough-prologue routine. Label and comment every entry; verify each against `code_map.json` and decoded instruction boundaries in every span. Reject overlapping manifest spans and protected vendor modules. Queue ranking may still split at known entries.

Confirm boundaries and references; write readable source/data; build with a pinned command; compare exact bytes; explain mismatches; update status. Use fully named, well-commented, human-readable hand-written M68000 assembly. On MATCH, enroll and continue immediately. On NO_MATCH/PARTIAL, increment the park count, log the next hypothesis, and move to the next eligible function.

### Disjoint and multi-entry units

For a Track D `assembly_units` record, retain the existing `file`, `file_lba`, `start`, `end_exclusive`, `length`, `sha256`, and `authored_source` fields. Add:

- `image_sha256`: the SHA-256 of the complete canonical executable file.
- `primary_entry`: the file offset of the primary entry. It can follow the first range start.
- `ranges`: sorted objects `{ "start": integer, "end_exclusive": integer, "sha256": "..." }`, with one hash per code range. The first and last boundaries equal `start` and `end_exclusive`.
- `entries`: sorted file offsets for the primary entry and every mapped internal entry.
- `cross_range_edges`: the exact sorted `{ "source": integer, "target": integer, "kind": "branch" | "call" }` records from `code_map.json`.

All offsets are file-relative and end-exclusive. `length` and `sha256` cover the concatenated code ranges only. The map records entry evidence and preserves the image hash. Copy the complete range, entry, and edge evidence from the current strict map; prove game ownership separately. Track D2 reserves only declared code ranges. A gap can contain another matched unit. Permit a call or an unconditional direct BRA into a gap only at a mapped entry of a separately matched unit. For a disjoint body, permit an ordinary instruction to fall through at a range end only when the next byte starts a separately matched, mapped entry. This includes the final range. Require a local successor after calls and conditional branches. Reject conditional branches, JMP and interior targets in gaps. Sort writes by disc offset and reject any overlap before insertion. Compare every gap with the canonical ISO, including nested targets.

Use `org` for the runtime address and `ds.b N` for each N-byte gap. Label all entries and branch targets. For example, the anchor's two gaps each use `ds.b 6`; its `bcc.w` and `bra.w` can target labels after those reservations. The source must contain readable instructions, not binary inclusion or raw data directives. The assembler emits zero placeholders for the gaps. The verifier checks the image and range hashes, all instruction boundaries, the complete CFG and cross-range edges, and every assembled code byte. The patcher checks the placeholders and writes only code ranges. It compares every gap and all other non-target bytes with the original. Vendor images, overlapping code ranges, invalid entries, unresolved edges, and changed gap placeholders fail closed.


### Track C2 callback candidates

The queue adds record-callback entries from the strict code map when their code ranges do not overlap a Ghidra body and their full envelopes do not overlap the manifest. A direct branch to a separately mapped function or callback can end the candidate as a tail exit. The queue binds the image hash, code-map hash, registration edges, instruction ranges and range hashes. A claim rechecks that evidence. Unresolved indirect transfers and protected vendor images are rejected. Callback registration establishes a possible target, not game ownership.

For an enrolled Track C2 unit, add `primary_entry`, `image_sha256`, and `track_c2` with the exact `callback_edge_ids` from the queue. Use the normal span format for one contiguous entry. Use the disjoint format above for multiple ranges or entries. The source and static gate recheck the callback proof and all code bytes; disjoint gaps remain unpatched. Review protected families, prior holds, callers and ownership before each enrollment.

A Track C2 direct JMP can exit to an alternate entry of another matched unit. Check its declared ranges and entries, image hash, range hashes, combined hash and mapped instruction boundary. Do not follow an unlisted interior address as a separate function.

### Track E BTL vectors

`tools/track_e.py` binds COM_11.P and BTL_11.D to the hash-verified boot receipt. It records conditional `$FFCEA2` vector edges only for supported COM callers and queues complete BTL CFGs. The condition requires the BTL image to remain resident and unchanged. Audit all callers, protected families, ownership and residency before a claim. A contiguous BTL unit must include `track_e` with its `primary_entry` and the receipt SHA-256. Claims and the static gate recheck the binding and canonical bytes. Unrooted dispatch sites, COM_68 and unproved sibling pairs remain excluded.

### Track F observed dispatch

Use only the pinned COM_11.P and BTL_11.D replay. Reproduce the summary with `tools.track_f.extract(root, run)`. Check every fetch, cursor update, index, table target and actual handler entry. Match scheduler calls to the same record through save, yield, restore and re-entry. Keep other selectors, invocations and sibling overlays unresolved. A trace entry alone does not prove a complete function.

## 4. Reinsertion and exactness

Run `python -m tools.baseline reintegrate` to fresh-build and create the ignored disc set, then `python -m tools.baseline gate --static` to verify component location, all non-target bytes, total length, filesystem geometry, zero tail, companion tracks/CUE, and whole-ISO SHA-256. A static pass is not runtime or milestone completion; plain `gate` also performs a fresh runtime qualification.

## 5. Runtime

Use the user-supplied Japanese BIOS outside Git. Run `python -m tools.runtime_probe` first to fresh-gate the rebuilt disc and verify read-only GDB control at the initial BIOS stop. Run `python -m tools.qualify_headless_blastem` for raw ConPTY evidence from the locked true-headless tool. `python -m tools.prove_pilot_runtime` allows BIOS initialization and the first normal Start pulse before installing a game-RAM breakpoint, then uses continuous execution under fixed frame/wall limits. `python -m tools.compare_sub_observer` is diagnostic only: it proves that main gate MMIO at reset causes the false RET-to-DMNA transition, while no MMIO and Sub-only observations do not. Never treat debugger MMIO as passive. `python -m tools.bootstrap_genesis_plus_gx` fetches and verifies the pinned official GX source and w64devkit (and the general bootstrap invokes it); existing mismatches are rejected. `python -m tools.qualify_genesis_plus_gx` fresh-gates the disc, builds the pinned GX commit in an isolated run directory, and runs normal Start/C/Start/A inputs. It checks current BIOS and media before and after, matches captured main RAM against the full canonical overlay and fresh authored pilot, validates the actual filtered PC/opcode trace and delivered inputs, and binds artifacts in a receipt. `python -m tools.baseline gate` executes this qualification after all static checks rather than trusting a previous receipt. Runtime proof cannot substitute for byte identity, and BIOS progress alone is not game boot or pilot proof.

## 6. Git and records

Keep local paths, binaries, BIOS, extracts, builds, virtual environments and scratch files ignored. Preserve the configured backups and historical ledgers. Do not commit or push without authorization. Verify `git status --short` and the staged file list before any approved publication.

## Reviewing historical evidence

Run `python -m tools.verify_receipts` from a full-history clone to review committed historical receipts. Historical runtime evidence does not prove execution of a later build. Record source ranges, byte comparisons, static-gate results, tests and limits for each new verified result.

## Starting work in a fresh agent environment

Use this single checkout and its queue as the authority. Configure inputs only in ignored `config/local.paths.json`. Run doctor, baseline verification and the startup documents in [AGENTS.md](../AGENTS.md). A missing runtime or disassembler tool does not by itself invalidate a separately passed static gate.

## Coordinating function attempts

Use one authoritative checkout for claims. The generated queue is a candidate aid, not proof of ownership. Read definitions and all dated ledgers, reconcile and review exact duplicates, then run `python -m tools.queue next` and verify a complete decoded CFG boundary and provenance before claim. A provisional/incomplete extent is not a verified function. Preserve suspected vendor code; if exact aliasing falls outside the direct-anchor batch rule, log DEDUP_SKIPPED with prior evidence and no helper call. If shared ownership prevents authorship, close BLOCKED with a concrete provenance retry trigger. The history parser accepts legacy middle-dot or pipe delimiters and Markdown backticks, then verifies complete extents and exact hashes before using BLOCKED/PARTIAL spans as deduplication anchors.

Inspect `python -m tools.queue claim --help` for the claim fields. Claim before matching. Keep the attempt ID and owner through closure. Use `release` with a reason for an unused reservation. Use `close` for a concluded attempt, record its evidence in an approved record, and verify the persisted count before assigning another worker. An interrupted owner requires reconciliation against the journal and working evidence before release. Independent clones do not share this lock.

For many claims or closures, run `python -m tools.queue claim-batch batch.json` or `python -m tools.queue close-batch batch.json`. Use `-` instead of a path to read JSON from stdin. The file is a nonempty array of objects. Use the single-command field names with underscores: each claim has `function_id`, `owner`, `attempt_id`, `hypothesis`, `approach`, `toolchain`, `target_sha256`, `evidence_digest`, and `receipt_sha256`; the worker override fields are optional. Each close has `function_id`, `owner`, `attempt_id`, `result`, and `evidence`; MATCH also needs `receipt_path`. Every item must pass the single-item checks before the journal or state changes. The journal publishes the complete batch atomically; replay repairs an interrupted state replacement.

## Word-RAM and COM trace

Run `python -m tools.trace_subcpu_gx` after the static gate and pinned GX bootstrap. Add `--max-frames 130301 --schedule build/runtime/subcpu-trace/run-prompt37-clean/guided-inputs.json --require-unified` for the saved COM_11 boot replay. The hook records 68000, Z80, CDC and CD-graphics Word-RAM writes and mode changes. It maps 2M offsets and recognized 1M linear, dot and cell accesses. Unknown callbacks fail the receipt check. The validator checks both ISO hashes, the request sequence, all BTL word writes, the header copy and any overlapping write. CPU writes are captured before access; device writes are captured after access. A zero-drop receipt proves only the observed COM_11.P to BTL_11.D path. Run the focused Word-RAM trace tests after changes.

For the extended combat proof, use `--max-frames 164600 --schedule build/runtime/subcpu-trace/run-mt_ne21r/guided-inputs.json --require-unified`. The hook has 3145728 event slots. Reject captures with dropped events. Checkpoint screenshots describe only the checkpoint run. Use the clean boot trace for control-flow evidence. Use `tools.combat_trace.extract(run)` with the validated run directory. Compare the encoded result with `reference/combat_evidence.json`. Check the COM, BTL, receipt and schedule hashes before accepting scheduler targets. Keep resume PCs inside existing code as contextual edges. A PC visit alone does not prove all exits or other overlays.

## Victory replay

Run `python -m tools.trace_subcpu_gx --max-frames 171201 --schedule build/runtime/subcpu-trace/run-spipstno/guided-inputs.json --require-unified`. Keep the original run. Each replay gets a new directory. The hook has 3145728 event slots. Check the drop count, the video index and the COM and BTL hashes. Compare the visible scanlines at frames 159000, 159800 and 171200. The runner saves raw libretro frames every 100 frames from 148000. Use the format, pitch and dimensions in trace.json.

Use `tools.victory_trace.extract(run)` on the original run. Encode with `tools.track_f.encode` and compare with reference/victory_evidence.json. Require the pinned boot receipt and schedule. Check the handler immediately after each jump. Use only COM_11 through frame 159000. A sample does not bound all selectors or prove an entire function.

## COM_11 scene and battle paths

Verify the Track F and victory receipts before expanding COM_11. Check the command argument, target table, record write and yield instruction. Decode both branch paths within declared ranges. Reject gaps, conflicting instructions and unmapped calls. Keep indirect exits unresolved. A queue entry requires separate ownership and boundary checks. Never apply this evidence to sibling overlays.

### Scenario 1 second battle

Use the saved run `build/runtime/subcpu-trace/run-7z5dabhf/`. Check the receipt, schedule, event log and memory capture hashes before extracting evidence. The switch at ADV_01.D +149A selects +14B0 for choice zero. Command $26 at +14C6 selects combat index zero. SRUN_A.P +2632 saves the index in $FFBD08. The loader at +015A selects file ID $0132.

Keep the COM_10.P and BTL_10.D proof in `reference/scenario_one_evidence.json`. Verify the image hashes and the zero-drop receipt with `tools.scenario_one`. The BTL header supplies $21074A at $FFCEA2 and $210028 at $FFC40C. The vector edges require continued residency. No sibling inherits this proof.

Record a scheduler target inside matched code as a contextual edge. Verify the image, body, declared range and instruction start. Keep the static entry list unchanged. Never use the envelope to admit a gap. Require an independent proof for a gap target.
