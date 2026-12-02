# Shadowrun Sega CD — assembly reconstruction and code map

A readable, byte-exact Motorola 68000 assembly reconstruction of the Japanese
1996 Compile release of **Shadowrun** for Sega CD. This repository publishes the
maintained assembly, build and verification tools, discovery catalogs, mapping
metadata, attempt history, and documentation so another contributor can continue
the assembly matching.

**Checkpoint: 2026-12-02 — 238 verified authored units, 24,244 bytes.** Those units
cover **222 of 3,320 exact-distinct catalog bodies**, leaving **3,098**. This is an
incomplete research project. It is not a complete game build, translation, or N64
port. Building a complete disc requires your own matching original disc inputs;
the tools preserve the original bytes outside enrolled source ranges.

No game disc, extracted game modules, music, graphics, BIOS, RAM dumps, save
states, or rebuilt game is distributed here. See [publication scope](docs/PUBLICATION.md)
and [rights and third-party notices](NOTICE.md).

## True scope: instances versus distinct functions

The often-quoted **21,479 entries count each overlay's copy separately**. They
reduce to **3,320 exact-distinct bodies (328,340 bytes, about 328 KB)**. After
normalizing load-address operands and internal branch targets, the audit finds
about **2,074 distinct shapes (186,158 bytes, about 186 KB)**. About **1,100** shapes
are a common engine repeated across the overlays.

These are different denominators, not competing completion totals. The exact
figures describe the current catalog. Some boundaries, entry roots, indirect
control flow, residual code/data, and ownership remain unresolved, so 3,320 is
not a proven count of every executable function in the game. Address-normalized
shapes are an approximate work estimate, not proof that differently linked
routines can be merged without checking their operands and context.

| Group | Exact-distinct total | Matched | Left |
|---|---:|---:|---:|
| Unique to one SRUN file | 455 | 151 | **304** |
| Unique to one COM overlay | 1,322 | 70 | **1,252** |
| Shared between SRUN files | 14 | 1 | **13** |
| Shared engine across COM overlays | 1,364 | 0 | **1,364** |
| Shared kernel in both SRUN and COM | 165 | 0 | **165** |
| **Total** | **3,320** | **222** | **3,098** |

The exact-distinct remainder is **307,116 body bytes**. With address-only copies
merged, roughly **1,850 shapes remain** (the audit estimate is 1,853), about
**165 KB**. The **238 authored units map to 222 exact body groups** because a few
units do not align one-to-one with the catalog's function boundaries. Do not
subtract 238 directly from 3,320 or use 24,244 source-range bytes as the matched
exact-body byte count.

The corpus strongly indicates **hand-written 68000 assembly**, including the
vendor modules. The audit found no detectable C-compiler ABI footprint: no
`LINK`/`UNLK` frames, ordinary stack-argument convention, or caller stack cleanup
in the measured game bodies. Coroutine return-address pops, carry-flag status,
and branches into other bodies are pervasive. The measured share of compiled C
is effectively zero; the original assembler's identity is not established.
These are evidence-based origin findings, not recovered original source or a
formal proof about every byte. See the [origin/toolchain audit](docs/C_MIGRATION_PLAN.md).

## The repeated engine is remaining work

`MSCDM.BIN` and `MSCDS.BIN` are Compile's shared Mega-CD sound/CD driver:
**17 catalog functions, 8,846 file bytes (about 8.8 KB)**, with cross-title byte
matches against Robo Aleste. They are already excluded from the 21,479 game-entry
count. Their source is not reconstructed here. The Sega BIOS is also excluded;
it is not on the game disc.

For the **game-authored assembly-matching target**, those vendor modules and the
BIOS can stay outside the authored scope. They still need execution mapping for
a complete static-recompilation port; their unresolved load bases are not
permission to ignore them in that project.

The repeated **COM engine plus SRUN/COM kernel is 1,529 exact-distinct bodies,
117,340 bytes (about 117 KB)**. It is **not a proven external library**. The scoped
comparisons did not establish this engine as shared code from Robo Aleste,
Shining Force CD, Final Fight CD, or After Burner III. Shadowrun-specific engine
code linked into each overlay is the working inference; a failed comparison is
not proof of ownership.

