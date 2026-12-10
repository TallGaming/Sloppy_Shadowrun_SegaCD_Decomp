; Shadowrun Sega CD -- lookup record value by state.
;
; Reference COM_61.P [0xA84E,0xA870), 34 bytes in 1 game occurrence(s).
; Every occurrence has mapped direct callers and a matched record-value
; caller or mapped path from the matched record-value sequence.
; COM_61.P +0xA84E: callers +0xA99C, +0xABC8, +0xAD3A; game path run_record_value_sequence.
; Helper effects and table bounds remain unproven.

        org     $00ffa84e

record_value_index             equ     $0021ac1c
overlay_record_value_table     equ     $00ffa870
query_record_value_state       equ     $00ffa7da

com_61_lookup_record_value_by_state_a84e:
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

com_61_lookup_record_value_by_state_a84e_end:
        ifne    com_61_lookup_record_value_by_state_a84e_end-$00ffa870
        fail    "com_61_lookup_record_value_by_state_a84e size changed"
        endif
