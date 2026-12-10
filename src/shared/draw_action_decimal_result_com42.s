; Draw a decimal action result for the COM_42 family.
; COM_42.P [0x6FAC,0x6FEE); 66 bytes in 6 game images.
; Split the input value into decimal digits and call the existing
; digit and frame helpers. Matched action-result displays call this
; routine. Display and helper bounds remain unproven.

        org     $00ff6fac

display_state                  equ     $00ffc542
prepare_action_display_value   equ     $00ff7000
prepare_action_digit           equ     $00ff6fee
preserved_frame_transfer       equ     $00ff39ee

draw_action_decimal_result_com42:
        ; Split the input into decimal display values.
        movem.l   a1,-(a7)
        clr.l     d2
        move.w    d0,d2
        bsr.w     prepare_action_display_value
        move.w    #$40,d1
        divu.w    #$a,d2
        move.l    d2,d3
        swap      d3
        tst.w     d2
        bne.b     draw_action_decimal_result_com42_draw_first_digit
        move.w    #$a,d2
draw_action_decimal_result_com42_draw_first_digit:
        ; Prepare and display the two digits.
        bsr.w     prepare_action_digit
        bsr.w     preserved_frame_transfer
        addi.w    #$80,d0
        move.w    d3,d2
        bsr.w     prepare_action_digit
        bsr.w     preserved_frame_transfer
        addq.w    #$4,display_state.l
        movem.l   (a7)+,a1
        rts

draw_action_decimal_result_com42_end:
        ifne    draw_action_decimal_result_com42_end-draw_action_decimal_result_com42-$42
        fail    "draw_action_decimal_result_com42 size changed"
        endif
