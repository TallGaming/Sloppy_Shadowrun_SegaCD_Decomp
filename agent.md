# Shadowrun source and record index

Start with [AGENTS.md](AGENTS.md), the authoritative [Document Index](AGENTS.md#document-index), [handoff](docs/HANDOFF.md), [progress](docs/PROGRESS.md), [status](docs/STATUS.md), [workflow](docs/WORKFLOW.md) and [definitions](docs/definitions.md). Use one authoritative checkout and its local queue. Do not create Markdown without user approval and an index entry.

## Active direction

**Assembly Matching + Integrated Code Mapping** is active. The 2026-12-02 N64-only pause is historical. The strict M68000 [code map](reference/code_map.json) remains partial. Permanently preserve `MSCDM.BIN` and `MSCDS.BIN` without authoring, enrollment or decompilation. Shared game code is eligible after CFG and non-vendor provenance checks; verify each occurrence and the whole ISO.

## Current matching checkpoint

582 accepted spans cover 89,334 bytes from 255 source files. The three latest shared sources add 92 spans and 21,472 bytes. All six requested gates passed, including 179 tests. The ISO SHA-256 is `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Runtime was not run. Doctor reports missing pinned Git Perl and a Python version warning; see [status](docs/STATUS.md).

The queue has 21,071 entries, 2,031 closed identities and no active claims. Candidate instances do not establish the game-authored denominator.

## Verified functions since the pilot

| CPU | File and entry | Bytes | Maintained source |
|---|---|---:|---|
| main 68000 | COM_10.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_11.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_12.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_13.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_14.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_20.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_21.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_22.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_30.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_31.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_32.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_33.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_34.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_35.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_40.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_41.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_50.P +0x6584 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_51.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_52.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_60.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_61.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_62.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_63.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_64.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_65.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_66.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_67.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_70.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_71.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_72.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_73.P +0x6534 | 236 | [step_record_vertical](src/shared/step_record_vertical.s) |
| main 68000 | COM_10.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_11.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_12.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_13.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_14.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_20.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_21.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_22.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_30.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_31.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_32.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_33.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_34.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_35.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_40.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_41.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_50.P +0x6670 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_51.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_52.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_60.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_61.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_62.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_63.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_64.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_65.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_66.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_67.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_70.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_71.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_72.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_73.P +0x6620 | 236 | [step_record_horizontal](src/shared/step_record_horizontal.s) |
| main 68000 | COM_10.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_11.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_12.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_13.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_14.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_20.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_21.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_22.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_30.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_31.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_32.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_33.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_34.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_35.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_40.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_41.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_51.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_52.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_60.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_61.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_62.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_63.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_64.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_65.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_66.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_67.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_70.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_71.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_72.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_73.P +0x9AE2 | 228 | [derive_record_view_bounds](src/shared/derive_record_view_bounds.s) |
| main 68000 | COM_10.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_11.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_12.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_13.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_14.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_20.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_21.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_22.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_30.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_31.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_32.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_33.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_34.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_35.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_40.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_41.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_51.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_52.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_60.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_61.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_62.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_63.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_64.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_65.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_66.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_67.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_70.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_71.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_72.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_73.P +0x81E4 | 316 | [load_scene_descriptor](src/shared/load_scene_descriptor.s) |
| main 68000 | COM_10.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_11.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_12.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_13.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_14.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_20.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_21.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_22.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_30.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_31.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_32.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_33.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_34.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_35.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_40.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_41.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_50.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_51.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_52.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_60.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_61.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_62.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_63.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_64.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_65.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_66.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_67.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_70.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_71.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_72.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_73.P +0x090A | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | SRUN_A.P +0x39EA | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | SRUN_M.PRG +0x100C | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | SRUN_X.P +0x09EE | 228 | [draw_scrolled_tilemap](src/shared/draw_scrolled_tilemap.s) |
| main 68000 | COM_10.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_11.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_12.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_13.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_14.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_20.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_21.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_22.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_30.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_31.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_32.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_33.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_34.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_35.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_40.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_41.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_50.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_51.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_52.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_60.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_61.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_62.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_63.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_64.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_65.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_66.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_67.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_70.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_71.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_72.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_73.P +0x3874 | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | SRUN_A.P +0x4BBC | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | SRUN_M.PRG +0x61CA | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | SRUN_X.P +0x332E | 358 | [emit_record_sprite_entries](src/shared/emit_record_sprite_entries.s) |
| main 68000 | COM_10.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_11.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_12.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_13.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_14.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_20.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_21.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_22.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_30.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_31.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_32.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_33.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_34.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_35.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_40.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_41.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_50.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_51.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_52.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_60.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_61.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_62.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_63.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_64.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_65.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_66.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_67.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_70.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_71.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_72.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_73.P +0x0FE8 | 266 | [draw_tile_frame](src/shared/draw_tile_frame.s) |
| main 68000 | COM_10.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_11.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_12.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_13.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_14.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_20.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_21.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_22.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_30.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_31.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_32.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_33.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_34.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_35.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_40.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_41.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_50.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_51.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_52.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_60.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_61.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_62.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_63.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_64.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_65.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_66.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_67.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_68.P +0x36A6 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_70.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_71.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_72.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_73.P +0x3474 | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | SRUN_A.P +0x47BC | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | SRUN_M.PRG +0x5DCA | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | SRUN_X.P +0x2F2E | 60 | [copy_and_mark_display_slot](src/shared/copy_and_mark_display_slot.s) |
| main 68000 | COM_10.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_11.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_12.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_13.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_14.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_20.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_21.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_22.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_30.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_31.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_32.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_33.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_34.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_35.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_40.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_41.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_50.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_51.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_52.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_60.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_61.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_62.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_63.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_64.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_65.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_66.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_67.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_68.P +0x31E8 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_70.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_71.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_72.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_73.P +0x2F94 | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | SRUN_A.P +0x42DC | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | SRUN_M.PRG +0x58EA | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | SRUN_X.P +0x2A4E | 54 | [append_word_to_16_slot_queue](src/shared/append_word_to_16_slot_queue.s) |
| main 68000 | COM_10.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_11.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_12.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_13.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_14.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_20.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_21.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_22.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_23.P +0x314A | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_24.P +0x314A | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_30.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_31.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_32.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_33.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_34.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_35.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_40.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_41.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_42.P +0x36EE | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_43.P +0x36EE | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_44.P +0x36EE | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_50.P +0x3D3A | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_51.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_52.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_53.P +0x36EE | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_54.P +0x36EE | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_60.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_61.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_62.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_63.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_64.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_65.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_66.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_67.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_68.P +0x3F1E | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_70.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_71.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_72.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_73.P +0x3CEA | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | COM_74.P +0x36EE | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | SRUN_A.P +0x3250 | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | SRUN_M.PRG +0x5334 | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | SRUN_X.P +0x2498 | 26 | [wait_for_timer_or_save_continuation](src/shared/wait_for_timer_or_save_continuation.s) |
| main 68000 | SRUN_A.P +0x9C2C | 30 | [start display row rotation task A](src/units/srun_a_start_display_row_rotation_task_9c2c.asm) |
| main 68000 | SRUN_M.PRG +0x8066 | 30 | [start display row rotation task M](src/units/srun_m_start_display_row_rotation_task_8066.asm) |
| main 68000 | SRUN_A.P +0x8CFE | 212 | [refresh or clear Word RAM buffers A](src/units/srun_a_refresh_or_clear_word_ram_buffers_8cfe.asm) |
| main 68000 | SRUN_M.PRG +0x7138 | 212 | [refresh or clear Word RAM buffers M](src/units/srun_m_refresh_or_clear_word_ram_buffers_7138.asm) |
| main 68000 | SRUN_A.P +0x9C84 | 102 | [init_display_row_rotation_record](src/shared/init_display_row_rotation_record.s) |
| main 68000 | SRUN_M.PRG +0x80BE | 102 | [init_display_row_rotation_record](src/shared/init_display_row_rotation_record.s) |
| main 68000 | SRUN_A.P +0x9082 | 64 | [load_selected_word_ram_block](src/shared/load_selected_word_ram_block.s) |
| main 68000 | SRUN_M.PRG +0x74BC | 64 | [load_selected_word_ram_block](src/shared/load_selected_word_ram_block.s) |
| main 68000 | SRUN_A.P +0x8CE8 | 22 | [refresh_then_resume_continuation](src/shared/refresh_then_resume_continuation.s) |
| main 68000 | SRUN_M.PRG +0x7122 | 22 | [refresh_then_resume_continuation](src/shared/refresh_then_resume_continuation.s) |
| main 68000 | COM_68.P +0xB5EE | 162 | [com-68-related-record-view-setup-b5ee](src/units/com_68_related_record_view_setup_b5ee.asm) |
| main 68000 | COM_68.P +0x8A10 | 54 | [com-68-grid-record-descriptor-dispatch-8a10](src/units/com_68_grid_record_descriptor_dispatch_8a10.asm) |
| main 68000 | COM_68.P +0x467A | 54 | [com-68-record-descriptor-dispatch-467a](src/units/com_68_record_descriptor_dispatch_467a.asm) |
| main 68000 | SRUN_M.PRG +0x4470 | 82 | [srun-m-resource-sequence-record-setup-4470](src/units/srun_m_resource_sequence_record_setup_4470.asm) |
| main 68000 | SRUN_M.PRG +0x4184 | 82 | [srun-m-mask-sequence-record-setup-4184](src/units/srun_m_mask_sequence_record_setup_4184.asm) |
| main 68000 | SRUN_A.P +0x7D7E | 26 | [srun-a-compact-selection-marker-setup-7d7e](src/units/srun_a_compact_selection_marker_setup_7d7e.asm) |
| main 68000 | SRUN_A.P +0x7D64 | 26 | [srun-a-selection-marker-setup-7d64](src/units/srun_a_selection_marker_setup_7d64.asm) |
| main 68000 | SRUN_A.P +0xAE7A | 24 | [srun-a-selection-row-buffer-reset-ae7a](src/units/srun_a_selection_row_buffer_reset_ae7a.asm) |
| main 68000 | COM_68.P +0x95E2 | 642 | [com-68-record-directional-input-95e2](src/units/com_68_record_directional_input_95e2.asm) |
| main 68000 | COM_68.P +0x2B80 | 490 | [com-68-grid-scene-stream-setup-2b80](src/units/com_68_grid_scene_stream_setup_2b80.asm) |
| main 68000 | COM_68.P +0x9956 | 486 | [com-68-grid-cursor-live-or-stream-9956](src/units/com_68_grid_cursor_live_or_stream_9956.asm) |
| main 68000 | COM_68.P +0x9C76 | 460 | [com-68-grid-cursor-input-9c76](src/units/com_68_grid_cursor_input_9c76.asm) |
| main 68000 | COM_68.P +0xB9C2 | 420 | [com-68-record-axis-step-with-rollback-b9c2](src/units/com_68_record_axis_step_with_rollback_b9c2.asm) |
| main 68000 | COM_68.P +0x21F6 | 300 | [com-68-grid-view-origin-init-21f6](src/units/com_68_grid_view_origin_init_21f6.asm) |
| main 68000 | COM_68.P +0x7A6A | 266 | [com-68-selected-record-panel-draw-7a6a](src/units/com_68_selected_record_panel_draw_7a6a.asm) |
| main 68000 | COM_68.P +0x6950 | 224 | [com-68-record-horizontal-step-6950](src/units/com_68_record_horizontal_step_6950.asm) |
| main 68000 | COM_68.P +0x6870 | 224 | [com-68-record-vertical-step-6870](src/units/com_68_record_vertical_step_6870.asm) |
| main 68000 | COM_68.P +0x9B3C | 198 | [com-68-record-view-bounds-9b3c](src/units/com_68_record_view_bounds_9b3c.asm) |
| main 68000 | COM_68.P +0x26FA | 190 | [com-68-stream-panel-record-init-26fa](src/units/com_68_stream_panel_record_init_26fa.asm) |
| main 68000 | COM_68.P +0x8DF6 | 182 | [com-68-grid-cell-record-selection-8df6](src/units/com_68_grid_cell_record_selection_8df6.asm) |
| main 68000 | COM_68.P +0x94CE | 172 | [com-68-record-callback-paths-94ce](src/units/com_68_record_callback_paths_94ce.asm) |
| main 68000 | COM_68.P +0x8958 | 148 | [stream record state](src/units/com_68_stream_record_state_8958.asm) |
| main 68000 | COM_68.P +0x8F1E | 120 | [record stream select](src/units/com_68_record_stream_select_8f1e.asm) |
| main 68000 | COM_68.P +0x83E2 | 124 | [grid stream initializer](src/units/com_68_grid_stream_init_83e2.asm) |
| main 68000 | COM_68.P +0x76FA | 130 | [selected list input](src/units/com_68_selected_list_input_76fa.asm) |
| main 68000 | COM_68.P +0x77FC | 130 | [counted list input](src/units/com_68_counted_list_input_77fc.asm) |
| main 68000 | COM_68.P +0x8D74 | 130 | [grid coordinate run](src/units/com_68_grid_coordinate_run_8d74.asm) |
| main 68000 | COM_68.P +0x4256 | 108 | [stream record initializer](src/units/com_68_stream_record_init_4256.asm) |
| main 68000 | COM_68.P +0x23DC | 114 | [stream transition](src/units/com_68_stream_transition_23dc.asm) |
| main 68000 | COM_68.P +0x2E14 | 114 | [grid record initializer](src/units/com_68_grid_record_init_2e14.asm) |
| main 68000 | COM_68.P +0x9FC6 | 116 | [linked record initializer](src/units/com_68_linked_record_init_9fc6.asm) |
| main 68000 | COM_68.P +0xA144 | 118 | [selected linked record initializer](src/units/com_68_selected_linked_record_init_a144.asm) |
| main 68000 | COM_68.P +0xABFE | 102 | [com_68_mode_four_decoded_values_abfe](src/units/com_68_mode_four_decoded_values_abfe.asm) |
| main 68000 | COM_68.P +0xA7FE | 100 | [com_68_mode_pair_record_values_a7fe](src/units/com_68_mode_pair_record_values_a7fe.asm) |
| main 68000 | COM_68.P +0x8382 | 92 | [com_68_packed_grid_state_load_8382](src/units/com_68_packed_grid_state_load_8382.asm) |
| main 68000 | COM_68.P +0x7652 | 88 | [com_68_selected_record_triplet_index_7652](src/units/com_68_selected_record_triplet_index_7652.asm) |
| main 68000 | COM_68.P +0xA4D4 | 86 | [com_68_saved_cell_record_setup_a4d4](src/units/com_68_saved_cell_record_setup_a4d4.asm) |
| main 68000 | COM_68.P +0x46B0 | 82 | [com_68_record_snapshot_restore_46b0](src/units/com_68_record_snapshot_restore_46b0.asm) |
| main 68000 | COM_68.P +0x9434 | 78 | [com_68_record_state_four_continuation_9434](src/units/com_68_record_state_four_continuation_9434.asm) |
| main 68000 | COM_68.P +0x8ED0 | 78 | [com_68_packed_record_list_dispatch_8ed0](src/units/com_68_packed_record_list_dispatch_8ed0.asm) |
| main 68000 | COM_68.P +0x238E | 78 | [com_68_record_snapshot_stream_resume_238e](src/units/com_68_record_snapshot_stream_resume_238e.asm) |
| main 68000 | COM_68.P +0xAC64 | 76 | [com_68_mode_four_record_value_ac64](src/units/com_68_mode_four_record_value_ac64.asm) |
| main 68000 | COM_68.P +0x8A48 | 68 | [com_68_selected_record_empty_cell_setup_8a48](src/units/com_68_selected_record_empty_cell_setup_8a48.asm) |
| main 68000 | COM_68.P +0x9210 | 64 | [com_68_selected_record_cell_setup_9210](src/units/com_68_selected_record_cell_setup_9210.asm) |
| main 68000 | COM_68.P +0x8346 | 60 | [com_68_record_pool_category_cleanup_8346](src/units/com_68_record_pool_category_cleanup_8346.asm) |
| main 68000 | COM_68.P +0x0B3E | 60 | [com_68_record_grid_border_run_0b3e](src/units/com_68_record_grid_border_run_0b3e.asm) |
| main 68000 | COM_68.P +0x9E92 | 56 | [com_68_record_cell_selection_validate_9e92](src/units/com_68_record_cell_selection_validate_9e92.asm) |
| main 68000 | COM_68.P +0xA6DA | 54 | [com_68_first_category_value_a6da](src/units/com_68_first_category_value_a6da.asm) |
| main 68000 | COM_68.P +0xACCE | 44 | [com_68_record_value_pair_sum_acce](src/units/com_68_record_value_pair_sum_acce.asm) |
| main 68000 | COM_68.P +0x711E | 40 | [com_68_record_value_dispatch_711e](src/units/com_68_record_value_dispatch_711e.asm) |
| main 68000 | COM_68.P +0x8EAC | 36 | [com_68_record_cell_address_8eac](src/units/com_68_record_cell_address_8eac.asm) |
| main 68000 | COM_68.P +0xA03A | 34 | [com_68_related_record_position_a03a](src/units/com_68_related_record_position_a03a.asm) |
| main 68000 | COM_68.P +0x5A8A | 30 | [com_68_record_context_capture_5a8a](src/units/com_68_record_context_capture_5a8a.asm) |
| main 68000 | COM_68.P +0x5196 | 30 | [com_68_record_cell_assign_if_empty_5196](src/units/com_68_record_cell_assign_if_empty_5196.asm) |
| main 68000 | COM_68.P +0x517C | 26 | [com_68_record_cell_assign_517c](src/units/com_68_record_cell_assign_517c.asm) |
| main 68000 | COM_68.P +0x5166 | 22 | [com_68_record_cell_clear_5166](src/units/com_68_record_cell_clear_5166.asm) |
| main 68000 | COM_68.P +0x21CA | 44 | [com_68_stream_state_setup_21ca](src/units/com_68_stream_state_setup_21ca.asm) |
| main 68000 | COM_67.P +0xA50A | 64 | [com_67_record_parameter_word_setup_a50a](src/units/com_67_record_parameter_word_setup_a50a.asm) |
| main 68000 | COM_65.P +0xA4E4 | 82 | [com_65_record_parameter_byte_setup_a4e4](src/units/com_65_record_parameter_byte_setup_a4e4.asm) |
| main 68000 | COM_61.P +0xA4F2 | 70 | [com_61_tagged_record_parameter_setup_a4f2](src/units/com_61_tagged_record_parameter_setup_a4f2.asm) |
| main 68000 | COM_61.P +0xA5BC | 48 | [com_61_callback_continuation_record_setup_a5bc](src/units/com_61_callback_continuation_record_setup_a5bc.asm) |
| main 68000 | COM_51.P +0xA548 | 48 | [com_51_flag_conditioned_record_setup_a548](src/units/com_51_flag_conditioned_record_setup_a548.asm) |
| main 68000 | COM_50.P +0xA54E | 50 | [com_50_paired_record_marker_insert_a54e](src/units/com_50_paired_record_marker_insert_a54e.asm) |
| main 68000 | COM_41.P +0xA500 | 72 | [com_41_flagged_record_task_setup_a500](src/units/com_41_flagged_record_task_setup_a500.asm) |
| main 68000 | COM_34.P +0xA544 | 84 | [com_34_record_continuation_handoff_a544](src/units/com_34_record_continuation_handoff_a544.asm) |
| main 68000 | COM_34.P +0xA4F2 | 68 | [com_34_stream_record_publish_setup_a4f2](src/units/com_34_stream_record_publish_setup_a4f2.asm) |
| main 68000 | COM_33.P +0xA4E2 | 48 | [com_33_flagged_record_setup_a4e2](src/units/com_33_flagged_record_setup_a4e2.asm) |
| main 68000 | COM_32.P +0xA558 | 48 | [com_32_local_sequence_task_setup_a558](src/units/com_32_local_sequence_task_setup_a558.asm) |
| main 68000 | COM_31.P +0xA56C | 56 | [com_31_record_table_selection_a56c](src/units/com_31_record_table_selection_a56c.asm) |
| main 68000 | COM_22.P +0xA53A | 54 | [com_22_record_pool_first_mark_a53a](src/units/com_22_record_pool_first_mark_a53a.asm) |
| main 68000 | SRUN_X.P +0x1E50 | 170 | [srun_x_script_transfer_service_1e50](src/units/srun_x_script_transfer_service_1e50.asm) |
| main 68000 | SRUN_X.P +0x427E | 52 | [srun_x_record_mailbox_pointer_setup_427e](src/units/srun_x_record_mailbox_pointer_setup_427e.asm) |
| main 68000 | SRUN_X.P +0x1EFA | 36 | [srun_x_script_backstep_service_1efa](src/units/srun_x_script_backstep_service_1efa.asm) |
| main 68000 | SRUN_X.P +0x375A | 18 | [srun_x_stream_state_cleanup_375a](src/units/srun_x_stream_state_cleanup_375a.asm) |
| main 68000 | SRUN_X.P +0x374E | 12 | [srun_x_script_cursor_replace_374e](src/units/srun_x_script_cursor_replace_374e.asm) |
| sub 68000 | SRUN_S.PRG +0x08A6 | 20 | [srun_s_matrix_word_scale_08a6](src/units/srun_s_matrix_word_scale_08a6.asm) |
| sub 68000 | SRUN_S.PRG +0x14D0 | 84 | [srun_s_alternate_bitmap_row_expand_14d0](src/units/srun_s_alternate_bitmap_row_expand_14d0.asm) |
| main 68000 | SRUN_M.PRG +0x495E | 254 | [srun_m_local_command_interpreter_495e](src/units/srun_m_local_command_interpreter_495e.asm) |
| main 68000 | SRUN_M.PRG +0x4A5C | 102 | [srun_m_four_entry_callback_setup_4a5c](src/units/srun_m_four_entry_callback_setup_4a5c.asm) |
| main 68000 | SRUN_M.PRG +0x4F0A | 62 | [srun_m_timed_table_word_writer_4f0a](src/units/srun_m_timed_table_word_writer_4f0a.asm) |
| main 68000 | SRUN_M.PRG +0x4D24 | 32 | [srun_m_opposed_word_pattern_fill_4d24](src/units/srun_m_opposed_word_pattern_fill_4d24.asm) |
| main 68000 | SRUN_M.PRG +0x4EF8 | 18 | [srun_m_indexed_word_marker_4ef8](src/units/srun_m_indexed_word_marker_4ef8.asm) |
| main 68000 | SRUN_A.P +0x5B44 | 150 | [srun_a_input_state_sampler_5b44](src/units/srun_a_input_state_sampler_5b44.asm) |
| main 68000 | SRUN_A.P +0x6DD0 | 136 | [srun_a_selected_record_triplet_display_6dd0](src/units/srun_a_selected_record_triplet_display_6dd0.asm) |
| main 68000 | SRUN_A.P +0x7400 | 96 | [srun_a_indexed_two_row_vdp_writer_7400](src/units/srun_a_indexed_two_row_vdp_writer_7400.asm) |
| main 68000 | SRUN_A.P +0x6D76 | 90 | [srun_a_selection_list_populator_6d76](src/units/srun_a_selection_list_populator_6d76.asm) |
| main 68000 | SRUN_A.P +0x765A | 88 | [srun_a_selection_list_slot_transfer_765a](src/units/srun_a_selection_list_slot_transfer_765a.asm) |
| main 68000 | SRUN_A.P +0xA350 | 86 | [srun_a_script_service_wrapper_a350](src/units/srun_a_script_service_wrapper_a350.asm) |
| main 68000 | SRUN_A.P +0x7944 | 86 | [srun_a_selection_record_list_builder_7944](src/units/srun_a_selection_record_list_builder_7944.asm) |
| main 68000 | SRUN_A.P +0x7052 | 82 | [srun_a_three_byte_selector_state_handler_7052](src/units/srun_a_three_byte_selector_state_handler_7052.asm) |
| main 68000 | SRUN_A.P +0x7542 | 74 | [srun_a_indexed_vdp_tile_pair_writer_7542](src/units/srun_a_indexed_vdp_tile_pair_writer_7542.asm) |
| main 68000 | SRUN_A.P +0x5172 | 68 | [srun_a_record_callback_setup_5172](src/units/srun_a_record_callback_setup_5172.asm) |
| main 68000 | SRUN_A.P +0x0EB0 | 68 | [srun_a_record_byte_callback_setup_0eb0](src/units/srun_a_record_byte_callback_setup_0eb0.asm) |
| main 68000 | SRUN_A.P +0x7D22 | 66 | [srun_a_selection_row_vdp_pattern_writer_7d22](src/units/srun_a_selection_row_vdp_pattern_writer_7d22.asm) |
| main 68000 | SRUN_A.P +0x70B8 | 66 | [srun_a_selection_panel_state_setup_70b8](src/units/srun_a_selection_panel_state_setup_70b8.asm) |
| main 68000 | SRUN_A.P +0x7826 | 62 | [srun_a_local_handler_state_setup_7826](src/units/srun_a_local_handler_state_setup_7826.asm) |
| main 68000 | SRUN_A.P +0x6440 | 62 | [srun_a_signed_tile_pair_vdp_writer_6440](src/units/srun_a_signed_tile_pair_vdp_writer_6440.asm) |
| main 68000 | SRUN_A.P +0x7E62 | 58 | [srun_a_byte_indexed_vdp_tile_pair_writer_7e62](src/units/srun_a_byte_indexed_vdp_tile_pair_writer_7e62.asm) |
| main 68000 | SRUN_A.P +0x73CA | 54 | [srun_a_two_row_vdp_pattern_run_writer_73ca](src/units/srun_a_two_row_vdp_pattern_run_writer_73ca.asm) |
| main 68000 | SRUN_A.P +0x7E1E | 52 | [srun_a_decimal_digit_pair_vdp_writer_7e1e](src/units/srun_a_decimal_digit_pair_vdp_writer_7e1e.asm) |
| main 68000 | SRUN_A.P +0x701E | 52 | [srun_a_state_four_entry_map_carry_test_701e](src/units/srun_a_state_four_entry_map_carry_test_701e.asm) |
| main 68000 | SRUN_A.P +0xAE92 | 46 | [srun_a_script_text_page_copy_fill_ae92](src/units/srun_a_script_text_page_copy_fill_ae92.asm) |
| main 68000 | SRUN_A.P +0x0E3A | 46 | [srun_a_sentinel_gated_record_byte_dispatch_0e3a](src/units/srun_a_sentinel_gated_record_byte_dispatch_0e3a.asm) |
| main 68000 | SRUN_A.P +0x6826 | 44 | [srun_a_state_table_byte_index_lookup_6826](src/units/srun_a_state_table_byte_index_lookup_6826.asm) |
| main 68000 | SRUN_A.P +0x79BE | 42 | [srun_a_selected_state_byte_match_gate_79be](src/units/srun_a_selected_state_byte_match_gate_79be.asm) |
| main 68000 | SRUN_A.P +0xAD04 | 38 | [srun_a_callback_continuation_advance_ad04](src/units/srun_a_callback_continuation_advance_ad04.asm) |
| main 68000 | SRUN_A.P +0x799A | 36 | [srun_a_selection_record_value_loader_799a](src/units/srun_a_selection_record_value_loader_799a.asm) |
| main 68000 | SRUN_A.P +0x6D52 | 36 | [srun_a_derived_runtime_flag_6d52](src/units/srun_a_derived_runtime_flag_6d52.asm) |
| main 68000 | SRUN_A.P +0x0E8C | 36 | [srun_a_record_transfer_setup_0e8c](src/units/srun_a_record_transfer_setup_0e8c.asm) |
| main 68000 | SRUN_A.P +0x0E68 | 36 | [srun_a_indexed_eight_byte_record_copy_0e68](src/units/srun_a_indexed_eight_byte_record_copy_0e68.asm) |
| main 68000 | SRUN_A.P +0x7A14 | 26 | [srun_a_dispatch_state_initializer_7a14](src/units/srun_a_dispatch_state_initializer_7a14.asm) |
| main 68000 | SRUN_A.P +0x5CAE | 26 | [srun_a_word_ram_glyph_stride_transfer_5cae](src/units/srun_a_word_ram_glyph_stride_transfer_5cae.asm) |
| main 68000 | SRUN_A.P +0x564A | 20 | [srun_a_word_ram_pair_mirror_564a](src/units/srun_a_word_ram_pair_mirror_564a.asm) |
| main 68000 | SRUN_A.P +0x7AC8 | 16 | [srun_a_digit_glyph_record_writer_7ac8](src/units/srun_a_digit_glyph_record_writer_7ac8.asm) |
| main 68000 | SRUN_A.P +0x7DB4 | 14 | [srun_a_state_value_counter_adjustment_7db4](src/units/srun_a_state_value_counter_adjustment_7db4.asm) |
| main 68000 | SRUN_A.P +0x7D98 | 28 | [srun_a_global_value_compare_carry_7d98](src/units/srun_a_global_value_compare_carry_7d98.asm) |
| main 68000 | COM_32.P +0xA512 | 40 | [com_32_periodic_action_task_setup_a512](src/units/com_32_periodic_action_task_setup_a512.asm) |
| main 68000 | COM_31.P +0xA4DE | 56 | [com_31_record_pool_continuation_select_a4de](src/units/com_31_record_pool_continuation_select_a4de.asm) |
| main 68000 | COM_30.P +0xA562 | 36 | [com_30_record_action_state_set_a562](src/units/com_30_record_action_state_set_a562.asm) |
| main 68000 | COM_22.P +0xA570 | 146 | [com_22_record_pool_attribute_update_a570](src/units/com_22_record_pool_attribute_update_a570.asm) |
| main 68000 | SRUN_X.P +0x3628 | 294 | [srun_x_state_stream_transfer_handler_3628](src/units/srun_x_state_stream_transfer_handler_3628.asm) |
| main 68000 | SRUN_X.P +0x39AA | 144 | [srun_x_scene_snapshot_dispatch_39aa](src/units/srun_x_scene_snapshot_dispatch_39aa.asm) |
| main 68000 | SRUN_X.P +0x3F76 | 126 | [srun_x_script_transfer_queue_setup_3f76](src/units/srun_x_script_transfer_queue_setup_3f76.asm) |
| main 68000 | SRUN_X.P +0x3A6E | 94 | [srun_x_scene_record_transfer_modes_3a6e](src/units/srun_x_scene_record_transfer_modes_3a6e.asm) |
| main 68000 | SRUN_X.P +0x3494 | 86 | [srun_x_state_stream_task_setup_3494](src/units/srun_x_state_stream_task_setup_3494.asm) |
| main 68000 | SRUN_X.P +0x048E | 84 | [srun_x_vblank_vdp_state_update_048e](src/units/srun_x_vblank_vdp_state_update_048e.asm) |
| main 68000 | SRUN_X.P +0x3BFA | 70 | [srun_x_scene_buffer_record_transfer_3bfa](src/units/srun_x_scene_buffer_record_transfer_3bfa.asm) |
| main 68000 | SRUN_X.P +0x378C | 68 | [srun_x_script_queue_record_378c](src/units/srun_x_script_queue_record_378c.asm) |
| main 68000 | SRUN_X.P +0x38FE | 58 | [srun_x_state_random_callback_gate_38fe](src/units/srun_x_state_random_callback_gate_38fe.asm) |
| main 68000 | SRUN_X.P +0x3830 | 54 | [srun_x_state_table_record_load_3830](src/units/srun_x_state_table_record_load_3830.asm) |
| main 68000 | SRUN_X.P +0x34FA | 50 | [srun_x_state_callback_enqueue_34fa](src/units/srun_x_state_callback_enqueue_34fa.asm) |
| main 68000 | SRUN_X.P +0x376C | 32 | [srun_x_script_transition_dispatch_376c](src/units/srun_x_script_transition_dispatch_376c.asm) |
| main 68000 | SRUN_X.P +0x3866 | 28 | [srun_x_selected_record_dispatch_3866](src/units/srun_x_selected_record_dispatch_3866.asm) |
| main 68000 | SRUN_X.P +0x1F1E | 130 | [srun_x_script_record_handler_1f1e](src/units/srun_x_script_record_handler_1f1e.asm) |
| main 68000 | SRUN_X.P +0x1A8A | 62 | [srun_x_mailbox_script_command_1a8a](src/units/srun_x_mailbox_script_command_1a8a.asm) |
| sub 68000 | SRUN_S.PRG +0x0618 | 242 | [srun_s_display_mode_builder_0618](src/units/srun_s_display_mode_builder_0618.asm) |
| sub 68000 | SRUN_S.PRG +0x167E | 232 | [srun_s_record_payload_expand_167e](src/units/srun_s_record_payload_expand_167e.asm) |
| sub 68000 | SRUN_S.PRG +0x13F0 | 224 | [srun_s_alternate_record_expand_13f0](src/units/srun_s_alternate_record_expand_13f0.asm) |
| sub 68000 | SRUN_S.PRG +0x07CA | 140 | [srun_s_matrix_record_builder_07ca](src/units/srun_s_matrix_record_builder_07ca.asm) |
| sub 68000 | SRUN_S.PRG +0x153C | 90 | [srun_s_status_record_handler_153c](src/units/srun_s_status_record_handler_153c.asm) |
| sub 68000 | SRUN_S.PRG +0x04C8 | 60 | [srun_s_buffer_descriptor_pair_append_04c8](src/units/srun_s_buffer_descriptor_pair_append_04c8.asm) |
| sub 68000 | SRUN_S.PRG +0x0504 | 54 | [srun_s_buffer_descriptor_append_0504](src/units/srun_s_buffer_descriptor_append_0504.asm) |
| sub 68000 | SRUN_S.PRG +0x0274 | 28 | [srun_s_shared_counter_ack_0274](src/units/srun_s_shared_counter_ack_0274.asm) |
| sub 68000 | SRUN_S.PRG +0x0AD6 | 98 | [srun_s_table_status_sequence_0ad6](src/units/srun_s_table_status_sequence_0ad6.asm) |
| sub 68000 | SRUN_S.PRG +0x0A96 | 38 | [srun_s_table_status_handler_0a96](src/units/srun_s_table_status_handler_0a96.asm) |
| sub 68000 | SRUN_S.PRG +0x0A5A | 24 | [srun_s_table_result_pair_handler_0a5a](src/units/srun_s_table_result_pair_handler_0a5a.asm) |
| main 68000 | SRUN_M.PRG +0x44C2 | 584 | [srun_m_sequence_callback_44c2](src/units/srun_m_sequence_callback_44c2.asm) |
| main 68000 | SRUN_M.PRG +0x3B2C | 196 | [srun_m_state_grid_renderer_3b2c](src/units/srun_m_state_grid_renderer_3b2c.asm) |
| main 68000 | SRUN_M.PRG +0x41D6 | 154 | [srun_m_resource_sequence_callback_41d6](src/units/srun_m_resource_sequence_callback_41d6.asm) |
| main 68000 | SRUN_M.PRG +0x4DD6 | 96 | [srun_m_selection_record_state_handler_4dd6](src/units/srun_m_selection_record_state_handler_4dd6.asm) |
| main 68000 | SRUN_M.PRG +0x470A | 90 | [srun_m_sequence_callback_step_470a](src/units/srun_m_sequence_callback_step_470a.asm) |
| main 68000 | SRUN_M.PRG +0x4038 | 86 | [srun_m_record_pair_setup_helper_4038](src/units/srun_m_record_pair_setup_helper_4038.asm) |
| main 68000 | SRUN_M.PRG +0x02D8 | 56 | [srun_m_overlay_state_service_initializer_2d8](src/units/srun_m_overlay_state_service_initializer_2d8.asm) |
| main 68000 | SRUN_M.PRG +0x3EF6 | 134 | [srun_m_table_record_setup_3ef6](src/units/srun_m_table_record_setup_3ef6.asm) |
| main 68000 | SRUN_M.PRG +0x409C | 104 | [srun_m_table_record_mode_initializer_409c](src/units/srun_m_table_record_mode_initializer_409c.asm) |
| main 68000 | SRUN_M.PRG +0x4C90 | 86 | [srun_m_table_record_dispatch_4c90](src/units/srun_m_table_record_dispatch_4c90.asm) |
| main 68000 | SRUN_M.PRG +0x3E74 | 86 | [srun_m_table_pointer_record_handler_3e74](src/units/srun_m_table_pointer_record_handler_3e74.asm) |
| main 68000 | SRUN_M.PRG +0x4D44 | 66 | [srun_m_table_record_value_initializer_4d44](src/units/srun_m_table_record_value_initializer_4d44.asm) |
| main 68000 | SRUN_M.PRG +0x50F4 | 62 | [srun_m_table_record_status_initializer_50f4](src/units/srun_m_table_record_status_initializer_50f4.asm) |
| main 68000 | SRUN_M.PRG +0x47C0 | 62 | [srun_m_table_record_initializer_47c0](src/units/srun_m_table_record_initializer_47c0.asm) |
| main 68000 | SRUN_M.PRG +0x36E4 | 58 | [srun_m_table_record_resource_initializer_36e4](src/units/srun_m_table_record_resource_initializer_36e4.asm) |
| main 68000 | SRUN_M.PRG +0x3CF6 | 50 | [srun_m_table_record_field_writer_3cf6](src/units/srun_m_table_record_field_writer_3cf6.asm) |
| main 68000 | SRUN_A.P +0x7AD8 | 344 | [srun_a_list_selection_callback_7ad8](src/units/srun_a_list_selection_callback_7ad8.asm) |
| main 68000 | SRUN_A.P +0x70FA | 132 | [srun_a_selection_text_dispatcher_70fa](src/units/srun_a_selection_text_dispatcher_70fa.asm) |
| main 68000 | SRUN_A.P +0x56BE | 82 | [srun_a_state_gated_resource_stager_56be](src/units/srun_a_state_gated_resource_stager_56be.asm) |
| main 68000 | SRUN_A.P +0xA896 | 250 | [srun_a_state_pointer_resolver_a896](src/units/srun_a_state_pointer_resolver_a896.asm) |
| main 68000 | SRUN_A.P +0x719C | 208 | [srun_a_panel_field_renderer_719c](src/units/srun_a_panel_field_renderer_719c.asm) |
| main 68000 | SRUN_A.P +0xADBE | 188 | [srun_a_script_text_stream_handler_adbe](src/units/srun_a_script_text_stream_handler_adbe.asm) |
| main 68000 | SRUN_A.P +0x7C6C | 42 | [srun_a_compact_selection_index_resolver_7c6c](src/units/srun_a_compact_selection_index_resolver_7c6c.asm) |
| main 68000 | SRUN_A.P +0x7A2E | 154 | [srun_a_glyph_and_decimal_stager_7a2e](src/units/srun_a_glyph_and_decimal_stager_7a2e.asm) |
| main 68000 | SRUN_A.P +0xA522 | 140 | [srun_a_active_asset_entry_builder_a522](src/units/srun_a_active_asset_entry_builder_a522.asm) |
| main 68000 | SRUN_A.P +0xA816 | 128 | [srun_a_overlay_state_field_transfer_a816](src/units/srun_a_overlay_state_field_transfer_a816.asm) |
| main 68000 | SRUN_A.P +0x65D2 | 74 | [srun_a_selection_value_check_65d2](src/units/srun_a_selection_value_check_65d2.asm) |
| main 68000 | SRUN_A.P +0x661C | 50 | [srun_a_state_value_advance_661c](src/units/srun_a_state_value_advance_661c.asm) |
| main 68000 | SRUN_A.P +0x7CA4 | 126 | [srun_a_selection_row_renderer_7ca4](src/units/srun_a_selection_row_renderer_7ca4.asm) |
| main 68000 | SRUN_A.P +0x5EA0 | 96 | [srun_a_indexed_asset_transfer_continuation_5ea0](src/units/srun_a_indexed_asset_transfer_continuation_5ea0.asm) |
| main 68000 | SRUN_A.P +0x5672 | 76 | [srun_a_asset_transfer_continuation_5672](src/units/srun_a_asset_transfer_continuation_5672.asm) |
| main 68000 | SRUN_A.P +0x6680 | 74 | [srun_a_compact_state_list_builder_6680](src/units/srun_a_compact_state_list_builder_6680.asm) |
| main 68000 | SRUN_A.P +0x5F00 | 70 | [srun_a_continuation_transfer_handler_5f00](src/units/srun_a_continuation_transfer_handler_5f00.asm) |
| main 68000 | SRUN_A.P +0x169C | 56 | [srun_a_indexed_state_marks_169c](src/units/srun_a_indexed_state_marks_169c.asm) |
| main 68000 | SRUN_A.P +0xA6E0 | 54 | [srun_a_state_table_index_lookup_a6e0](src/units/srun_a_state_table_index_lookup_a6e0.asm) |
| main 68000 | SRUN_A.P +0x5C48 | 52 | [srun_a_pair_numeric_field_setup_5c48](src/units/srun_a_pair_numeric_field_setup_5c48.asm) |
| main 68000 | SRUN_A.P +0x5710 | 52 | [srun_a_descriptor_pair_setup_5710](src/units/srun_a_descriptor_pair_setup_5710.asm) |
| main 68000 | SRUN_A.P +0xAC7E | 50 | [srun_a_state_object_setup_ac7e](src/units/srun_a_state_object_setup_ac7e.asm) |
| main 68000 | SRUN_A.P +0x5C7C | 50 | [srun_a_decimal_glyph_field_transfer_5c7c](src/units/srun_a_decimal_glyph_field_transfer_5c7c.asm) |
| main 68000 | SRUN_A.P +0x5BDA | 50 | [srun_a_input_state_tail_handler_5bda](src/units/srun_a_input_state_tail_handler_5bda.asm) |
| main 68000 | SRUN_A.P +0x1346 | 48 | [srun_a_state_asset_transfer_selector_1346](src/units/srun_a_state_asset_transfer_selector_1346.asm) |
| main 68000 | SRUN_A.P +0x132A | 28 | [srun_a_high_byte_table_index_lookup_132a](src/units/srun_a_high_byte_table_index_lookup_132a.asm) |
| main 68000 | SRUN_A.P +0xA69E | 42 | [srun_a_selected_group_index_lookup_a69e](src/units/srun_a_selected_group_index_lookup_a69e.asm) |
| main 68000 | SRUN_A.P +0x5C26 | 34 | [srun_a_object_resource_queue_5c26](src/units/srun_a_object_resource_queue_5c26.asm) |
| main 68000 | SRUN_A.P +0x717E | 30 | [srun_a_table_text_renderer_717e](src/units/srun_a_table_text_renderer_717e.asm) |
| main 68000 | SRUN_A.P +0x7F68 | 48 | [srun_a_threshold_table_mark_7f68](src/units/srun_a_threshold_table_mark_7f68.asm) |
| main 68000 | SRUN_A.P +0x53A8 | 48 | [srun_a_repeated_mask_pass_53a8](src/units/srun_a_repeated_mask_pass_53a8.asm) |
| main 68000 | SRUN_A.P +0x607E | 42 | [srun_a_array_transform_607e](src/units/srun_a_array_transform_607e.asm) |
| main 68000 | SRUN_A.P +0x4FDE | 42 | [srun_a_indexed_dispatch_4fde](src/units/srun_a_indexed_dispatch_4fde.asm) |
| main 68000 | SRUN_A.P +0x66CA | 34 | [srun_a_display_helper_66ca](src/units/srun_a_display_helper_66ca.asm) |
| main 68000 | SRUN_A.P +0x54D8 | 72 | [srun_a_table_handler_54d8](src/units/srun_a_table_handler_54d8.asm) |
| main 68000 | SRUN_A.P +0x13C8 | 284 | [srun_a_slot_insert_13c8](src/units/srun_a_slot_insert_13c8.asm) |
| main 68000 | SRUN_A.P +0x8016 | 130 | [srun_a_record_setup_8016](src/units/srun_a_record_setup_8016.asm) |
| main 68000 | SRUN_A.P +0x16D4 | 126 | [srun_a_pair_block_16d4](src/units/srun_a_pair_block_16d4.asm) |
| main 68000 | SRUN_A.P +0x1562 | 100 | [srun_a_slot_mark_1562](src/units/srun_a_slot_mark_1562.asm) |
| main 68000 | SRUN_A.P +0x7EC8 | 94 | [srun_a_state_branch_7ec8](src/units/srun_a_state_branch_7ec8.asm) |
| main 68000 | SRUN_A.P +0xAA0E | 90 | [srun_a_state_publish_aa0e](src/units/srun_a_state_publish_aa0e.asm) |
| main 68000 | SRUN_A.P +0x618C | 80 | [srun_a_paired_words_618c](src/units/srun_a_paired_words_618c.asm) |
| main 68000 | SRUN_A.P +0x5FCE | 76 | [srun_a_record_publish_5fce](src/units/srun_a_record_publish_5fce.asm) |
| main 68000 | SRUN_A.P +0x7F98 | 70 | [srun_a_entry_filter_7f98](src/units/srun_a_entry_filter_7f98.asm) |
| main 68000 | SRUN_A.P +0x7F26 | 66 | [srun_a_record_mask_7f26](src/units/srun_a_record_mask_7f26.asm) |
| main 68000 | SRUN_A.P +0x5F56 | 56 | [srun_a_table_operand_5f56](src/units/srun_a_table_operand_5f56.asm) |
| main 68000 | SRUN_A.P +0x5CC8 | 50 | [srun_a_record_fields_5cc8](src/units/srun_a_record_fields_5cc8.asm) |
| main 68000 | SRUN_A.P +0x60D4 | 48 | [srun_a_operand_flags_60d4](src/units/srun_a_operand_flags_60d4.asm) |
| main 68000 | SRUN_A.P +0x5DC6 | 46 | [srun_a_record_setup_5dc6](src/units/srun_a_record_setup_5dc6.asm) |
| main 68000 | SRUN_A.P +0x55F6 | 46 | [srun_a_record_flags_55f6](src/units/srun_a_record_flags_55f6.asm) |
| main 68000 | SRUN_A.P +0x60A8 | 20 | [srun_a_pointer_handler_60a8](src/units/srun_a_pointer_handler_60a8.asm) |
| main 68000 | COM_68.P +0x3AA6 | 360 | [com_68_record_builder_3aa6](src/units/com_68_record_builder_3aa6.asm) |
| main 68000 | COM_68.P +0x0126 | 172 | [com_68_startup_init_0126](src/units/com_68_startup_init_0126.asm) |
| main 68000 | SRUN_X.P +0x0298 | 106 | [srun_x_startup_command_setup_0298](src/units/srun_x_startup_command_setup_0298.asm) |
| sub 68000 | SRUN_S.PRG +0x123C | 150 | [srun_s_startup_token_parser_123c](src/units/srun_s_startup_token_parser_123c.asm) |
| sub 68000 | SRUN_S.PRG +0x15FE | 128 | [srun_s_startup_data_process_15fe](src/units/srun_s_startup_data_process_15fe.asm) |
| sub 68000 | SRUN_S.PRG +0x0124 | 66 | [srun_s_command_buffer_dispatch_0124](src/units/srun_s_command_buffer_dispatch_0124.asm) |
| sub 68000 | SRUN_S.PRG +0x00EE | 54 | [srun_s_flag_handshake_00ee](src/units/srun_s_flag_handshake_00ee.asm) |
| main 68000 | SRUN_M.PRG +0x0348 | 238 | [srun_m_startup_data_setup_0348](src/units/srun_m_startup_data_setup_0348.asm) |
| main 68000 | SRUN_X.P +0x01D8 | 186 | [srun_x_session_init_01d8](src/units/srun_x_session_init_01d8.asm) |
| main 68000 | SRUN_X.P +0x01A6 | 30 | [srun_x_startup_gate_01a6](src/units/srun_x_startup_gate_01a6.asm) |
| sub 68000 | SRUN_S.PRG +0x13A6 | 74 | [srun_s_tile_expand_13a6](src/units/srun_s_tile_expand_13a6.asm) |
| sub 68000 | SRUN_S.PRG +0x12D2 | 212 | [srun_s_record_expand_12d2](src/units/srun_s_record_expand_12d2.asm) |
| sub 68000 | SRUN_S.PRG +0x0314 | 114 | [srun_s_table_init_0314](src/units/srun_s_table_init_0314.asm) |
| sub 68000 | SRUN_S.PRG +0x0166 | 38 | [srun_s_sr_init_0166](src/units/srun_s_sr_init_0166.asm) |
| sub 68000 | SRUN_S.PRG +0x0216 | 34 | [srun_s_vector_install_0216](src/units/srun_s_vector_install_0216.asm) |
| main 68000 | SRUN_M.PRG +0x0458 | 154 | [srun_m_startup_fields_0458](src/units/srun_m_startup_fields_0458.asm) |
| main 68000 | SRUN_M.PRG +0x0220 | 184 | [srun_m_startup_init_0220](src/units/srun_m_startup_init_0220.asm) |
| main 68000 | SRUN_M.PRG +0x0436 | 34 | [srun_m_startup_counters_0436](src/units/srun_m_startup_counters_0436.asm) |
| main 68000 | SRUN_M.PRG +0x0310 | 56 | [srun_m_ram_clear_0310](src/units/srun_m_ram_clear_0310.asm) |
| main 68000 | SRUN_A.P +0x18C4 | 76 | [srun_a_script_operand_18c4](src/units/srun_a_script_operand_18c4.asm) |
| main 68000 | SRUN_A.P +0x034A | 198 | [srun_a_scene_initializer_034a](src/units/srun_a_scene_initializer_034a.asm) |
| main 68000 | SRUN_A.P +0x04BE | 70 | [srun_a_config_04be](src/units/srun_a_config_04be.asm) |
| main 68000 | SRUN_A.P +0x0420 | 158 | [srun_a_init_0420](src/units/srun_a_init_0420.asm) |
| main 68000 | SRUN_A.P +0x032C | 30 | [srun_a_interrupt_guard_032c](src/units/srun_a_interrupt_guard_032c.asm) |

`SRUN_S.PRG` is the Sub-CPU 68000 program at Sub Program-RAM base `$010000` (headerless PRG), not `$000000`: a bounded GX trace observed the exact 16 KiB image at `$010000` after the core's 16-bit word swap and entered there at frame 892. The image accesses Sub-CPU gate-array registers `$FF8000-$FF81FF` and Program-RAM routines `$5F10/$5F22/$5F3A`, and has no main-CPU relocation header. The other enrolled modules are main 68000 at `$00FF0000`; they access `$A1200E` and carry the copy header. The same trace reached `$010314` at frame 1091 and `$0112D2` at frame 18895; the `$0113A6` cold-path tile expander was not reached and remains runtime-unobserved. Low-base `$000314`/`$0013A6` hits are bootstrap code, not SRUN_S.

The [2026-11-27 ledger](docs/pre-park-2026-11-27.md) records the attempts, the `$010000` mapping correction and the bounded trace. The [function inventory](reference/function_queue.json) lists additional discovered entries; ownership and coverage are reviewed separately.

## Dated attempt logs

The dated pre-park ledgers are historical and read-only. Find each file in the [Document Index](AGENTS.md#document-index).

## Document index

[AGENTS.md](AGENTS.md#document-index) is the complete index for every tracked Markdown file, including purpose, read trigger and update rule. Preserve the historical ledgers. Keep live checkpoints current.

## Shared matching records, procedures, and generated evidence

| Record or procedure | What it holds | Read when | Update when |
|---|---|---|---|
| [reference/manifest.json](reference/manifest.json) | Canonical input metadata and enrolled exact byte ranges/source units. | Before building, gating, or checking a function identity/range. | Enroll only after source reproduces exact canonical bytes and the static whole-disc gate passes; never change canonical input hashes casually. |
| [reference/inventory.json](reference/inventory.json) | Hash-bound executable-bearing comparison corpus and file identities. | Before uniqueness, table discovery, or corpus-wide claims. | Regenerate only after an inventory change and verify all 46 executable-bearing inputs. |
| [reference/function_queue.json](reference/function_queue.json) | Generated direct-call, indirect-table, and code-gap candidates plus discovery metadata; it is not a denominator. | Before `queue next`, candidate review, or investigating root evidence. | Regenerate after enrollment/discovery inputs change; run `build_function_queue --check` and `queue_discovery --check`. |
| [reference/function_census.json](reference/function_census.json) | Reproducible machine-census counts, exact-body groups, and explicit unresolved denominator status. | For census totals and before discussing coverage denominators. | Regenerate/check after Ghidra catalog or manifest changes; never promote its Ghidra count to a game-function total without reconciliation. |
| [2026-12-01 census reconciliation audit](reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.json) and [recipe](reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.py) | Hash-bound body grouping, actual byte coverage, call/pointer evidence and source-entry differences at 176 authored matches. | Before interpreting a total-function estimate or reviewing the census worklist. | Preserve this snapshot; create a new dated audit when its inputs change. No ownership or denominator is inferred automatically. |
| [reference/ghidra_function_discovery.json](reference/ghidra_function_discovery.json) | Hash-bound per-file Ghidra function spans, exact body ranges, XREF/caller data, and dispatch metadata. | When checking function boundaries, caller roots, or XREFs. | Re-import only after a new bounded headless run; preserve source hashes and schema. |
| [reference/ghidra_vendor_comparison.json](reference/ghidra_vendor_comparison.json) | Comparison-only Ghidra maps for suspected vendor modules against game functions. | When evaluating possible vendor/shared provenance. | Add only new comparative evidence; keep vendor modules out of candidate generation and preserve their bytes. |
| [reference/static-checkpoints/](reference/static-checkpoints/) and [reference/receipts/](reference/receipts/) | Immutable revision-bound gate, component, and runtime evidence. | Before citing a prior gate or runtime result. | Follow WORKFLOW.md after a verified checkpoint; create a new dated/revision-bound set and preserve old evidence. |
| [tools/baseline.py](tools/baseline.py) | Reference verification, extraction, source build, reinsertion, and static/runtime gates. | Before any baseline, build, or gate command. | Change only with workflow changes; preserve canonical dump protection and gate semantics. |
| [tools/build_function_queue.py](tools/build_function_queue.py) | Direct-CFG/discovery inventory plus ignored mtime/SHA-256 cache for 46 executable inputs and additive manifest coverage. | Before queue regeneration, incremental reuse, or debugging count changes. | Change indexing/cache rules deliberately; run a full rebuild, incremental no-op timing check, `--check`, and queue tests. |
| [tools/queue.py](tools/queue.py) | Tier-ranked selection and claim/release/close transitions in the authoritative queue. | Before every queue transition and to inspect the top candidate. | Change when claim, recovery, ranking, dedup, or park-count behavior changes; run the focused queue tests. |
| [tools/queue_priority.py](tools/queue_priority.py) | Complete-CFG exact-byte/signature uniqueness tiers across the verified corpus. | When reviewing why a candidate ranks Tier 1/2/3. | Change only with approved ranking semantics; rerun the queue checks and tests. |
| [tools/queue_dedupe.py](tools/queue_dedupe.py) | Reconciliation and exact CFG-bounded aliases using direct PARTIAL/BLOCKED anchors. | Before any dedup preview/apply and when validating closed alias evidence. | Change when anchor, extent, or journal rules change; never seed batch skips from MATCH or DEDUP_SKIPPED. |
| [tools/queue_discovery.py](tools/queue_discovery.py) and [tests/test_queue_discovery.py](tests/test_queue_discovery.py) | Pointer-table and indexed-dispatch discovery; Discovery v6 gaps require 3+ clean instructions ending RTS/RTE/JMP, explicit XREF/table-root support, and no Ghidra-body overlap. | Before scanning or interpreting indirect/code-gap candidates. | Change discovery rules/limits; regenerate, pass `queue_discovery --check`, and run focused tests. |
| [tools/sync_workspaces.py](tools/sync_workspaces.py) | Legacy optional workspace synchronization utility. | Only for an explicitly authorized separate workflow. | Not used by the single-checkout workflow. |
| [tests/test_build_function_queue_incremental.py](tests/test_build_function_queue_incremental.py) | Incremental cache hits, additive manifest coverage, and invalidation behavior. | Before changing queue-cache behavior or investigating timing. | Extend for each cache transition; run under `doctor --full`. |
| [tools/ghidra_discover.py](tools/ghidra_discover.py) and [tools/ghidra/ExportFunctionMetadata.java](tools/ghidra/ExportFunctionMetadata.java) | Bounded headless Ghidra analysis and schema-versioned function/XREF/body-range exports. | Before refreshing function metadata or checking an exported body/root. | Change when schemas, address mapping, analysis bounds, or export fields change; regenerate reports and verify hashes. |
| [tools/function_census.py](tools/function_census.py) | Strict M68000 validation, exact-body grouping, and census report generation/checking. | Before regenerating or interpreting census totals. | Change with census definitions/logic; run `function_census --check` and focused tests. |
| [tools/verify_receipts.py](tools/verify_receipts.py) | Checks committed receipt claims against Git history, manifest, and source. | Before publishing or reviewing a historical evidence bundle. | Change only for a receipt schema/verification change while retaining historical compatibility. |
| [tests/test_queue_pipeline.py](tests/test_queue_pipeline.py), [tests/test_queue.py](tests/test_queue.py), [tests/test_ghidra_discover.py](tests/test_ghidra_discover.py), and [tests/test_verify_receipts.py](tests/test_verify_receipts.py) | Focused coverage for queue ranking/claims, Ghidra imports, and receipt validation. | Before changing the tested behavior and when diagnosing a failure. | Extend with each relevant behavior/schema change; run `doctor --full` before a verified checkpoint. |
| [config/function_queue_attempts.jsonl](config/function_queue_attempts.jsonl) and [config/function_queue_state.json](config/function_queue_state.json) | Authoritative queue journal and state in this checkout. | Before claims or reconciliation. | Preserve journal history and use the local queue commands. |
| External backup root, configured in ignored `config/local.paths.json` | Historical Git bundles. | For read-only checkpoint verification. | Read-only; never create, change, move or delete a backup. |
| [Historical 191-match handoff evidence](reference/static-checkpoints/clean-handoff-191-a4693c2e-2026-12-01/evidence.json) | Historical 191-match receipt, queue audit and session reconciliation. Superseded for current state by the clean 206-match handoff below. | Historical checkpoint review. | Immutable; preserve. |
| [Clean 206-match handoff evidence](reference/static-checkpoints/clean-handoff-206-b935be09-2026-12-01/evidence.json) | Historical receipt, open-tier audit, 17-attempt reconciliation and validation results at the prior handoff. | Historical checkpoint review. | Immutable; create a fresh checkpoint when inputs change. |
