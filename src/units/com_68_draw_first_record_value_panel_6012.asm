; Shadowrun Sega CD -- COM_68.P draw a selected-record value panel
;
; Canonical [0x6012,0x604E), 60 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4CE4, +0x5B96 enter this routine.
; The layout and game-record or grid data match the maintained draw_second_record_value_panel path.
; This variant displays the first selected-record value.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff6012

first_record_value            equ     $0021ac34
record_counter          equ     $0021abf0
display_pointer_table   equ     $00ffce86

com_68_draw_first_record_value_panel_6012:
        move.w  #$0074,d0
        move.w  first_record_value.l,d1
        move.w  #0,d5
        bsr.w   com_68_draw_first_record_value_panel_6012+$464
        movem.l d5,-(a7)
        bsr.w   com_68_draw_first_record_value_panel_6012+$ca
        move.w  record_counter.l,d1
        bsr.w   com_68_draw_first_record_value_panel_6012+$4da
        movem.l (a7)+,d5
        move.w  #$00a4,d0
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  d5,$04(a3)
        rts

com_68_draw_first_record_value_panel_6012_end:
        ifne    com_68_draw_first_record_value_panel_6012_end-com_68_draw_first_record_value_panel_6012-$3c
        fail    "second record value panel size changed"
        endif
