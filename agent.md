# Shadowrun documentation index

Start with [the authoritative matching procedure](docs/definitions.md), check the dated attempt logs, and then select an eligible function from the handoff. The lead reviews each result and dispatches the next action.

For the game-function total and coverage denominator, follow the [function census and authored denominator plan](docs/FUNCTION_CENSUS.md). It tracks which Ghidra/census steps are verified and which root, code/data, and ownership reconciliation remains open; the current 21,479 Ghidra entries are not a confirmed game-function total.

## Current matching checkpoint

There are **128 total authored matches**: the historical 734-byte pilot plus 127 post-pilot units. Total authored coverage is 13,092 bytes.

The static whole-disc gate passed for 128 assembled ranges including the pilot (127 manifest assembly units), preserving 190,416,092 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0b6cadd90e96b2`. Receipt SHA-256: `5c4a3e3c621ab7a5df9fa1da9a21173a1d5e5150018e8ed2be116e198cb25acf`. Runtime execution of the new functions remains unobserved.

Overnight continuation from the 29-unit checkpoint: 97 additional matched functions, 9,220 bytes. Latest accepted units include SRUN_A.P +0x7DB4 (14 bytes), +0x7AC8 (16 bytes), +0x564A (20 bytes), +0x5CAE (26 bytes), +0x7A14 (26 bytes), +0x132A (28 bytes), and +0x7D98 (28 bytes). Individual entry, boundary and ownership reasoning is recorded in the dated ledgers; ownership classifications remain binary-evidence inferences, with helper/shared bodies preserved.

The pre-Ghidra 5,861-entry queue had 895 journal closures. The refreshed candidate inventory has 21,549 entries and the authoritative queue has 1,583 closed identities (1,369 DEDUP_SKIPPED, 121 MATCH, 66 BLOCKED, 27 PARTIAL), with 0 active claims. These are candidates, not a complete-function denominator.

Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.

SRUN_A.P +0x7A14 is now matched as a 26-byte Tier 1 body; its only incoming direct call is +0x6792 in +0x66EC. The preceding unclassified +0x79E8 path falls through into the suffix and remains outside the enrolled range.

SRUN_A.P +0x132A is a 28-byte Tier 1 lookup routine. It compares D1's high byte with eight bytes at $FFCF9A and returns a zero-based index on a match; no match also returns zero. Its direct caller stores the result at A0+$4C and indexes a state byte at $FFC8A0. Exact bytes and complete signature are unique across the 46-file corpus. See the dated ledger and [matching notes](docs/MATCHING.md). Runtime remains unobserved.

SRUN_A.P +0x7D98 is a 28-byte Tier 1 carry-return comparison. It sets C when unsigned $FFBD28 is below D0 masked to its low word; all eight local callers test C with BCC. SRUN_M.PRG +0x0436 initializes $FFBD28, while adjacent SRUN_A routines +0x7DB4/+0x7DC2 adjust and read it. This supports game-specific ownership as an inference; the value meaning remains unknown. See [matching notes](docs/MATCHING.md). Runtime remains unobserved.

## Verified functions since the pilot

| CPU | File and entry | Bytes | Maintained source |
|---|---|---:|---|
| main 68000 | COM_22.P +0xA570 | 146 | [com_22_record_pool_attribute_update_a570](src/units/com_22_record_pool_attribute_update_a570.asm) |
| main 68000 | COM_30.P +0xA562 | 36 | [com_30_record_action_state_set_a562](src/units/com_30_record_action_state_set_a562.asm) |
| main 68000 | COM_31.P +0xA4DE | 56 | [com_31_record_pool_continuation_select_a4de](src/units/com_31_record_pool_continuation_select_a4de.asm) |
| main 68000 | COM_32.P +0xA512 | 40 | [com_32_periodic_action_task_setup_a512](src/units/com_32_periodic_action_task_setup_a512.asm) |
| main 68000 | COM_68.P +0x0126 | 172 | [com_68_startup_init_0126](src/units/com_68_startup_init_0126.asm) |
| main 68000 | COM_68.P +0x3AA6 | 360 | [com_68_record_builder_3aa6](src/units/com_68_record_builder_3aa6.asm) |
| main 68000 | SRUN_A.P +0x032C | 30 | [srun_a_interrupt_guard_032c](src/units/srun_a_interrupt_guard_032c.asm) |
| main 68000 | SRUN_A.P +0x034A | 198 | [srun_a_scene_initializer_034a](src/units/srun_a_scene_initializer_034a.asm) |
| main 68000 | SRUN_A.P +0x0420 | 158 | [srun_a_init_0420](src/units/srun_a_init_0420.asm) |
| main 68000 | SRUN_A.P +0x04BE | 70 | [srun_a_config_04be](src/units/srun_a_config_04be.asm) |
| main 68000 | SRUN_A.P +0x132A | 28 | [srun_a_high_byte_table_index_lookup_132a](src/units/srun_a_high_byte_table_index_lookup_132a.asm) |
| main 68000 | SRUN_A.P +0x1346 | 48 | [srun_a_state_asset_transfer_selector_1346](src/units/srun_a_state_asset_transfer_selector_1346.asm) |
| main 68000 | SRUN_A.P +0x13C8 | 284 | [srun_a_slot_insert_13c8](src/units/srun_a_slot_insert_13c8.asm) |
| main 68000 | SRUN_A.P +0x1562 | 100 | [srun_a_slot_mark_1562](src/units/srun_a_slot_mark_1562.asm) |
| main 68000 | SRUN_A.P +0x169C | 56 | [srun_a_indexed_state_marks_169c](src/units/srun_a_indexed_state_marks_169c.asm) |
| main 68000 | SRUN_A.P +0x16D4 | 126 | [srun_a_pair_block_16d4](src/units/srun_a_pair_block_16d4.asm) |
| main 68000 | SRUN_A.P +0x18C4 | 76 | [srun_a_script_operand_18c4](src/units/srun_a_script_operand_18c4.asm) |
| main 68000 | SRUN_A.P +0x4FDE | 42 | [srun_a_indexed_dispatch_4fde](src/units/srun_a_indexed_dispatch_4fde.asm) |
| main 68000 | SRUN_A.P +0x53A8 | 48 | [srun_a_repeated_mask_pass_53a8](src/units/srun_a_repeated_mask_pass_53a8.asm) |
| main 68000 | SRUN_A.P +0x54D8 | 72 | [srun_a_table_handler_54d8](src/units/srun_a_table_handler_54d8.asm) |
| main 68000 | SRUN_A.P +0x55F6 | 46 | [srun_a_record_flags_55f6](src/units/srun_a_record_flags_55f6.asm) |
| main 68000 | SRUN_A.P +0x5672 | 76 | [srun_a_asset_transfer_continuation_5672](src/units/srun_a_asset_transfer_continuation_5672.asm) |
| main 68000 | SRUN_A.P +0x56BE | 82 | [srun_a_state_gated_resource_stager_56be](src/units/srun_a_state_gated_resource_stager_56be.asm) |
| main 68000 | SRUN_A.P +0x5710 | 52 | [srun_a_descriptor_pair_setup_5710](src/units/srun_a_descriptor_pair_setup_5710.asm) |
| main 68000 | SRUN_A.P +0x5BDA | 50 | [srun_a_input_state_tail_handler_5bda](src/units/srun_a_input_state_tail_handler_5bda.asm) |
| main 68000 | SRUN_A.P +0x5C26 | 34 | [srun_a_object_resource_queue_5c26](src/units/srun_a_object_resource_queue_5c26.asm) |
| main 68000 | SRUN_A.P +0x5C48 | 52 | [srun_a_pair_numeric_field_setup_5c48](src/units/srun_a_pair_numeric_field_setup_5c48.asm) |
| main 68000 | SRUN_A.P +0x5C7C | 50 | [srun_a_decimal_glyph_field_transfer_5c7c](src/units/srun_a_decimal_glyph_field_transfer_5c7c.asm) |
| main 68000 | SRUN_A.P +0x5CC8 | 50 | [srun_a_record_fields_5cc8](src/units/srun_a_record_fields_5cc8.asm) |
| main 68000 | SRUN_A.P +0x5DC6 | 46 | [srun_a_record_setup_5dc6](src/units/srun_a_record_setup_5dc6.asm) |
| main 68000 | SRUN_A.P +0x5EA0 | 96 | [srun_a_indexed_asset_transfer_continuation_5ea0](src/units/srun_a_indexed_asset_transfer_continuation_5ea0.asm) |
| main 68000 | SRUN_A.P +0x5F00 | 70 | [srun_a_continuation_transfer_handler_5f00](src/units/srun_a_continuation_transfer_handler_5f00.asm) |
| main 68000 | SRUN_A.P +0x5F56 | 56 | [srun_a_table_operand_5f56](src/units/srun_a_table_operand_5f56.asm) |
| main 68000 | SRUN_A.P +0x5FCE | 76 | [srun_a_record_publish_5fce](src/units/srun_a_record_publish_5fce.asm) |
| main 68000 | SRUN_A.P +0x607E | 42 | [srun_a_array_transform_607e](src/units/srun_a_array_transform_607e.asm) |
| main 68000 | SRUN_A.P +0x60A8 | 20 | [srun_a_pointer_handler_60a8](src/units/srun_a_pointer_handler_60a8.asm) |
| main 68000 | SRUN_A.P +0x60D4 | 48 | [srun_a_operand_flags_60d4](src/units/srun_a_operand_flags_60d4.asm) |
| main 68000 | SRUN_A.P +0x618C | 80 | [srun_a_paired_words_618c](src/units/srun_a_paired_words_618c.asm) |
| main 68000 | SRUN_A.P +0x65D2 | 74 | [srun_a_selection_value_check_65d2](src/units/srun_a_selection_value_check_65d2.asm) |
| main 68000 | SRUN_A.P +0x661C | 50 | [srun_a_state_value_advance_661c](src/units/srun_a_state_value_advance_661c.asm) |
| main 68000 | SRUN_A.P +0x6680 | 74 | [srun_a_compact_state_list_builder_6680](src/units/srun_a_compact_state_list_builder_6680.asm) |
| main 68000 | SRUN_A.P +0x66CA | 34 | [srun_a_display_helper_66ca](src/units/srun_a_display_helper_66ca.asm) |
| main 68000 | SRUN_A.P +0x70FA | 132 | [srun_a_selection_text_dispatcher_70fa](src/units/srun_a_selection_text_dispatcher_70fa.asm) |
| main 68000 | SRUN_A.P +0x717E | 30 | [srun_a_table_text_renderer_717e](src/units/srun_a_table_text_renderer_717e.asm) |
| main 68000 | SRUN_A.P +0x719C | 208 | [srun_a_panel_field_renderer_719c](src/units/srun_a_panel_field_renderer_719c.asm) |
| main 68000 | SRUN_A.P +0x7A2E | 154 | [srun_a_glyph_and_decimal_stager_7a2e](src/units/srun_a_glyph_and_decimal_stager_7a2e.asm) |
| main 68000 | SRUN_A.P +0x7AD8 | 344 | [srun_a_list_selection_callback_7ad8](src/units/srun_a_list_selection_callback_7ad8.asm) |
| main 68000 | SRUN_A.P +0x7C6C | 42 | [srun_a_compact_selection_index_resolver_7c6c](src/units/srun_a_compact_selection_index_resolver_7c6c.asm) |
| main 68000 | SRUN_A.P +0x7CA4 | 126 | [srun_a_selection_row_renderer_7ca4](src/units/srun_a_selection_row_renderer_7ca4.asm) |
| main 68000 | SRUN_A.P +0x7AC8 | 16 | [srun_a_digit_glyph_record_writer_7ac8](src/units/srun_a_digit_glyph_record_writer_7ac8.asm) |
| main 68000 | SRUN_A.P +0x7A14 | 26 | [srun_a_dispatch_state_initializer_7a14](src/units/srun_a_dispatch_state_initializer_7a14.asm) |
| main 68000 | SRUN_A.P +0x7D98 | 28 | [srun_a_global_value_compare_carry_7d98](src/units/srun_a_global_value_compare_carry_7d98.asm) |
| main 68000 | SRUN_A.P +0x7DB4 | 14 | [srun_a_state_value_counter_adjustment_7db4](src/units/srun_a_state_value_counter_adjustment_7db4.asm) |
| main 68000 | SRUN_A.P +0x7EC8 | 94 | [srun_a_state_branch_7ec8](src/units/srun_a_state_branch_7ec8.asm) |
| main 68000 | SRUN_A.P +0x7F26 | 66 | [srun_a_record_mask_7f26](src/units/srun_a_record_mask_7f26.asm) |
| main 68000 | SRUN_A.P +0x7F68 | 48 | [srun_a_threshold_table_mark_7f68](src/units/srun_a_threshold_table_mark_7f68.asm) |
| main 68000 | SRUN_A.P +0x7F98 | 70 | [srun_a_entry_filter_7f98](src/units/srun_a_entry_filter_7f98.asm) |
| main 68000 | SRUN_A.P +0x8016 | 130 | [srun_a_record_setup_8016](src/units/srun_a_record_setup_8016.asm) |
| main 68000 | SRUN_A.P +0xA522 | 140 | [srun_a_active_asset_entry_builder_a522](src/units/srun_a_active_asset_entry_builder_a522.asm) |
| main 68000 | SRUN_A.P +0xA69E | 42 | [srun_a_selected_group_index_lookup_a69e](src/units/srun_a_selected_group_index_lookup_a69e.asm) |
| main 68000 | SRUN_A.P +0xA6E0 | 54 | [srun_a_state_table_index_lookup_a6e0](src/units/srun_a_state_table_index_lookup_a6e0.asm) |
| main 68000 | SRUN_A.P +0xA816 | 128 | [srun_a_overlay_state_field_transfer_a816](src/units/srun_a_overlay_state_field_transfer_a816.asm) |
| main 68000 | SRUN_A.P +0xA896 | 250 | [srun_a_state_pointer_resolver_a896](src/units/srun_a_state_pointer_resolver_a896.asm) |
| main 68000 | SRUN_A.P +0xAA0E | 90 | [srun_a_state_publish_aa0e](src/units/srun_a_state_publish_aa0e.asm) |
| main 68000 | SRUN_A.P +0xAC7E | 50 | [srun_a_state_object_setup_ac7e](src/units/srun_a_state_object_setup_ac7e.asm) |
| main 68000 | SRUN_A.P +0xADBE | 188 | [srun_a_script_text_stream_handler_adbe](src/units/srun_a_script_text_stream_handler_adbe.asm) |
| main 68000 | SRUN_M.PRG +0x0220 | 184 | [srun_m_startup_init_0220](src/units/srun_m_startup_init_0220.asm) |
| main 68000 | SRUN_M.PRG +0x02D8 | 56 | [srun_m_overlay_state_service_initializer_2d8](src/units/srun_m_overlay_state_service_initializer_2d8.asm) |
| main 68000 | SRUN_M.PRG +0x0310 | 56 | [srun_m_ram_clear_0310](src/units/srun_m_ram_clear_0310.asm) |
| main 68000 | SRUN_M.PRG +0x0348 | 238 | [srun_m_startup_data_setup_0348](src/units/srun_m_startup_data_setup_0348.asm) |
| main 68000 | SRUN_M.PRG +0x0436 | 34 | [srun_m_startup_counters_0436](src/units/srun_m_startup_counters_0436.asm) |
| main 68000 | SRUN_M.PRG +0x0458 | 154 | [srun_m_startup_fields_0458](src/units/srun_m_startup_fields_0458.asm) |
| main 68000 | SRUN_M.PRG +0x36E4 | 58 | [srun_m_table_record_resource_initializer_36e4](src/units/srun_m_table_record_resource_initializer_36e4.asm) |
| main 68000 | SRUN_M.PRG +0x3B2C | 196 | [srun_m_state_grid_renderer_3b2c](src/units/srun_m_state_grid_renderer_3b2c.asm) |
| main 68000 | SRUN_M.PRG +0x3CF6 | 50 | [srun_m_table_record_field_writer_3cf6](src/units/srun_m_table_record_field_writer_3cf6.asm) |
| main 68000 | SRUN_M.PRG +0x3E74 | 86 | [srun_m_table_pointer_record_handler_3e74](src/units/srun_m_table_pointer_record_handler_3e74.asm) |
| main 68000 | SRUN_M.PRG +0x3EF6 | 134 | [srun_m_table_record_setup_3ef6](src/units/srun_m_table_record_setup_3ef6.asm) |
| main 68000 | SRUN_M.PRG +0x4038 | 86 | [srun_m_record_pair_setup_helper_4038](src/units/srun_m_record_pair_setup_helper_4038.asm) |
| main 68000 | SRUN_M.PRG +0x409C | 104 | [srun_m_table_record_mode_initializer_409c](src/units/srun_m_table_record_mode_initializer_409c.asm) |
| main 68000 | SRUN_M.PRG +0x41D6 | 154 | [srun_m_resource_sequence_callback_41d6](src/units/srun_m_resource_sequence_callback_41d6.asm) |
| main 68000 | SRUN_M.PRG +0x44C2 | 584 | [srun_m_sequence_callback_44c2](src/units/srun_m_sequence_callback_44c2.asm) |
| main 68000 | SRUN_M.PRG +0x470A | 90 | [srun_m_sequence_callback_step_470a](src/units/srun_m_sequence_callback_step_470a.asm) |
| main 68000 | SRUN_M.PRG +0x47C0 | 62 | [srun_m_table_record_initializer_47c0](src/units/srun_m_table_record_initializer_47c0.asm) |
| main 68000 | SRUN_M.PRG +0x4C90 | 86 | [srun_m_table_record_dispatch_4c90](src/units/srun_m_table_record_dispatch_4c90.asm) |
| main 68000 | SRUN_M.PRG +0x4D44 | 66 | [srun_m_table_record_value_initializer_4d44](src/units/srun_m_table_record_value_initializer_4d44.asm) |
| main 68000 | SRUN_M.PRG +0x4DD6 | 96 | [srun_m_selection_record_state_handler_4dd6](src/units/srun_m_selection_record_state_handler_4dd6.asm) |
| main 68000 | SRUN_M.PRG +0x50F4 | 62 | [srun_m_table_record_status_initializer_50f4](src/units/srun_m_table_record_status_initializer_50f4.asm) |
| sub 68000 | SRUN_S.PRG +0x00EE | 54 | [srun_s_flag_handshake_00ee](src/units/srun_s_flag_handshake_00ee.asm) |
| sub 68000 | SRUN_S.PRG +0x0124 | 66 | [srun_s_command_buffer_dispatch_0124](src/units/srun_s_command_buffer_dispatch_0124.asm) |
| sub 68000 | SRUN_S.PRG +0x0166 | 38 | [srun_s_sr_init_0166](src/units/srun_s_sr_init_0166.asm) |
| sub 68000 | SRUN_S.PRG +0x0216 | 34 | [srun_s_vector_install_0216](src/units/srun_s_vector_install_0216.asm) |
| sub 68000 | SRUN_S.PRG +0x0274 | 28 | [srun_s_shared_counter_ack_0274](src/units/srun_s_shared_counter_ack_0274.asm) |
| sub 68000 | SRUN_S.PRG +0x0314 | 114 | [srun_s_table_init_0314](src/units/srun_s_table_init_0314.asm) |
| sub 68000 | SRUN_S.PRG +0x04C8 | 60 | [srun_s_buffer_descriptor_pair_append_04c8](src/units/srun_s_buffer_descriptor_pair_append_04c8.asm) |
| sub 68000 | SRUN_S.PRG +0x0504 | 54 | [srun_s_buffer_descriptor_append_0504](src/units/srun_s_buffer_descriptor_append_0504.asm) |
| sub 68000 | SRUN_S.PRG +0x0618 | 242 | [srun_s_display_mode_builder_0618](src/units/srun_s_display_mode_builder_0618.asm) |
| sub 68000 | SRUN_S.PRG +0x07CA | 140 | [srun_s_matrix_record_builder_07ca](src/units/srun_s_matrix_record_builder_07ca.asm) |
| sub 68000 | SRUN_S.PRG +0x0A5A | 24 | [srun_s_table_result_pair_handler_0a5a](src/units/srun_s_table_result_pair_handler_0a5a.asm) |
| sub 68000 | SRUN_S.PRG +0x0A96 | 38 | [srun_s_table_status_handler_0a96](src/units/srun_s_table_status_handler_0a96.asm) |
| sub 68000 | SRUN_S.PRG +0x0AD6 | 98 | [srun_s_table_status_sequence_0ad6](src/units/srun_s_table_status_sequence_0ad6.asm) |
| sub 68000 | SRUN_S.PRG +0x123C | 150 | [srun_s_startup_token_parser_123c](src/units/srun_s_startup_token_parser_123c.asm) |
| sub 68000 | SRUN_S.PRG +0x12D2 | 212 | [srun_s_record_expand_12d2](src/units/srun_s_record_expand_12d2.asm) |
| sub 68000 | SRUN_S.PRG +0x13A6 | 74 | [srun_s_tile_expand_13a6](src/units/srun_s_tile_expand_13a6.asm) |
| sub 68000 | SRUN_S.PRG +0x13F0 | 224 | [srun_s_alternate_record_expand_13f0](src/units/srun_s_alternate_record_expand_13f0.asm) |
| sub 68000 | SRUN_S.PRG +0x153C | 90 | [srun_s_status_record_handler_153c](src/units/srun_s_status_record_handler_153c.asm) |
| sub 68000 | SRUN_S.PRG +0x15FE | 128 | [srun_s_startup_data_process_15fe](src/units/srun_s_startup_data_process_15fe.asm) |
| sub 68000 | SRUN_S.PRG +0x167E | 232 | [srun_s_record_payload_expand_167e](src/units/srun_s_record_payload_expand_167e.asm) |
| main 68000 | SRUN_X.P +0x01A6 | 30 | [srun_x_startup_gate_01a6](src/units/srun_x_startup_gate_01a6.asm) |
| main 68000 | SRUN_X.P +0x01D8 | 186 | [srun_x_session_init_01d8](src/units/srun_x_session_init_01d8.asm) |
| main 68000 | SRUN_X.P +0x0298 | 106 | [srun_x_startup_command_setup_0298](src/units/srun_x_startup_command_setup_0298.asm) |
| main 68000 | SRUN_X.P +0x048E | 84 | [srun_x_vblank_vdp_state_update_048e](src/units/srun_x_vblank_vdp_state_update_048e.asm) |
| main 68000 | SRUN_X.P +0x1A8A | 62 | [srun_x_mailbox_script_command_1a8a](src/units/srun_x_mailbox_script_command_1a8a.asm) |
| main 68000 | SRUN_X.P +0x1F1E | 130 | [srun_x_script_record_handler_1f1e](src/units/srun_x_script_record_handler_1f1e.asm) |
| main 68000 | SRUN_X.P +0x3494 | 86 | [srun_x_state_stream_task_setup_3494](src/units/srun_x_state_stream_task_setup_3494.asm) |
| main 68000 | SRUN_X.P +0x34FA | 50 | [srun_x_state_callback_enqueue_34fa](src/units/srun_x_state_callback_enqueue_34fa.asm) |
| main 68000 | SRUN_X.P +0x3628 | 294 | [srun_x_state_stream_transfer_handler_3628](src/units/srun_x_state_stream_transfer_handler_3628.asm) |
| main 68000 | SRUN_X.P +0x376C | 32 | [srun_x_script_transition_dispatch_376c](src/units/srun_x_script_transition_dispatch_376c.asm) |
| main 68000 | SRUN_X.P +0x378C | 68 | [srun_x_script_queue_record_378c](src/units/srun_x_script_queue_record_378c.asm) |
| main 68000 | SRUN_X.P +0x3830 | 54 | [srun_x_state_table_record_load_3830](src/units/srun_x_state_table_record_load_3830.asm) |
| main 68000 | SRUN_X.P +0x3866 | 28 | [srun_x_selected_record_dispatch_3866](src/units/srun_x_selected_record_dispatch_3866.asm) |
| main 68000 | SRUN_X.P +0x38FE | 58 | [srun_x_state_random_callback_gate_38fe](src/units/srun_x_state_random_callback_gate_38fe.asm) |
| main 68000 | SRUN_X.P +0x39AA | 144 | [srun_x_scene_snapshot_dispatch_39aa](src/units/srun_x_scene_snapshot_dispatch_39aa.asm) |
| main 68000 | SRUN_X.P +0x3A6E | 94 | [srun_x_scene_record_transfer_modes_3a6e](src/units/srun_x_scene_record_transfer_modes_3a6e.asm) |
| main 68000 | SRUN_X.P +0x3BFA | 70 | [srun_x_scene_buffer_record_transfer_3bfa](src/units/srun_x_scene_buffer_record_transfer_3bfa.asm) |
| main 68000 | SRUN_X.P +0x3F76 | 126 | [srun_x_script_transfer_queue_setup_3f76](src/units/srun_x_script_transfer_queue_setup_3f76.asm) |
| main 68000 | SRUN_A.P +0x564A | 20 | [srun_a_word_ram_pair_mirror_564a](src/units/srun_a_word_ram_pair_mirror_564a.asm) |
| main 68000 | SRUN_A.P +0x5CAE | 26 | [srun_a_word_ram_glyph_stride_transfer_5cae](src/units/srun_a_word_ram_glyph_stride_transfer_5cae.asm) |

`SRUN_S.PRG` is the Sub-CPU 68000 program at Sub Program-RAM base `$010000` (headerless PRG), not `$000000`: a bounded GX trace observed the exact 16 KiB image at `$010000` after the core's 16-bit word swap and entered there at frame 892. The image accesses Sub-CPU gate-array registers `$FF8000-$FF81FF` and Program-RAM routines `$5F10/$5F22/$5F3A`, and has no main-CPU relocation header. The other enrolled modules are main 68000 at `$00FF0000`; they access `$A1200E` and carry the copy header. The same trace reached `$010314` at frame 1091 and `$0112D2` at frame 18895; the `$0113A6` cold-path tile expander was not reached and remains runtime-unobserved. Low-base `$000314`/`$0013A6` hits are bootstrap code, not SRUN_S.

The [2026-11-27 ledger](docs/pre-park-2026-11-27.md) records the attempts, the `$010000` mapping correction and the bounded trace. The [function inventory](reference/function_queue.json) lists additional discovered entries; ownership and coverage are reviewed separately.

## Project documents

| File | Purpose | Update when |
|---|---|---|
| [AGENTS.md](AGENTS.md) | Agent entry point, hard rules and command list. | Project-wide instructions or public commands change. |
| [README.md](README.md) | Human entry point and quickstart. | Setup or normal entry points change. |
| [definitions.md](docs/definitions.md) | Authoritative definitions, budgets, model ladder, audit schema and decision history. | User direction, approved revisions or recorded assumptions change. |
| [DISCOVERY.md](docs/DISCOVERY.md) | Indirect-pointer, indexed-dispatch and code-gap algorithms, conservative limits, consumer evidence and acceptance rules. | Update when discovery or its limitations change. |
| [FUNCTION_CENSUS.md](docs/FUNCTION_CENSUS.md) | Function-instance, exact-body, and game-authored denominator definitions; staged census plan and completion record. | Update each step when its required evidence is completed; keep unresolved counts explicit. |
| [`FLAG_EVIDENCE.md`](docs/FLAG_EVIDENCE.md) | Byte evidence for assembler/compiler flags and encoding choices. | Add bounded experiments, selected flags, emitted-byte effects, and rejected alternatives whenever build flags change. |
| [`HANDOFF.md`](docs/HANDOFF.md) | Current checkpoint, exact three-task queue, fixed paths, and active constraints. | Update after five substantive reviews, a MATCH, aggregate queue reconciliation, or a material path/blocker change; do not add a summary paragraph per DEDUP_SKIPPED. |
| [`LAYOUT.md`](docs/LAYOUT.md) | Disc/filesystem geometry and bounded component/runtime layout. | Update when offsets, extents, span maps, padding, load addresses, or component boundaries are established or corrected. |
| [`LINKER.md`](docs/LINKER.md) | Link/reinsertion layout decisions and preservation requirements. | Record any linker selection, link layout, relocation behavior, or reinsertion constraint/evidence. |
| [`MATCHING.md`](docs/MATCHING.md) | Exact-match order, comparison rules, and current component/static-gate evidence. | Update when a component, reinsertion, whole-image, or diagnostic comparison is added or its result changes. |
| [`PERMUTER.md`](docs/PERMUTER.md) | Permuter policy and configuration status. | Update only when a compiler/permuter becomes justified; record pins, search scope, reproducibility, and verified result. |
| [`PLAN.md`](docs/PLAN.md) | Milestone scope, accepted decisions, and staged acceptance gates. | Update when scope/decisions change or a gate becomes VERIFIED; never mark runtime/static work interchangeably. |
| [`PRAGMAS.md`](docs/PRAGMAS.md) | Compiler pragma and exceptional assembly/encoding rationale. | Add exact ranges, necessity, readable alternatives, and byte verification whenever an exception is introduced. |
| [`PROGRESS.md`](docs/PROGRESS.md) | Chronological three-line checkpoint entries. | Keep one current State/Evidence/Next checkpoint; refresh it after five substantive reviews, a MATCH, or a material correction, not per duplicate. |
| [`REFERENCE.md`](docs/REFERENCE.md) | Canonical dump/BIOS fingerprints and authoritative address terminology. | Update when a reference input is supplied/validated/corrected or a primary source changes interpretation. |
| [`STATUS.md`](docs/STATUS.md) | Current VERIFIED versus PLANNED facts and vendor-boundary status. | Update after five substantive reviews, a MATCH, a gate result, or a provenance classification change; aggregate deterministic duplicate batches. |
| [`STUCK.md`](docs/STUCK.md) | Unresolved questions, required evidence, and safest next action. | Add/change/remove rows when an issue appears, its evidence threshold changes, or it is resolved. |
| [`TOOLCHAIN.md`](docs/TOOLCHAIN.md) | Pinned native tools, hashes, licenses, invocations, and runtime setup. | Update when any tool/package/config/version/hash/license or qualified invocation changes. |
| [`WORKFLOW.md`](docs/WORKFLOW.md) | End-to-end source, build, reinsertion, backup, and runtime proof process. | Update when an implemented workflow stage or acceptance procedure changes; preserve the separation of byte and runtime proof. |

## Dated attempt logs

- [pre-park-2026-11-26.md](docs/pre-park-2026-11-26.md) — decisions, escalations, attempts, match evidence and retry conditions for 2026-11-26. Add a link on first use of each date. Append a match checkpoint above on every MATCH.

- [pre-park-2026-11-27.md](docs/pre-park-2026-11-27.md) — resumed attempts, outcomes and retry conditions.

- [pre-park-2026-11-28.md](docs/pre-park-2026-11-28.md) — attempts, outcomes, escalation transitions and retry conditions for the revised model ladder.
- [pre-park-2026-11-29.md](docs/pre-park-2026-11-29.md) - attempts, outcomes, park changes and retry conditions for 2026-11-29.


## Shared matching records

| Record | What it establishes | When to update |
|---|---|---|
| [Indirect-handler static audit](reference/static-checkpoints/indirect-handlers-2026-11-29/evidence.json) | Source-revision-bound four-handler hashes, complete uniqueness counts, assembly receipts, clean doctor result and static disc receipt. No runtime claim. | Preserve this checkpoint; create a new dated set for later batches. |
| [Overnight static audit](reference/static-checkpoints/overnight-2026-11-29-b74f2e0/evidence.json) | Revision-bound ten-match / 808-byte overnight checkpoint, one preserved boundary/provenance blocker, clean doctor and static ISO evidence. The goal remains active. | Preserve this audit; add new sets for later progress checkpoints. |
| [Historical receipts](reference/receipts/) | Revision-bound component comparisons and natural pilot trace. | After an enrolled source checkpoint passes the full gate, follow [WORKFLOW.md](docs/WORKFLOW.md) to publish a new set. Preserve previous sets. |
| [Receipt verifier](tools/verify_receipts.py) | Checks committed receipt claims against Git history, manifest and source. | Update only with schema changes, preserving historical receipt validation. |
| [Queue command](tools/queue.py) | Lists tier-ranked candidates and manages claims and attempt transitions. | Update when claim, recovery, ranking, deduplication, or park-count behavior changes; run queue tests. |
| [Priority scorer](tools/queue_priority.py) | Verifies all 46 inventory-listed executable-bearing files, computes complete CFG extents before hashing, ranks exact bytes and aligned mnemonic/size signatures, and emits no operands or reconstructed code. | Update when corpus verification, CFG boundaries or tier scoring changes. |
| [Exact dedup batch](tools/queue_dedupe.py) | Reconciles prior batches and closes exact CFG-bounded aliases anchored directly to PARTIAL/BLOCKED spans; zero parks and helper calls. | Update when CFG extent, verified-span or batch event rules change. |
| [Discovery scanner](tools/queue_discovery.py) and [tests](tests/test_queue_discovery.py) | Validated runtime pointer runs, bounded indexed JMP/JSR instruction slots and conservative terminal CFG code gaps; no vendor-module discovery. | Update with discovery rules; regenerate and check the queue. |
| [Candidate inventory](reference/function_queue.json) | Reproducible direct-call, indirect-table and core-code-gap candidates; identities are not a total-function count. | Regenerate when inventory inputs or enrollment changes. All indirect and gap entries require boundary and ownership review. |
| [Function census tool](tools/function_census.py), [report](reference/function_census.json) | Hash-bound Ghidra entry inventory, strict M68000 entry/body decoding, exact-body grouping, and explicit denominator blockers. | Regenerate after Ghidra catalog or manifest changes; do not label provisional counts as the authored denominator. |
| [Queue pipeline tests](tests/test_queue_pipeline.py) | Focused tests for uniqueness tiers, CFG boundaries, corpus hashes, exact-only batching, worker authorization and integrated gate receipts. | Extend when queue ranking or deduplication behavior changes. |
| [Queue journal](config/function_queue_attempts.jsonl) and [claim state](config/function_queue_state.json) | Attempt ownership and outcomes in this shared checkout. | Use the queue commands for transitions. Add the interpretation and next hypothesis to the dated ledger. |

- [pre-park-2026-11-30.md](docs/pre-park-2026-11-30.md) - overnight matching attempts, evidence and retry triggers.
