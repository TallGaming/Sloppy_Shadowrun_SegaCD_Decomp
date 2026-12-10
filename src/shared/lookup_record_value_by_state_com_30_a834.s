; Shadowrun Sega CD -- lookup record value by state.
;
; Reference COM_30.P [0xA834,0xA856), 34 bytes in 2 game occurrence(s).
; Every occurrence has mapped direct callers and a matched record-value
; caller or mapped path from the matched record-value sequence.
; COM_30.P +0xA834: callers +0xA982, +0xABAE, +0xAD20; game path run_record_value_sequence.
; COM_72.P +0xA834: callers +0xA982, +0xABAE, +0xAD20; game path run_record_value_sequence.
; Helper effects and table bounds remain unproven.

        org     $00ffa834

record_value_index             equ     $0021ac1c
overlay_record_value_table     equ     $00ffa856
query_record_value_state       equ     $00ffa7c0

lookup_record_value_by_state_com_30_a834:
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

lookup_record_value_by_state_com_30_a834_end:
        ifne    lookup_record_value_by_state_com_30_a834_end-$00ffa856
        fail    "lookup_record_value_by_state_com_30_a834 size changed"
        endif
