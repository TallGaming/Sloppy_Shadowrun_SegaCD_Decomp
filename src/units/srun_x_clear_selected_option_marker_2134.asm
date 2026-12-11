 ; Publish the alternate script-option marker.
 ; SRUN_X.P [0x2134,0x2148). The matched option task calls this
 ; helper before it changes the selected option.

        org     $00ff2134

selected_option         equ $00ffced4
publish_option_mode     equ $00ff2a4e

srun_x_clear_selected_option_marker_2134:
        move.w  selected_option.l,d0
        lsl.w   #4,d0
        or.w    $8(a0),d0
        ori.w   #$9200,d0
        bra.w   publish_option_mode
