# Workflow

## 0. Hard gates

- Never modify the canonical reference files.
- Never report PLANNED work as VERIFIED.
- Never reconstruct vendor-library bytes. Preserve suspected modules until provenance is resolved.
- Keep authored source readable and commented. Exact byte matching has priority; document every awkward source/assembly form needed for it.
- The lead follows selection, escalation and continuous-operation rules in definitions.md, reviews evidence, and immediately advances the queue. Dispatch the model and effort assigned by the park-count ladder. Attempts, parks and escalations go in the dated ledger indexed by agent.md. Never pause for confirmation; log a blocked function and dispatch the next eligible function.
- For each queued function, obtain its queue claim before substantive analysis begins. Start the attempt budget at claim time. If the end boundary is not yet known, claim the `extent-pending` start identity using a provisional byte-window hash up to the next independently listed candidate in the same file, or to end-of-file when no later candidate exists; verify the real boundary during the attempt and append a correction with the confirmed function hash if it differs. A corrected `CLOSE` reuses the same `attempt_id`; park counts use distinct attempt IDs, so one attempt never adds a second park. If the claim fails because another agent owns the function or an equivalent attempt already exists, do not analyze it; record the deduplication/block outcome and select another eligible function.
- If prior evidence already proves the candidate's exact bytes and extent, close it as `DEDUP_SKIPPED`, cite the prior attempt ID and matching offset in the dated ledger, and do not spend an attempt budget. A dedup-skipped identity stays closed in the queue until its evidence digest changes; it does not increment park counts.
- After `NO_MATCH` or `PARTIAL`, close the current attempt so `next` advances to another candidate. The identity can be retried later with a materially different experiment; the queue rejects an identical dedup key, and the recorded park count carries forward.
- Log every attempt with the current schema. Parks 0–2 use GPT-6 Luna medium for 10 active minutes. Parks 3–5 use GPT-6 Luna max for 30 active minutes. Park 6 onward uses GPT-6.1 Terra max for 30 active minutes until MATCH.

Definition of done for the first milestone: manifest verification, reproducible inventory, exact pilot component, exact reinserted ISO, full canonical ISO hash, successful Japanese-BIOS boot, and trace evidence that the pilot executes.

The manifest identifies enrolled ranges and their sources. The generated candidate inventory records discovered entries, including candidates of unknown ownership. Run `python -m tools.build_function_queue --check` after enrollment to detect stale discovery data. HANDOFF sets priorities; STATUS distinguishes verified results from open questions. The dated ledger preserves attempt history. A full runtime gate observes execution only for instructions captured by its hook.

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

Commit coherent verified checkpoints. Update `docs/STATUS.md`, append exactly three progress lines, maintain three queued tasks, and record matching/stuck evidence. After each valid commit, create and verify a full bundle under the approved backup directory. Do not use `verified-N` tags until all relevant gates are satisfied.

## Reviewing and publishing gate evidence

Run `python -m tools.verify_receipts` from a full-history clone to check the committed evidence against its historical manifest and source. This check requires Git and Python. Reproducing the observations requires the pinned toolchain and configured local inputs.

Commit the verified source and manifest first. Run `python -m tools.baseline gate` on that revision, then `python -m tools.verify_receipts --write-current`. Commit the resulting revision directory in the following checkpoint. The natural trace covers the historical pilot. Record execution evidence for another function only when the capture actually enters its range.

## Starting work in a fresh agent environment

Start helpers in the shared clone path in `AGENTS.md`. The shared helper checkout named in AGENTS.md is the only authoritative queue checkout: the lead creates and closes each claim there, and the helper uses the same checkout and attempt ID for bounded read-only work without opening a second claim. Queue locks are local to a checkout; never split claims across clones. Before dispatch, synchronize the latest canonical queue state, attempt journal and relevant docs into the shared clone. After closure, create and verify a checkpoint bundle, import it into the canonical workstation checkout, then synchronize the committed queue state and docs back to the shared clone before selecting the next function. The shared checkout carries the 46 executable-bearing candidate files under ignored `extracted/full/files/`, verified against `reference/inventory.json`; preserve them and check hashes before analysis. The canonical workstation checkout stores the full ISO, BIOS and build products. Review helper commits, transfer them to the canonical checkout using a verified full-history bundle, and continue there for gates that need local inputs. First confirm `git status --short --branch` points at the expected checkout. Then run `python -m tools.doctor` and read the files in the order listed at the top of `AGENTS.md`. A missing BIOS prevents local runtime gates, but historical receipts can still be verified and static/source work can continue where inputs permit.

## Coordinating function attempts

Use one authoritative checkout for claims. The queue is a direct-call candidate aid, not proof of game ownership. Check candidate ownership and all dated logs. If `next` returns an exact previously screened alias, inspect its bounded bytes and caller, close it as DEDUP_SKIPPED, and preserve the bytes. If a materially new unknown/shared entry remains unattributed, close it as BLOCKED with a concrete provenance retry trigger. Read the definitions, handoff and every dated pre-park log before selecting a target. Run `python -m tools.queue next` for a direct candidate. Check its bounds and provenance before treating it as game code. For table entries, record the pointer slot, resolved address and extent evidence. Keep suspected vendor code intact.

Inspect `python -m tools.queue claim --help` for the claim fields. Claim before matching. Keep the attempt ID and owner through closure. Use `release` with a reason for an unused reservation. Use `close` for a concluded attempt, append the dated ledger entry, and verify the persisted count before assigning another worker. An interrupted owner requires reconciliation against the journal and working evidence before release. Independent clones do not share this lock.
