; Shadowrun Sega CD -- Calculate the action result from record action tables.
;
; Reference COM_23.P [0x917A,0x919C), 34 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff917a

action_result                  equ     $00ffc3d0
action_state_c                 equ     $00ffc63a
lookup_record_action_table_value_com23_8d66_entry equ     $00ff8d66
existing_action_helper_8d7a    equ     $00ff8d7a
sum_record_action_table_entries_com_23_8d84_entry equ     $00ff8d84

calculate_action_result_from_tables_com23_917a:
        ; Calculate the action result from record action tables.
        clr.w     d2
        bsr.w     lookup_record_action_table_value_com23_8d66_entry
        add.w     d1,d2
        bsr.w     existing_action_helper_8d7a
        add.w     d1,d2
        bsr.w     sum_record_action_table_entries_com_23_8d84_entry
        add.w     d1,d2
        add.w     action_state_c.l,d2
        move.w    d2,action_result.l
        rts

calculate_action_result_from_tables_com23_917a_end:
        ifne    calculate_action_result_from_tables_com23_917a_end-$00ff919c
        fail    "calculate_action_result_from_tables_com23_917a size changed"
        endif
