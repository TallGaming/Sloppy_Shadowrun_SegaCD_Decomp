 ; Publish the selected script-option marker.
 ; SRUN_X.P [0x2120,0x2134). The matched option task calls this
 ; helper after it selects or changes an option.

        org     $00ff2120

selected_option         equ $00ffced4
publish_option_mode     equ $00ff2a4e

srun_x_publish_selected_option_marker_2120:
        move.w  selected_option.l,d0
        lsl.w   #4,d0
        or.w    $8(a0),d0
        ori.w   #$9100,d0
        bra.w   publish_option_mode
