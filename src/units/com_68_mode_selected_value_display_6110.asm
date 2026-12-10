; Shadowrun Sega CD -- COM_68.P mode-selected value display at +0x6110
;
; Canonical [0x6110,0x619A), 138 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5C74 enter this routine. Its layout
; and game-record state match the maintained source in the related overlay.
; Referenced helper and table bodies remain outside this unit. Record,
; list and display bounds and runtime remain unproven.

        org     $00ff6110

rendered_value                 equ     $0021abf0
selected_record_mode           equ     $0021ac17
first_record_value             equ     $0021ac34
second_record_value            equ     $0021ac36
display_pointer_table          equ     $00ffce86
select_display_base            equ     $00ff6476
queue_panel_index              equ     $00ff31e8
render_record_value            equ     $00ff64ec

com_68_mode_selected_value_display_6110:
        ; Select the record value for display.
        move.w    #$84,d0
        move.w    second_record_value.l,d1
        move.w    #$c294,d4
        move.w    #$1,d5
        tst.b     selected_record_mode.l
        beq.b     com_68_mode_selected_value_display_6110_selected_value_ready
        move.w    first_record_value.l,d1
        move.w    #$c280,d4
        move.w    #$0,d5
com_68_mode_selected_value_display_6110_selected_value_ready:
        ; Prepare the selected display records.
        bsr.w     select_display_base
        movem.l   d5,-(a7)
        movea.l   display_pointer_table.l,a3
        movea.l   (a3,d0.w),a3
        move.b    d1,$2(a3)
        move.w    d5,$4(a3)
        move.w    d4,$6(a3)
        movem.l   d5,-(a7)
        lsl.w     #$1,d1
        add.w     d1,d5
        move.w    d5,$10(a3)
        movem.l   (a7)+,d5
        addi.w    #$100,d5
        move.w    d5,$1c(a3)
        addi.w    #$14,d5
        lsr.w     #$2,d0
        bsr.w     queue_panel_index
        move.w    rendered_value.l,d1
        bsr.w     render_record_value
        movem.l   (a7)+,d5
        move.w    #$a8,d0
        movea.l   display_pointer_table.l,a3
        movea.l   (a3,d0.w),a3
        move.w    d5,$4(a3)
        rts

com_68_mode_selected_value_display_6110_end:
        ifne    com_68_mode_selected_value_display_6110_end-$00ff619a
        fail    "COM_50.P mode-selected record-value display size changed"
        endif
