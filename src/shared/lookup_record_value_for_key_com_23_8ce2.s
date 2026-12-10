; Shadowrun Sega CD -- look up a value in a game record.
;
; Reference COM_23.P [0x8CE2,0x8D12), 48 bytes; 2 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing lookup_record_value_for_key path.
; Relative helper targets are verified at each mapped occurrence.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff8ce2

record_value_table             equ     $00ffc6cc

lookup_record_value_for_key_com_23_8ce2:
        ; Search the record keys for the input byte.
        move.w    #$3,d3
        move.w    #$54,d2
lookup_record_value_for_key_com_23_8ce2_next_record_key:
        cmp.b     (a1,d2.w),d1
        beq.b     lookup_record_value_for_key_com_23_8ce2_matched_key
        addq.w    #$1,d2
        dbra      d3,lookup_record_value_for_key_com_23_8ce2_next_record_key
        clr.w     d1
        rts
lookup_record_value_for_key_com_23_8ce2_matched_key:
        ; Return the indexed table byte for the matching key.
        clr.w     d3
        move.b    (a1,d2.w),d3
        movea.l   record_value_table.l,a2
        mulu.w    #$16,d3
        clr.w     d1
        move.b    $12(a2,d3.w),d1
        rts

lookup_record_value_for_key_com_23_8ce2_end:
        ifne    lookup_record_value_for_key_com_23_8ce2_end-lookup_record_value_for_key_com_23_8ce2-$30
        fail    "lookup_record_value_for_key_com_23_8ce2 size changed"
        endif