Those rows are at zero authored matches because the existing rules preserve
multi-overlay shared routines. Zero does not mean they are irrelevant, already
implemented, or safely removable. Future shared-code matching needs an explicit
scope/provenance decision. For exact duplicates, one reviewed source can serve
multiple overlay instances; address-dependent variants still need separate
build and byte verification at every enrolled site. That reuse reduces repeated
writing, not the validation requirement.

Two useful estimates for continuing the catalog work are:

- **Current game-specific eligibility:** 1,569 exact-distinct bodies left (about
  1,570), or roughly 770 after address normalization.
- **Full game-code coverage, including the repeated engine:** 3,098 exact-distinct
  bodies left (about 3,100), or roughly 1,850 after normalization.

The full-game target would require reviewing the current shared-code
preservation policy; this publication does not silently relax it.

## Where to start

| Path | Purpose |
|---|---|
| [src/units/](src/units/) | 237 readable, commented assembly units |
| [src/pilot/](src/pilot/) | The original 734-byte controller pilot |
| [reference/manifest.json](reference/manifest.json) | Enrolled source ranges, target hashes, addresses, and canonical input identity |
| [agent.md](agent.md) | Full source index and document/attempt-log index |
| [docs/ASM_HANDOFF.md](docs/ASM_HANDOFF.md) | Steps and constraints for a new matching contributor |
| [docs/FLAG_EVIDENCE.md](docs/FLAG_EVIDENCE.md), [docs/PRAGMAS.md](docs/PRAGMAS.md) | Verified assembler behavior and exact-encoding choices |
| [docs/MATCHING.md](docs/MATCHING.md), [dated ledgers](agent.md#dated-attempt-logs) | Prior outcomes, evidence, failed approaches, and retry triggers |
| [reference/function_queue.json](reference/function_queue.json), [queue journal](config/function_queue_attempts.jsonl) | Candidate inventory and historical outcomes; candidates are not proven functions |
| [reference/ghidra_function_discovery.json](reference/ghidra_function_discovery.json) | Schema-2 function/body/XREF metadata |
| [docs/CODE_MAP_BRIEF.md](docs/CODE_MAP_BRIEF.md), [reference/code_map.json](reference/code_map.json) | Entry, code/data, indirect-site, and unresolved mapping evidence |
| [reference/code_map_pc_lists/](reference/code_map_pc_lists/) | Per-image entry-root and instruction-PC text lists |
| [tools/](tools/), [tests/](tests/) | Builders, comparisons, queue/census/mapping tools, and regression tests |
| [reference/receipts/](reference/receipts/), [static checkpoints](reference/static-checkpoints/) | Compact historical evidence; raw runtime captures stay local |

The supplied Git history is retained so historical source/manifest receipts can
be checked. Some historical documents name the maintainer's D: and C: paths;
those are workstation records, not required locations for a fresh clone.

## Build and verify on Windows

The qualified environment uses native Windows, Python **3.13.14**, and Git for
Windows. Requirements pin Capstone **5.0.7** and pywinpty **3.1.2**. Runtime and
assembler tool identities are pinned in `config/*lock.json`; see
[TOOLCHAIN.md](docs/TOOLCHAIN.md). Other Python/platform versions are not qualified.

Clone the full history, then work at the repository root:

```powershell
git clone https://github.com/TallGaming/Sloppy_Shadowrun_SegaCD_Decomp.git
cd Sloppy_Shadowrun_SegaCD_Decomp
python -m pip install -r requirements.txt
Copy-Item config/local.paths.example.json config/local.paths.json
```

Edit ignored `config/local.paths.json` to point at your own original disc set, an
existing backup directory, and your legally obtained Japanese BIOS if running
emulators. Do not commit that local configuration. Canonical identity is in
[REFERENCE.md](docs/REFERENCE.md) and the manifest; a different release or track
layout must not be relabeled as the verified reference. Raw-disc provenance is
unresolved: the supplied file set is the matching reference, not a verified
original mastering dump.

**Canonical data-track SHA-256:**

```text
ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2
```

Fetch the pinned dependencies separately, then verify inputs and assemble:

```powershell
python -m tools.bootstrap_tools
python -m tools.doctor
python -m tools.baseline verify
python -m tools.baseline inventory
python -m tools.baseline extract
python -m tools.baseline build-pilot
python -m tools.baseline gate --static
```

The static gate fresh-builds enrolled source, compares each range against the
canonical input, reinserts only accepted ranges, and verifies whole-ISO byte
identity. It preserves all unrelated bytes. It is **not** runtime proof.
`build-pilot` can assemble the authored pilot without reading the game; canonical
comparison and whole-disc reconstruction require your local originals. Tools
that need a BIOS or backup bundle will report missing local prerequisites until
you configure them. Public cloning does not reproduce unpublished RAM captures.

Additional checks with the required local inputs configured:

```powershell
python -m tools.verify_receipts
python -m tools.build_function_queue --check
python -m tools.function_census --check
python -m tools.code_map --check
python -m tools.doctor --full
```

`verify_receipts` checks committed historical source/manifest evidence using Git
history; it does not rerun historical emulation. The full doctor runs the unit
suite and static gate. The last publication checkpoint passed **169 tests** and
the explicit static gate with the canonical SHA-256 above. Full runtime `gate`
is separate and uses the pinned Genesis Plus GX core with normal inputs; it is
not needed just to read or extend assembly source. Runtime evidence is positive
only and never proves unobserved code is unreachable.

## Continuing assembly matching

Start with [ASM_HANDOFF.md](docs/ASM_HANDOFF.md), [AGENTS.md](AGENTS.md),
[definitions](docs/definitions.md), and the dated logs. Review the manifest before
choosing a span. `python -m tools.queue next` previews the next candidate without
claiming it; take an explicit claim in the one authoritative queue for your
work before substantive analysis. Read the earlier outcomes and only retry a
blocked attempt when its recorded trigger changes. Ready Tier 1/2 candidates are currently
exhausted; remaining Tier 3 work needs new evidence/discovery or a reviewed scope
decision, rather than treating a queue preview as authoring permission.

A match means readable maintained assembly, independently built with the pinned
assembler, exact canonical bytes, sound CFG boundaries, manifest enrollment, and
an integrated static gate. Original-byte `incbin` blocks, raw opcode dumps,
approximate behavior, or a matching first basic block are not substitutes.
Document unknown field meanings as unknown and keep ownership inferences labeled.

**The maintainer's local assembly loop was paused on 2026-12-02** to map code for a
native Nintendo 64 static-recompilation investigation. This repository preserves
that checkpoint and explicitly supports another contributor continuing the
assembly track. Historical pause notices describe that local direction; they
do not mean the assembly is finished. The current publication performs no new
matching and changes no accepted assembly or manifest ranges.

## Mapping track and known gaps

The measured baseline is **72,543 distinct (CPU, PC, full instruction bytes)
keys**. The partial map after discovery has **73,213** known-runtime keys and
exports **22,839 entry PCs** over 44 runtime-based images. Entry roots and all
known instruction PCs are separate exports. Neither is a complete guarded
recompiler recipe or proof that generated code fits the N64's 8 MB memory.

Remaining mapping work includes **1,495 unresolved indirect control sites**,
nine unresolved direct targets, **3,452 unsupported original catalog roots**,
and **733,948 unknown bytes** across 46 images. Seventeen vendor entries retain
file offsets because their execution CPU/load bases are unresolved. Eleven
qualified historical captures observed 35 catalog instruction keys; their narrow
coverage is not full-game execution coverage. Every open item has a reason and
retry trigger in the map. See the [brief](docs/CODE_MAP_BRIEF.md) for per-file
unknown-byte counts and the [mapping ledger](docs/code-map-2026-12-02.md).

The longer-term investigation targets a native **N64 port**, using 68000-to-C
static recompilation and later libdragon integration, without a PC-port target.
No working port is claimed. Assembly matching remains a useful independent
preservation and documentation track.

## Contributions and redistribution

Contribute source, symbols, reviewed boundaries, tests, and reproducible evidence.
Keep original media, BIOS, extracted modules, art/audio, rebuilt discs, memory
snapshots, credentials, and local paths configuration out of commits and Git
history. Keep third-party tools outside the tree and respect their own licenses.

No blanket license is asserted over the original game or reconstructed game
code. A general license for project-authored contributions has not been selected;
publication is not a claim to the underlying game's rights. Read [NOTICE.md](NOTICE.md)
before reuse or redistribution. For a matching contribution, include the source,
identity and boundaries, byte-verification result, static-gate result, and any
remaining inference or runtime limitation. Do not publish copyrighted input
files as evidence.
