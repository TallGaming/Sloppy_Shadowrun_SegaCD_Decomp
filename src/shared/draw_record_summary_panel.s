; Fill a selected-record summary panel and draw its counter.
; COM_10.P [0x6120,0x6176), 86 bytes in 30 COM overlays.
;
; Input values are at $21AC34 and $21AC02. The display pointer table
; at $FFCE86 supplies the record at byte offset $98. This routine fills
; record byte +$02 and words +$04, +$10 and +$1C. It passes the value
; from $21AC02 to the digit renderer, which writes $C00000 and sets the
; VDP address through $C00004. D0-D3, D5, A3 and condition codes change.
; D4, D6, D7, A0-A2 and A4-A6 are preserved; A7 is balanced. The digit
; renderer clears the interrupt mask. D5 is saved around the queue call.
; The queue at $FFC93A can be full. entry+$56 selects the panel base,
; entry-$318C queues the panel, and the tail branch to entry+$CC draws
; the digits. Panel lookup and digit input bounds are not proven.

        org     $00ff6120

display_pointer_table   equ     $00ffce86
selected_record_value   equ     $0021ac34
summary_counter          equ     $0021ac02

draw_record_summary_panel:
        move.w  #$0098,d0
        move.w  #3,d5
        bsr.w   draw_record_summary_panel+$56
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  selected_record_value.l,d1
        move.b  d1,$02(a3)
        move.w  d5,$04(a3)
        movem.l d5,-(a7)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$10(a3)
        movem.l (a7)+,d5
        addi.w  #$0100,d5
        movem.l d5,-(a7)
        addq.w  #4,d5
        move.w  d5,$1c(a3)
        lsr.w   #2,d0
        bsr.w   draw_record_summary_panel-$318c
        movem.l (a7)+,d5
        move.w  summary_counter.l,d1
        bra.w   draw_record_summary_panel+$cc

draw_record_summary_panel_end:
        ifne    draw_record_summary_panel_end-draw_record_summary_panel-$56
        fail    "record summary panel size changed"
        endif
