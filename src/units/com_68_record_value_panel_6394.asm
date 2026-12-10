; Shadowrun Sega CD -- COM_68.P record-value panel setup at +0x6394
;
; Canonical [0x6394,0x6420), 140 bytes; main-CPU base $FF0000.
; Mapped callers at +0x6374, +0x6386 enter this unit; at least one caller
; is in matched game code.
; Copy record values into the selected display records and call the
; existing panel helpers. The matched selected-value panel calls this
; routine. Record and panel bounds and runtime remain unproven.

        org     $00ff6394

first_record_value             equ     $0021ac34
second_record_value            equ     $0021ac36
display_pointer_table          equ     $00ffce86
select_display_panel           equ     $00ff6476
queue_panel_index              equ     $00ff31e8

com_68_record_value_panel_6394:
        ; Prepare the paired record-value panel.
        move.w    #$3,d5
        bsr.w     select_display_panel
        movea.l   display_pointer_table.l,a3
        movea.l   (a3,d0.w),a3
        move.w    first_record_value.l,d1
        move.b    d1,$2(a3)
        move.w    d5,$4(a3)
        movem.l   d5,-(a7)
        lsl.w     #$1,d1
        add.w     d1,d5
        move.w    d5,$10(a3)
        addq.w    #$4,d5
        move.w    second_record_value.l,d1
        move.b    d1,$16(a3)
        move.w    d5,$18(a3)
        lsl.w     #$1,d1
        add.w     d1,d5
        move.w    d5,$24(a3)
        movem.l   (a7)+,d5
        addi.w    #$100,d5
        movem.l   d5,-(a7)
        move.w    d5,$30(a3)
        addi.w    #$14,d5
        move.w    first_record_value.l,d1
        move.b    d1,$36(a3)
        move.w    d5,$38(a3)
        lsl.w     #$1,d1
        add.w     d1,d5
        move.w    d5,$44(a3)
        movem.l   (a7)+,d5
        addi.w    #$100,d5
        movem.l   d5,-(a7)
        addq.w    #$4,d5
        move.w    d5,$50(a3)
        lsr.w     #$2,d0
        bsr.w     queue_panel_index
        movem.l   (a7)+,d5
        rts

com_68_record_value_panel_6394_end:
        ifne    com_68_record_value_panel_6394_end-$00ff6420
        fail    "COM_68.P record-value panel setup size changed"
        endif
