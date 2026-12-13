; Publish the action seven record byte as a zero-extended word.
; COM_23.P +$A0A2

        org     $00ffa0a2

action_value               equ     $00ffb8a0
action_flags               equ     $00ffb853

publish_action_seven_value_com23:
        clr.w     d0
        move.b    $7e(a0),d0
        move.w    d0,action_value.l
        ; Signal the request after writing its parameters.
        bset.b    #$4,action_flags.l
        rts
