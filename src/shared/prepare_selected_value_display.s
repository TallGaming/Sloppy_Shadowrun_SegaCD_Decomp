; Prepare the selected record's value display and queue its command.
; COM_10.P [0x6442,0x649A); 88 bytes in 30 overlays.
; Reads the selected record and display table. The called helpers and the
; bounds of both records remain outside this source.

        org     $00ff6442

selected_record        equ     $0021abde
display_pointer_table  equ     $00ffce86
display_variant        equ     $0021ac17

prepare_selected_value_display:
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
        bsr.w   prepare_selected_value_display-$2cc
        move.w  d5,$08(a3)
        addi.w  #$ff02,d5
        move.w  d5,$10(a3)
.queue_command:
        move.w  #6,d0
        bsr.w   prepare_selected_value_display-$34ae
        ; Combine the two record bytes in the command's low byte.
        move.w  #$9600,d0
        move.b  $78(a1),d1
        move.b  $79(a1),d0
        lsl.b   #4,d1
        or.b    d1,d0
        bra.w   prepare_selected_value_display-$34ae

prepare_selected_value_display_end:
        ifne    prepare_selected_value_display_end-prepare_selected_value_display-$58
        fail    "prepare_selected_value_display size changed"
        endif
