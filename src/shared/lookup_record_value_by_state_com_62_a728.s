; Shadowrun Sega CD -- lookup record value by state.
;
; Reference COM_62.P [0xA728,0xA74A), 34 bytes in 2 game occurrence(s).
; Every occurrence has mapped direct callers and a matched record-value
; caller or mapped path from the matched record-value sequence.
; COM_62.P +0xA728: callers +0xA876, +0xAAA2, +0xAC14; game path run_record_value_sequence.
; COM_63.P +0xA728: callers +0xA876, +0xAAA2, +0xAC14; game path run_record_value_sequence.
; Helper effects and table bounds remain unproven.

        org     $00ffa728

record_value_index             equ     $0021ac1c
overlay_record_value_table     equ     $00ffa74a
query_record_value_state       equ     $00ffa6b4

lookup_record_value_by_state_com_62_a728:
        ; Select one of two table entries from the current value state.
        bsr.b   query_record_value_state
        tst.w   d1
        beq.b   .lookup_value
        move.w  #1,d1
.lookup_value:
        move.w  record_value_index.l,d0
        lsl.w   #1,d0
        add.w   d1,d0
        lea.l   overlay_record_value_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        rts

lookup_record_value_by_state_com_62_a728_end:
        ifne    lookup_record_value_by_state_com_62_a728_end-$00ffa74a
        fail    "lookup_record_value_by_state_com_62_a728 size changed"
        endif
