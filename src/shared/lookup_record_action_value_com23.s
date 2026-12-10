; Look up a record action value for COM_23.
; COM_23.P [0x8D12,0x8D4E); 60 bytes in 2 game images.
; Use the input value and record bytes to select a byte from the
; existing resource table. Matched record-action calculations call
; this helper. Record and table bounds remain unproven.

        org     $00ff8d12

record_resource_table          equ     $00ffc6d0

lookup_record_action_value_com23:
        ; Find the matching record field.
        movem.l   d2-d3/a2,-(a7)
        move.w    #$3,d3
        move.w    #$58,d2
lookup_record_action_value_com23_next_record_field:
        cmp.b     (a1,d2.w),d1
        beq.b     lookup_record_action_value_com23_lookup_value
        addq.w    #$1,d2
        dbra      d3,lookup_record_action_value_com23_next_record_field
        clr.w     d1
        movem.l   (a7)+,d2-d3/a2
        rts
lookup_record_action_value_com23_lookup_value:
        ; Read the corresponding resource-table value.
        clr.w     d3
        move.b    (a1,d2.w),d3
        movea.l   record_resource_table.l,a2
        mulu.w    #$16,d3
        clr.w     d1
        move.b    $12(a2,d3.w),d1
        movem.l   (a7)+,d2-d3/a2
        rts

lookup_record_action_value_com23_end:
        ifne    lookup_record_action_value_com23_end-lookup_record_action_value_com23-$3c
        fail    "lookup_record_action_value_com23 size changed"
        endif
