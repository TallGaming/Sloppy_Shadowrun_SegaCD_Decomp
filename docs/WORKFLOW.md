# Workflow

## 0. Hard gates

- Never modify the canonical raw dump or its files. Never delete or overwrite an existing bundle under `_backups`; create a new unique bundle name for each verified checkpoint.
- Preserve suspected Sega/Compile/vendor modules and shared multi-overlay routines. The initial task for these ranges is to mark boundaries and preserve their canonical bytes; do not decompile or author them. Hashing, caller/boundary checks, and mnemonic/size-only ranking metadata do not establish ownership.
- Never report PLANNED work as VERIFIED. Prefer readable, human-commented source where exact matching permits it; explain any encoding constraint that forces another form.
- Read `definitions.md` and every dated pre-park log before selecting work. Keep one authoritative queue checkout. The lead reviews each substantive result and continues after matches and blockers.
- Before queue review, run `python -m tools.queue dedupe --reconcile` to reopen prior batch closures without a direct valid anchor, then preview `python -m tools.queue dedupe`. Apply `python -m tools.queue dedupe --apply` only when candidate bodies are complete decoded CFG extents and exact SHA-256 slices match canonical spans closed PARTIAL or BLOCKED. Batch in the journal and one dated-ledger section; zero parks/helpers. Never anchor on MATCH, NO_MATCH or DEDUP_SKIPPED, and do not skip near-matches or operand variants.
- `python -m tools.queue next` ranks only complete decoded CFG bodies by exact-byte and aligned mnemonic/size uniqueness across all 46 hash-verified executable-bearing files. Follow reachable conditional branches and fallthroughs; BSR/JSR continue at fallthrough without traversing the callee; RTS/RTE/JMP and the next known entry end the body. An incomplete CFG has no candidate hash/signature and is placed in Tier 3 for manual boundary review. CFG and uniqueness are not ownership evidence. Tier 1 requires unique bytes and a unique complete signature; Tier 2 is byte-unique with only within-file recurrence or unavailable/incomplete signature; cross-file recurrence takes Tier 3 precedence.
- Queue claims are required before substantive analysis. Start the active-minute budget at claim time. For an unknown end boundary, claim the `extent-pending` identity and provisional hash, verify the true boundary during the attempt, and correct the same attempt ID if needed. A claim failure or equivalent prior attempt means skip analysis and select another candidate.
- For each substantive attempt, append the outcome, elapsed time, model/effort, evidence, park count, reason, and next hypothesis or retry trigger to the dated ledger. A `DEDUP_SKIPPED` requires a cited prior attempt ID and changes no park count. `NO_MATCH` or `PARTIAL` closes the attempt and increments the park count once by distinct attempt ID. Use the model ladder and cap in `definitions.md`.
- On a verified MATCH, update the dated ledger, `agent.md`, STATUS, MATCHING/PROGRESS and any source manifest immediately, then advance to the next eligible function. On BLOCKED, log a category and observable retry trigger and continue with unaffected work.
- Batch routine summary-document updates and full-history backup checkpoints every five substantive reviews or immediately on a verified MATCH. Exact-duplicate batches update only the queue journal and dated ledger; do not write a HANDOFF/STATUS/PROGRESS paragraph or bundle per `DEDUP_SKIPPED`. Summary documents still report the aggregate batch at the next checkpoint.

Definition of done for the first milestone: manifest verification, reproducible inventory, exact pilot component, exact reinserted ISO, full canonical ISO hash, successful Japanese-BIOS boot, and trace evidence that the pilot executes.

The manifest identifies enrolled ranges and sources. The generated inventory records discovered entries, including unknown ownership; queue entries are candidates, not a complete-function denominator. Run `python -m tools.build_function_queue --check` after enrollment. HANDOFF sets priorities; STATUS separates verified results from open questions; dated ledgers retain attempts. Runtime traces prove execution only for captured instructions.

## 1. Reference and inventory

Run `python -m tools.baseline verify`. Inventory directly from the immutable ISO, recording name, LBA, length, hash, and classification. Targeted extracts go under ignored `extracted/`. Do not dump unrelated assets into logs or Git.

## 2. Provenance boundary

Classify code as confirmed vendor, suspected vendor, game-authored, or unknown. Claims require byte/source matches, authoritative documentation, or targeted tracing; filenames and generic hardware access are insufficient. Preserve confirmed and suspected vendor bytes.

## 3. Per-unit source loop

Confirm boundaries and references; write readable source/data; build with a pinned command; compare exact bytes; explain mismatches; update status. C is preferred later where feasible, but assembly is required when matching or architecture makes C unsuitable. On MATCH, enroll and continue immediately. On NO_MATCH/PARTIAL, increment the park count, log the next hypothesis, and move to the next eligible function.

## 4. Reinsertion and exactness

