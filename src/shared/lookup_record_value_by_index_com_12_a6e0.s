; Shadowrun Sega CD -- lookup record value by index.
;
; Reference COM_12.P [0xA6E0,0xA6F4), 20 bytes in 2 game occurrence(s).
; Every occurrence has mapped direct callers and a matched record-value
; caller or mapped path from the matched record-value sequence.
; COM_12.P +0xA6E0: callers +0xA84C, +0xABEC; game path run_record_value_sequence.
; COM_13.P +0xA6E0: callers +0xA84C, +0xABEC; game path run_record_value_sequence.
; Helper effects and table bounds remain unproven.

        org     $00ffa6e0

record_value_index             equ     $0021ac1a
overlay_record_value_table     equ     $00ffa5e4

lookup_record_value_by_index_com_12_a6e0:
        ; Use the selected record-value index.
        move.w  record_value_index.l,d0
        lea.l   overlay_record_value_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        rts

lookup_record_value_by_index_com_12_a6e0_end:
        ifne    lookup_record_value_by_index_com_12_a6e0_end-$00ffa6f4
        fail    "lookup_record_value_by_index_com_12_a6e0 size changed"
        endif
