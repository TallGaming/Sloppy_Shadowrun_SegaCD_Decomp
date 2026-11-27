# Workflow

## 0. Hard gates

- Never modify the canonical reference files.
- Never report PLANNED work as VERIFIED.
- Never reconstruct vendor-library bytes. Preserve suspected modules until provenance is resolved.
- Keep authored source readable and commented. Exact byte matching has priority; document every awkward source/assembly form needed for it.
- The lead uses the worker ladder and budgets in [definitions.md](definitions.md), reviews evidence, and immediately advances the queue. Function attempts, parks, and escalations go in the dated ledger indexed by [agent.md](../agent.md). A worker returns at its assigned checkpoint; the lead continues unattended.

Definition of done for the first milestone: manifest verification, reproducible inventory, exact pilot component, exact reinserted ISO, full canonical ISO hash, successful Japanese-BIOS boot, and trace evidence that the pilot executes.

## 1. Reference and inventory

Run `python -m tools.baseline verify`. Inventory directly from the immutable ISO, recording name, LBA, length, hash, and classification. Targeted extracts go under ignored `extracted/`. Do not dump unrelated assets into logs or Git.

## 2. Provenance boundary

Classify code as confirmed vendor, suspected vendor, game-authored, or unknown. Claims require byte/source matches, authoritative documentation, or targeted tracing; filenames and generic hardware access are insufficient. Preserve confirmed and suspected vendor bytes.

## 3. Per-unit source loop

Confirm boundaries and references; write readable source/data; build with a pinned command; compare exact bytes; explain mismatches; update status. C is preferred later where feasible, but assembly is required when matching or architecture makes C unsuitable.

## 4. Reinsertion and exactness

Run `python -m tools.baseline reintegrate` to fresh-build and create the ignored disc set, then `python -m tools.baseline gate --static` to verify component location, all non-target bytes, total length, filesystem geometry, zero tail, companion tracks/CUE, and whole-ISO SHA-256. A static pass is not runtime or milestone completion; plain `gate` also performs a fresh runtime qualification.

## 5. Runtime

Use the user-supplied Japanese BIOS outside Git. Run `python -m tools.runtime_probe` first to fresh-gate the rebuilt disc and verify read-only GDB control at the initial BIOS stop. Run `python -m tools.qualify_headless_blastem` for raw ConPTY evidence from the locked true-headless tool. `python -m tools.prove_pilot_runtime` allows BIOS initialization and the first normal Start pulse before installing a game-RAM breakpoint, then uses continuous execution under fixed frame/wall limits. `python -m tools.compare_sub_observer` is diagnostic only: it proves that main gate MMIO at reset causes the false RET-to-DMNA transition, while no MMIO and Sub-only observations do not. Never treat debugger MMIO as passive. `python -m tools.bootstrap_genesis_plus_gx` fetches and verifies the pinned official GX source and w64devkit (and the general bootstrap invokes it); existing mismatches are rejected. `python -m tools.qualify_genesis_plus_gx` fresh-gates the disc, builds the pinned GX commit in an isolated run directory, and runs normal Start/C/Start/A inputs. It checks current BIOS and media before and after, matches captured main RAM against the full canonical overlay and fresh authored pilot, validates the actual filtered PC/opcode trace and delivered inputs, and binds artifacts in a receipt. `python -m tools.baseline gate` executes this qualification after all static checks rather than trusting a previous receipt. Runtime proof cannot substitute for byte identity, and BIOS progress alone is not game boot or pilot proof.

## 6. Git and records

Commit coherent verified checkpoints. Update `docs/STATUS.md`, append exactly three progress lines, maintain three queued tasks, and record matching/stuck evidence. After each valid commit, create and verify a full bundle under the approved backup directory. Do not use `verified-N` tags until all relevant gates are satisfied.
