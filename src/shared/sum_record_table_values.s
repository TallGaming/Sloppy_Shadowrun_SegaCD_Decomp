; Sum two record table values.
; COM_42.P [0x9902,0x9936); 52 bytes in 6 overlays.
; Use two record bytes at A1+$5C/+$5D as indices into 22-byte table
; entries at $FFC762. Add entry bytes +$12 into D1.B and +$13 into
; D2.B, with byte arithmetic. The action-record path calls this helper.
; Record and table bounds remain unproven.

        org     $00ff9902

record_value_table             equ     $00ffc762

sum_record_table_values:
        ; Initialize two sums and select the record value table.
        movem.l   d3-d5/a2,-(a7)
        movea.l   record_value_table.l,a2
        move.w    #$1,d4
        move.w    #$5c,d3
        clr.w     d1
        clr.w     d2
sum_record_table_values_next_record_entry:
        ; Add the two table bytes for each record index.
        clr.w     d5
        move.b    (a1,d3.w),d5
        mulu.w    #$16,d5
        add.b     $12(a2,d5.w),d1
        add.b     $13(a2,d5.w),d2
        addq.w    #$1,d3
        dbra      d4,sum_record_table_values_next_record_entry
        movem.l   (a7)+,d3-d5/a2
        rts

sum_record_table_values_end:
        ifne    sum_record_table_values_end-sum_record_table_values-$34
        fail    "sum_record_table_values size changed"
        endif
