; Prepare a selected-record value panel and queue its display record.
; COM_10.P [0x5DDC,0x5E10); 52 bytes in 30 overlays.
; D0.W selects a pointer in $FFCE86, D1.B is the value, and D5.W is
; the panel base. The caller selects the base before this routine. Store
; the value and panel positions in the selected record, then tail-call the
; display queue helper at entry-$2E48. The helper can change registers and
; the queue can be full. Pointer and value bounds are not established.

        org     $00ff5ddc

display_pointer_table   equ     $00ffce86

prepare_record_value_panel:
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.b  d1,$02(a3)
        move.w  d5,$04(a3)
        movem.l d5,-(a7)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$10(a3)
        movem.l (a7)+,d5
        addi.w  #$0100,d5
        move.w  d5,$1c(a3)
        addi.w  #$0014,d5
        lsr.w   #2,d0
        bra.w   prepare_record_value_panel-$2e48

prepare_record_value_panel_end:
        ifne    prepare_record_value_panel_end-prepare_record_value_panel-$34
        fail    "record value panel size changed"
        endif
