; Draw the COM_23 action-result fields.
; COM_23.P [0x68DE,0x6916); 56 bytes in 2 game images.
; Prepare the display state and pass the action result and field
; selectors to matched action display helpers. Action and display bounds
; remain unproven.

        org     $00ff68de

action_result                  equ     $00ffc3d0
display_state_a                equ     $00ffc442
display_state_b                equ     $00ffc444
draw_action_result_from_table  equ     $00ff6aca
draw_action_decimal_result     equ     $00ff6b4e

draw_action_result_fields_com23:
        ; Prepare and draw the action-result fields.
        clr.w     display_state_a.l
        clr.w     display_state_b.l
        move.w    #$e,d0
        bsr.w     draw_action_result_from_table
        move.w    #$f,d0
        bsr.w     draw_action_result_from_table
        move.w    #$14,display_state_a.l
        move.w    #$4,d0
        bsr.w     draw_action_result_from_table
        move.w    action_result.l,d0
        bsr.w     draw_action_decimal_result
        rts

draw_action_result_fields_com23_end:
        ifne    draw_action_result_fields_com23_end-draw_action_result_fields_com23-$38
        fail    "draw_action_result_fields_com23 size changed"
        endif
