; Shadowrun Sega CD -- COM_50.P prepare a selected-record value display
;
; Canonical [0x6492,0x64EA), 88 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x62E8 enter this routine.
; The layout and game-record or grid data match the maintained prepare_selected_value_display path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff6492

selected_record        equ     $0021abde
display_pointer_table  equ     $00ffce86
display_variant        equ     $0021ac17

com_50_prepare_selected_value_display_6492:
        movea.l selected_record.l,a1
        movea.l display_pointer_table.l,a3
        move.w  #$18,d0
        movea.l 0(a3,d0.w),a3
        move.w  #$c294,$12(a3)
        ; Select the alternate display style when the variant is set.
        tst.b   display_variant.l
        beq.b   .prepare_style
        move.w  #$c280,$12(a3)
.prepare_style:
        move.w  #4,d5
        bsr.w   com_50_prepare_selected_value_display_6492-$2cc
        move.w  d5,$08(a3)
        addi.w  #$ff02,d5
        move.w  d5,$10(a3)
.queue_command:
        move.w  #6,d0
        bsr.w   com_50_prepare_selected_value_display_6492-$34fe
        ; Combine the two record bytes in the command's low byte.
        move.w  #$9600,d0
        move.b  $78(a1),d1
        move.b  $79(a1),d0
        lsl.b   #4,d1
        or.b    d1,d0
        bra.w   com_50_prepare_selected_value_display_6492-$34fe

com_50_prepare_selected_value_display_6492_end:
        ifne    com_50_prepare_selected_value_display_6492_end-com_50_prepare_selected_value_display_6492-$58
        fail    "com_50_prepare_selected_value_display_6492 size changed"
        endif
