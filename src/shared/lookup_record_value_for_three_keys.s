; Look up a record value for any of three keys.
; COM_42.P [0x9936,0x9972); 60 bytes in 6 overlays.
; Scan four bytes at record A1+$54 for a match to D1, D2 or D3.
; If found, multiply that byte by 22 and return table byte +$12 in D1;
; otherwise clear D1. The selected-record details path reaches this
; routine through its value helper. Record and table bounds are unproven.

        org     $00ff9936

record_value_table             equ     $00ffc766

lookup_record_value_for_three_keys:
        ; Search four record keys for any of the three inputs.
        move.w    #$3,d5
        move.w    #$54,d4
lookup_record_value_for_three_keys_next_record_key:
        cmp.b     (a1,d4.w),d1
        beq.b     lookup_record_value_for_three_keys_matched_key
        cmp.b     (a1,d4.w),d2
        beq.b     lookup_record_value_for_three_keys_matched_key
        cmp.b     (a1,d4.w),d3
        beq.b     lookup_record_value_for_three_keys_matched_key
        addq.w    #$1,d4
        dbra      d5,lookup_record_value_for_three_keys_next_record_key
        clr.w     d1
        rts
lookup_record_value_for_three_keys_matched_key:
        ; Return the indexed table byte for the matching key.
        clr.w     d5
        move.b    (a1,d4.w),d5
        movea.l   record_value_table.l,a2
        mulu.w    #$16,d5
        clr.w     d1
        move.b    $12(a2,d5.w),d1
        rts

lookup_record_value_for_three_keys_end:
        ifne    lookup_record_value_for_three_keys_end-lookup_record_value_for_three_keys-$3c
        fail    "lookup_record_value_for_three_keys size changed"
        endif
