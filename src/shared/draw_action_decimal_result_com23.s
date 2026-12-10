; Draw a decimal action result for COM_23.
; COM_23.P [0x6B4E,0x6B90); 66 bytes in 2 game images.
; Split the input value into display positions and call the existing
; digit and preserved frame helpers. Matched action-result displays
; call this routine. Input and helper bounds remain unproven.

        org     $00ff6b4e

display_state                  equ     $00ffc442
prepare_action_display_value   equ     $00ff6ba2
locate_action_value_frame      equ     $00ff6b90
preserved_frame_transfer       equ     $00ff344c

draw_action_decimal_result_com23:
        ; Prepare the action display values.
        movem.l   a1,-(a7)
        clr.l     d2
        move.w    d0,d2
        bsr.w     prepare_action_display_value
        move.w    #$40,d1
        divu.w    #$a,d2
        move.l    d2,d3
        swap      d3
        tst.w     d2
        bne.b     draw_action_decimal_result_com23_draw_first_digit
        move.w    #$a,d2
draw_action_decimal_result_com23_draw_first_digit:
        ; Draw the display positions.
        bsr.w     locate_action_value_frame
        bsr.w     preserved_frame_transfer
        addi.w    #$80,d0
        move.w    d3,d2
        bsr.w     locate_action_value_frame
        bsr.w     preserved_frame_transfer
        addq.w    #$4,display_state.l
        movem.l   (a7)+,a1
        rts

draw_action_decimal_result_com23_end:
        ifne    draw_action_decimal_result_com23_end-draw_action_decimal_result_com23-$42
        fail    "draw_action_decimal_result_com23 size changed"
        endif
