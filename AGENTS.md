# Shadowrun Sega CD matching project

## Start a session

Work from the tracked repository root. The canonical workstation checkout is `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`; the shared queue checkout is `C:\Users\Yellow\Documents\Codex\ShadowrunAgentWorkspace`. Keep all queue claims in the shared checkout, review its commits, and transfer verified full-history bundles to the canonical checkout when local ISO/BIOS inputs or gates are needed. Never overwrite an existing bundle. Run `python -m tools.doctor`, then read [the handoff](docs/HANDOFF.md), the tail of [progress](docs/PROGRESS.md), [status](docs/STATUS.md), [workflow section 0](docs/WORKFLOW.md), and [definitions](docs/definitions.md). The canonical raw dump is a read-only reference and the Japanese BIOS remains outside Git. The shared checkout contains 46 inventory-hash-verified executable-bearing files under ignored `extracted/full/files/`; do not change them.

## Goal

Reconstruct game-authored Shadowrun Sega CD code with human-readable, well-commented source and exact component and whole-ISO matching. Preserve all bytes outside verified enrolled ranges. The four-file Japanese dump is the canonical byte reference, including its 450 trailing zero sectors. The first pass on suspected Sega, Compile, and shared-library/template code is to identify and mark boundaries and preserve canonical bytes; do not decompile or author those routines.

## Hard rules

- Run natively on Windows. Use WSL only for Linux tools the project actually requires.
- Never modify `D:\Shasowrun Sega CD Decomp\Shadowrun (1996)(Compile)(NTSC)(JP)[!]` or files inside it.
- Never delete or overwrite existing bundles in `D:\Shasowrun Sega CD Decomp\_backups`; use a new unique filename and verify each new bundle.
- Preserve suspected vendor modules (`MSCDM.BIN`, `MSCDS.BIN`) and multi-overlay shared routines. Hashing, exact-byte comparison, boundary evidence, callers, and the queue's mnemonic/size-only signature scan do not authorize source reconstruction.
- Keep authored source readable and commented unless a clearer form prevents exact matching; document any necessary encoding choice.
- Keep the BIOS, extracts, builds, local paths, and scratch files out of Git. Never label a planned gate as verified.

## Mandatory queue loop

1. Confirm the checkout and read the session documents and all dated pre-park logs before selecting a function.
2. Run `python -m tools.queue dedupe --reconcile` to reopen any earlier batch closure without a direct PARTIAL/BLOCKED byte anchor. Then run `python -m tools.queue dedupe` to review the exact-byte batch plan. Apply it with `python -m tools.queue dedupe --apply` only after confirming it uses verified exact slices directly anchored to PARTIAL/BLOCKED spans. This closes exact aliases in one journal/ledger batch, with zero helper calls and zero parks. Never use a prior DEDUP_SKIPPED as an anchor or auto-close near-matches or operand variants.
3. Run `python -m tools.queue next`. Candidates are ranked by exact-byte and aligned mnemonic/size uniqueness across all 46 verified executable-bearing files: Tier 1, unique bytes and unique complete signature; Tier 2, unique bytes with only within-file signature recurrence or an unavailable/incomplete signature; Tier 3, exact bytes or complete signature recurring in two or more files. Cross-file recurrence takes Tier 3 precedence. Within tiers, SRUN_A, SRUN_M, SRUN_S, SRUN_X precede COM overlays. A provisional extent is not a verified function boundary; confirm it before treating its score or bytes as function evidence.
4. Check prior attempts, obtain the authoritative queue claim, then use the model and active-minute budget in [definitions](docs/definitions.md). Record each substantive outcome and next hypothesis in that date's pre-park ledger. Do not call a helper for a known exact duplicate. Do not repeat a logged approach without new evidence.
5. On MATCH, record durable byte/source evidence, update the index and status, remove only that function's active notes, and continue. On BLOCKED, log a testable retry trigger and continue to another eligible function.
6. Batch routine summary-document updates and backup checkpoints after five substantive reviews or immediately on a verified MATCH. `DEDUP_SKIPPED` batch processing updates only the queue journal and dated ledger; do not generate one summary paragraph or bundle per duplicate. Preserve the dated audit trail. Continue after a MATCH or local blocker; stop only when all eligible functions are matched or one external blocker prevents all remaining work.

## Documentation index

[agent.md](agent.md) is the central index for every project document, procedure, queue record, and dated pre-park ledger. Update it when a document is added, a procedure changes, or a match is accepted.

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
python -m tools.build_function_queue --check
python -m unittest discover -s tests -q
```

`python -m tools.doctor --full` runs the full unit suite and static whole-disc checks. Run `python -m tools.baseline gate --static` separately when the checkpoint requires an explicit static gate result. The full runtime gate is separate and requires the configured BIOS/emulator inputs.
