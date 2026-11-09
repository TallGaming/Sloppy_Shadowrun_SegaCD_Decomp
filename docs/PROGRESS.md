# Progress

## 2026-11-09 — repository foundation

State: created and staged the fixed tracking set, manifest, ignored local paths, and baseline CLI.
Evidence: unrelated-directory verification passed for all four canonical files, geometry, WAVs, CUE, and zero tail.
Next: inventory and extraction remained PLANNED; the user later supplied repository-local Git identity.

## 2026-11-09 — inventory and extraction

State: implemented strict ISO9660 inventory/classification and ignored byte-preserving extraction.
Evidence: reconciled 1,211 files and 46 executable candidates; deterministic inventory and all extracted extent hashes passed.
Next: authorized toolchain/emulator setup is queued; vendor boundaries and pilot runtime semantics remain unresolved.

## 2026-11-09 — native tool qualification

State: pinned project-local vasm, scdtools, Git Perl, Capstone, and BlastEm; prepared a guarded Japanese-region debugger configuration.
Evidence: the 34-byte encoding fixture, nonzero-origin placement, negative mismatch, and scdtools/vasm byte-identical round trip passed.
Next: author the reviewed pilot; repository identity and the Japanese BIOS were supplied later.

## 2026-11-09 — authored controller pilot

State: authored the labeled/commented SRUN_A controller and implemented source-only build plus separate canonical-slice verification.
Evidence: 734 bytes (620 code/114 data) match SHA-256 `b45216f1351a869f9cb97aa9d6e54b3307a75b989cd0f7d494977681e838a115` at disc `0x73102A`; ten tests pass.
Next: implement reinsertion/whole-ISO gates; the BIOS is now locally configured, but gameplay semantics and runtime execution remain unverified.

## 2026-11-09 — pilot pipeline correction

State: separated source-only assembly status from canonical match status and isolated all test artifacts from production build outputs.
Evidence: a same-size table mutation reports exact pilot/file/disc mismatch offsets; the fresh production receipt remains matched and binds the raw source hash.
Next: Step 4 was coordinator-accepted; create the initial commit/bundle, then implement exact reinsertion and static whole-disc gates.
