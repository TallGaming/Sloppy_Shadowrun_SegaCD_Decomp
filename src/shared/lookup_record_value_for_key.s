; Look up a record value for one key.
; COM_42.P [0x9972,0x99A2); 48 bytes in 6 overlays.
; Scan four bytes at record A1+$54 for a match to D1.B. If found,
; multiply that byte by 22 and return table byte +$12 in D1; otherwise
; clear D1. The matched action-value calculation reaches this routine
; through its conditional adjustment helper. Record and table bounds
; remain unproven.

        org     $00ff9972

record_value_table             equ     $00ffc766

lookup_record_value_for_key:
        ; Search the record keys for the input byte.
        move.w    #$3,d3
        move.w    #$54,d2
lookup_record_value_for_key_next_record_key:
        cmp.b     (a1,d2.w),d1
        beq.b     lookup_record_value_for_key_matched_key
        addq.w    #$1,d2
        dbra      d3,lookup_record_value_for_key_next_record_key
        clr.w     d1
        rts
lookup_record_value_for_key_matched_key:
        ; Return the indexed table byte for the matching key.
        clr.w     d3
        move.b    (a1,d2.w),d3
        movea.l   record_value_table.l,a2
        mulu.w    #$16,d3
        clr.w     d1
        move.b    $12(a2,d3.w),d1
        rts

lookup_record_value_for_key_end:
        ifne    lookup_record_value_for_key_end-lookup_record_value_for_key-$30
        fail    "lookup_record_value_for_key size changed"
        endif
