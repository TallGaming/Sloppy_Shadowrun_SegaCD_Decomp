; Shadowrun Sega CD -- lookup record value by state.
;
; Reference COM_21.P [0xA7A4,0xA7C6), 34 bytes in 1 game occurrence(s).
; Every occurrence has mapped direct callers and a matched record-value
; caller or mapped path from the matched record-value sequence.
; COM_21.P +0xA7A4: callers +0xA8F2, +0xAB1E, +0xAC90; game path run_record_value_sequence.
; Helper effects and table bounds remain unproven.

        org     $00ffa7a4

record_value_index             equ     $0021ac1c
overlay_record_value_table     equ     $00ffa7c6
query_record_value_state       equ     $00ffa730

com_21_lookup_record_value_by_state_a7a4:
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

com_21_lookup_record_value_by_state_a7a4_end:
        ifne    com_21_lookup_record_value_by_state_a7a4_end-$00ffa7c6
        fail    "com_21_lookup_record_value_by_state_a7a4 size changed"
        endif
