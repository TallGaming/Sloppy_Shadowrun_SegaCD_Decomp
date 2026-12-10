; Shadowrun Sega CD -- lookup record value by index.
;
; Reference COM_30.P [0xA820,0xA834), 20 bytes in 2 game occurrence(s).
; Every occurrence has mapped direct callers and a matched record-value
; caller or mapped path from the matched record-value sequence.
; COM_30.P +0xA820: callers +0xA98C, +0xAD2C; game path run_record_value_sequence.
; COM_72.P +0xA820: callers +0xA98C, +0xAD2C; game path run_record_value_sequence.
; Helper effects and table bounds remain unproven.

        org     $00ffa820

record_value_index             equ     $0021ac1a
overlay_record_value_table     equ     $00ffa724

lookup_record_value_by_index_com_30_a820:
        ; Use the selected record-value index.
        move.w  record_value_index.l,d0
        lea.l   overlay_record_value_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        rts

lookup_record_value_by_index_com_30_a820_end:
        ifne    lookup_record_value_by_index_com_30_a820_end-$00ffa834
        fail    "lookup_record_value_by_index_com_30_a820 size changed"
        endif
