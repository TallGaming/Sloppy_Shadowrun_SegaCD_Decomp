; Shadowrun Sega CD -- COM_68.P draw a selected-record summary panel
;
; Canonical [0x6420,0x6476), 86 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5E46 enter this routine.
; The layout and game-record or grid data match the maintained draw_record_summary_panel path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff6420

display_pointer_table   equ     $00ffce86
selected_record_value   equ     $0021ac34
summary_counter          equ     $0021ac02

com_68_draw_record_summary_panel_6420:
        move.w  #$0098,d0
        move.w  #3,d5
        bsr.w   com_68_draw_record_summary_panel_6420+$56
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
        bsr.w   com_68_draw_record_summary_panel_6420-$3238
        movem.l (a7)+,d5
        move.w  summary_counter.l,d1
        bra.w   com_68_draw_record_summary_panel_6420+$cc

com_68_draw_record_summary_panel_6420_end:
        ifne    com_68_draw_record_summary_panel_6420_end-com_68_draw_record_summary_panel_6420-$56
        fail    "record summary panel size changed"
        endif
