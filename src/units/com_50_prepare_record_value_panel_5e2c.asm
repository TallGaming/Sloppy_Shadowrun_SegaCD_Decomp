; Shadowrun Sega CD -- COM_50.P prepare the selected-record value panel
;
; Canonical [0x5E2C,0x5E60), 52 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5D78, +0x5DB4 enter this routine.
; The layout and game-record or grid data match the maintained prepare_record_value_panel path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5e2c

display_pointer_table   equ     $00ffce86

com_50_prepare_record_value_panel_5e2c:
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
        bra.w   com_50_prepare_record_value_panel_5e2c-$2e98

com_50_prepare_record_value_panel_5e2c_end:
        ifne    com_50_prepare_record_value_panel_5e2c_end-com_50_prepare_record_value_panel_5e2c-$34
        fail    "record value panel size changed"
        endif
