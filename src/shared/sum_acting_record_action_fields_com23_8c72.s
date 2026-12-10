; Shadowrun Sega CD -- sum two selected action-record table fields.
;
; COM_23.P [0x8C72,0x8CA6), 52 bytes in two game images. Each copy has
; a mapped direct caller in the matched acting-record action-result path.
; The table and record bounds remain unproven.

        org     $00ff8c72

action_record_table_pointer    equ     $00ffc6c8

sum_acting_record_action_fields_com23_8c72:
        ; Accumulate two table bytes for record fields +$5C and +$5D.
        movem.l d3-d5/a2,-(a7)
        movea.l action_record_table_pointer.l,a2
        move.w  #1,d4
        move.w  #$5c,d3
        clr.w   d1
        clr.w   d2
.next_field:
        clr.w   d5
        move.b  (a1,d3.w),d5
        mulu.w  #$16,d5
        add.b   $12(a2,d5.w),d1
        add.b   $13(a2,d5.w),d2
        addq.w  #1,d3
        dbra    d4,.next_field
        movem.l (a7)+,d3-d5/a2
        rts

sum_acting_record_action_fields_com23_8c72_end:
        ifne    sum_acting_record_action_fields_com23_8c72_end-$00ff8ca6
        fail    "sum_acting_record_action_fields_com23_8c72 size changed"
        endif
