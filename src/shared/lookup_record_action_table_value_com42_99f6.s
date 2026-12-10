; Shadowrun Sega CD -- lookup record action table value com42 99f6.
;
; Reference COM_42.P [0x99F6,0x9A0A), 20 bytes.
; All 3 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ff99f6

record_action_index           equ     $00ffc53e
record_action_table           equ     $00ff978e

lookup_record_action_table_value_com42_99f6:
        ; Return the byte selected by the record-action index in D1.
        move.w  record_action_index.l,d0
        lea.l   record_action_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        rts

lookup_record_action_table_value_com42_99f6_end:
        ifne    lookup_record_action_table_value_com42_99f6_end-$00ff9a0a
        fail    "lookup_record_action_table_value_com42_99f6 size changed"
        endif
