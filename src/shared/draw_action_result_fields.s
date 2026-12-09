; Draw action result fields.
; COM_42.P [0x6D3C,0x6D74); 56 bytes in 6 overlays.
; Clear the display offsets, pass selectors $0E, $0F and $04 to the
; existing field helper, then display the action result at $FFC4D0.
; The matched target-action display uses the same helpers and offsets.
; Helper effects remain unproven.

        org     $00ff6d3c

action_result                  equ     $00ffc4d0
display_group_offset           equ     $00ffc542
display_group_index            equ     $00ffc544
display_selected_field         equ     $00ff6f28
display_action_value           equ     $00ff6fac

draw_action_result_fields:
        ; Initialize the display group and draw the first two fields.
        clr.w     display_group_offset.l
        clr.w     display_group_index.l
        move.w    #$e,d0
        bsr.w     display_selected_field
        move.w    #$f,d0
        bsr.w     display_selected_field
        ; Draw the next group and the action result.
        move.w    #$14,display_group_offset.l
        move.w    #$4,d0
        bsr.w     display_selected_field
        move.w    action_result.l,d0
        bsr.w     display_action_value
        rts

draw_action_result_fields_end:
        ifne    draw_action_result_fields_end-draw_action_result_fields-$38
        fail    "draw_action_result_fields size changed"
        endif
