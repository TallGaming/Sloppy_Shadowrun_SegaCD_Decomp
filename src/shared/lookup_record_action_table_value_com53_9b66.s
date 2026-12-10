; Shadowrun Sega CD -- lookup record action table value com53 9b66.
;
; Reference COM_53.P [0x9B66,0x9B7A), 20 bytes.
; All 3 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ff9b66

record_action_index           equ     $00ffc53e
record_action_table           equ     $00ff98fe

lookup_record_action_table_value_com53_9b66:
        ; Return the byte selected by the record-action index in D1.
        move.w  record_action_index.l,d0
        lea.l   record_action_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        rts

lookup_record_action_table_value_com53_9b66_end:
        ifne    lookup_record_action_table_value_com53_9b66_end-$00ff9b7a
        fail    "lookup_record_action_table_value_com53_9b66 size changed"
        endif