Run `python -m tools.baseline reintegrate` to fresh-build and create the ignored disc set, then `python -m tools.baseline gate --static` to verify component location, all non-target bytes, total length, filesystem geometry, zero tail, companion tracks/CUE, and whole-ISO SHA-256. A static pass is not runtime or milestone completion; plain `gate` also performs a fresh runtime qualification.

## 5. Runtime

Use the user-supplied Japanese BIOS outside Git. Run `python -m tools.runtime_probe` first to fresh-gate the rebuilt disc and verify read-only GDB control at the initial BIOS stop. Run `python -m tools.qualify_headless_blastem` for raw ConPTY evidence from the locked true-headless tool. `python -m tools.prove_pilot_runtime` allows BIOS initialization and the first normal Start pulse before installing a game-RAM breakpoint, then uses continuous execution under fixed frame/wall limits. `python -m tools.compare_sub_observer` is diagnostic only: it proves that main gate MMIO at reset causes the false RET-to-DMNA transition, while no MMIO and Sub-only observations do not. Never treat debugger MMIO as passive. `python -m tools.bootstrap_genesis_plus_gx` fetches and verifies the pinned official GX source and w64devkit (and the general bootstrap invokes it); existing mismatches are rejected. `python -m tools.qualify_genesis_plus_gx` fresh-gates the disc, builds the pinned GX commit in an isolated run directory, and runs normal Start/C/Start/A inputs. It checks current BIOS and media before and after, matches captured main RAM against the full canonical overlay and fresh authored pilot, validates the actual filtered PC/opcode trace and delivered inputs, and binds artifacts in a receipt. `python -m tools.baseline gate` executes this qualification after all static checks rather than trusting a previous receipt. Runtime proof cannot substitute for byte identity, and BIOS progress alone is not game boot or pilot proof.

## 6. Git and records

Commit coherent verified checkpoints. After five substantive reviews or immediately after a verified MATCH, update STATUS and the three-line PROGRESS checkpoint, keep HANDOFF to three actionable priorities, and create and verify a new full-history bundle. A deterministic DEDUP batch changes only the journal and dated ledger until that summary checkpoint. Never overwrite bundles or use `verified-N` labels until the relevant gates pass.

## Reviewing and publishing gate evidence

Run `python -m tools.verify_receipts` from a full-history clone to check the committed evidence against its historical manifest and source. This check requires Git and Python. Reproducing the observations requires the pinned toolchain and configured local inputs.

Commit the verified source and manifest first. Run `python -m tools.baseline gate` on that revision, then `python -m tools.verify_receipts --write-current`. Commit the resulting revision directory in the following checkpoint. The natural trace covers the historical pilot. Record execution evidence for another function only when the capture actually enters its range.

## Starting work in a fresh agent environment

Start helpers in the shared checkout named in `AGENTS.md`. It is the only authoritative queue checkout: the lead creates and closes each claim there, and a helper uses the same checkout and attempt ID for bounded read-only work without opening a second claim. Queue locks are local to a checkout; never split claims across clones. Before dispatch, synchronize the latest canonical queue state, attempt journal, and relevant docs into the shared checkout. After each substantive close, append the dated ledger. Create and verify a new bundle after five substantive reviews or immediately on MATCH, import it into the canonical workstation checkout, then synchronize the committed queue state and docs back to the shared checkout. A deterministic DEDUP batch updates only the journal and dated ledger until that checkpoint. The shared checkout carries 46 executable-bearing candidate files under ignored `extracted/full/files/`, verified against `reference/inventory.json`; preserve them and check hashes before analysis. The canonical checkout stores the full ISO, BIOS, and build products. Review helper commits, transfer them with a verified full-history bundle, and run gates that need local inputs in the canonical checkout. First confirm `git status --short --branch` points at the expected checkout, then run `python -m tools.doctor` and read the startup documents listed in `AGENTS.md`. A missing BIOS prevents local runtime gates, but static/source work and historical receipt verification can continue where inputs permit.

## Coordinating function attempts

Use one authoritative checkout for claims. The generated queue is a candidate aid, not proof of ownership. Read definitions and all dated ledgers, reconcile and review exact duplicates, then run `python -m tools.queue next` and verify a complete decoded CFG boundary and provenance before claim. A provisional/incomplete extent is not a verified function. Preserve suspected vendor code; if exact aliasing falls outside the direct-anchor batch rule, log DEDUP_SKIPPED with prior evidence and no helper call. If shared ownership prevents authorship, close BLOCKED with a concrete provenance retry trigger.

Inspect `python -m tools.queue claim --help` for the claim fields. Claim before matching. Keep the attempt ID and owner through closure. Use `release` with a reason for an unused reservation. Use `close` for a concluded attempt, append the dated ledger entry, and verify the persisted count before assigning another worker. An interrupted owner requires reconciliation against the journal and working evidence before release. Independent clones do not share this lock.
