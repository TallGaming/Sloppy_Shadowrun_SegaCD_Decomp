; Build a panel with fields for two selected-record values.
; COM_10.P [0x6094,0x6120); 30 identical overlay copies.
;
; D0.W is a byte offset into the display pointer table at $FFCE86.
; The selected panel receives value bytes at +$02/+$16/+$36 and display
; words at +$04/+$10/+$18/+$24/+$30/+$38/+$44/+$50. Values at $21AC34
; and $21AC36 derive from selected-record byte +$44. D0, D1, D5, A3 and
; condition codes can change; other helper effects are not established.
; External calls relative to entry: +$E2 selects a display base and
; -$3100 queues the selected panel index.

        org     $00ff6094

display_pointer_table   equ     $00ffce86
first_record_value      equ     $0021ac34
second_record_value     equ     $0021ac36

build_paired_value_display:
        move.w  #3,d5
        bsr.w   build_paired_value_display+$e2
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  first_record_value.l,d1
        move.b  d1,$02(a3)
        move.w  d5,$04(a3)
        movem.l d5,-(a7)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$10(a3)
        addq.w  #4,d5
        move.w  second_record_value.l,d1
        move.b  d1,$16(a3)
        move.w  d5,$18(a3)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$24(a3)
        movem.l (a7)+,d5

        ; Add the lower row and repeat the first selected value.
        addi.w  #$0100,d5
        movem.l d5,-(a7)
        move.w  d5,$30(a3)
        addi.w  #$0014,d5
        move.w  first_record_value.l,d1
        move.b  d1,$36(a3)
        move.w  d5,$38(a3)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$44(a3)
        movem.l (a7)+,d5
        addi.w  #$0100,d5
        movem.l d5,-(a7)
        addq.w  #4,d5
        move.w  d5,$50(a3)
        lsr.w   #2,d0
        bsr.w   build_paired_value_display-$3100
        movem.l (a7)+,d5
        rts

build_paired_value_display_end:
        ifne    build_paired_value_display_end-build_paired_value_display-$8c
        fail    "paired value display size changed"
        endif
