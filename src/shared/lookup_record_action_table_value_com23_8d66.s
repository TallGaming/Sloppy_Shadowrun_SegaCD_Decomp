; Shadowrun Sega CD -- lookup record action table value com23 8d66.
;
; Reference COM_23.P [0x8D66,0x8D7A), 20 bytes.
; All 2 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ff8d66

record_action_index           equ     $00ffc43e
record_action_table           equ     $00ff8afe

lookup_record_action_table_value_com23_8d66:
        ; Return the byte selected by the record-action index in D1.
        move.w  record_action_index.l,d0
        lea.l   record_action_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        rts

lookup_record_action_table_value_com23_8d66_end:
        ifne    lookup_record_action_table_value_com23_8d66_end-$00ff8d7a
        fail    "lookup_record_action_table_value_com23_8d66 size changed"
        endif
