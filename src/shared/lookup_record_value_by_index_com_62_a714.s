; Shadowrun Sega CD -- lookup record value by index.
;
; Reference COM_62.P [0xA714,0xA728), 20 bytes in 2 game occurrence(s).
; Every occurrence has mapped direct callers and a matched record-value
; caller or mapped path from the matched record-value sequence.
; COM_62.P +0xA714: callers +0xA880, +0xAC20; game path run_record_value_sequence.
; COM_63.P +0xA714: callers +0xA880, +0xAC20; game path run_record_value_sequence.
; Helper effects and table bounds remain unproven.

        org     $00ffa714

record_value_index             equ     $0021ac1a
overlay_record_value_table     equ     $00ffa618

lookup_record_value_by_index_com_62_a714:
        ; Use the selected record-value index.
        move.w  record_value_index.l,d0
        lea.l   overlay_record_value_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        rts

lookup_record_value_by_index_com_62_a714_end:
        ifne    lookup_record_value_by_index_com_62_a714_end-$00ffa728
        fail    "lookup_record_value_by_index_com_62_a714 size changed"
        endif
