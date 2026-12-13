; Both action paths select display mode eight with the first selection word.
; COM_23.P +$698A, COM_24.P +$698A

        org     $00ff698a

prepare_display         equ     $00ff69a2

prepare_action_display_eight:
        move.w  #8,d0
        move.w  $00ffc3e2.l,d1
        bra.w   prepare_display
