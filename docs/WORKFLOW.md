# Workflow

## 0. Hard gates

- Never modify the canonical reference files.
- Never report PLANNED work as VERIFIED.
- Never reconstruct vendor-library bytes. Preserve suspected modules until provenance is resolved.
- Keep authored source readable and commented. Exact byte matching has priority; document every awkward source/assembly form needed for it.
- Use exactly one `gpt-5.6-sol` worker and coordinator review for each step; no additional workers.
- Stop after the assigned checkpoint. New scope or external artifacts require explicit direction.

Definition of done for the first milestone: manifest verification, reproducible inventory, exact pilot component, exact reinserted ISO, full canonical ISO hash, successful Japanese-BIOS boot, and trace evidence that the pilot executes.

## 1. Reference and inventory

Run `python -m tools.baseline verify`. Inventory directly from the immutable ISO, recording name, LBA, length, hash, and classification. Targeted extracts go under ignored `extracted/`. Do not dump unrelated assets into logs or Git.

## 2. Provenance boundary

Classify code as confirmed vendor, suspected vendor, game-authored, or unknown. Claims require byte/source matches, authoritative documentation, or targeted tracing; filenames and generic hardware access are insufficient. Preserve confirmed and suspected vendor bytes.

## 3. Per-unit source loop

Confirm boundaries and references; write readable source/data; build with a pinned command; compare exact bytes; explain mismatches; update status. C is preferred later where feasible, but assembly is required when matching or architecture makes C unsuitable.

## 4. Reinsertion and exactness

Run `python -m tools.baseline reintegrate` to fresh-build and create the ignored disc set, then `python -m tools.baseline gate --static` to verify component location, all non-target bytes, total length, filesystem geometry, zero tail, companion tracks/CUE, and whole-ISO SHA-256. A static pass is not runtime or milestone completion; plain `gate` fails until current runtime proof exists.

## 5. Runtime

Use the user-supplied Japanese BIOS outside Git. Run `python -m tools.runtime_probe` first to fresh-gate the rebuilt disc and verify read-only GDB control at the initial BIOS stop. Run `python -m tools.qualify_headless_blastem` for raw ConPTY evidence from the separately locked true-headless tool; its guarded launcher requires a positive `-b` frame budget and targets the canonical-named rebuilt CUE. Record BIOS/disc/emulator/config hashes, exact normal inputs, boot evidence, loaded-overlay identity, breakpoint/step evidence for pilot execution, and observed behavior. Runtime proof cannot substitute for byte identity, and a BIOS reset-vector stop alone is not game boot proof.

## 6. Git and records

Commit coherent verified checkpoints. Update `docs/STATUS.md`, append exactly three progress lines, maintain three queued tasks, and record matching/stuck evidence. After each valid commit, create and verify a full bundle under the approved backup directory. Do not use `verified-N` tags until all relevant gates are satisfied.
