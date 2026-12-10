; Update the action-animation value state.
; COM_42.P [0x3F22,0x3F5C); 58 bytes in 6 game images.
; If the shared state is zero, initialize its original seed. Update the
; state with the original shifts and additions, including the timing
; word, and return the computed value in D0. A matched action-animation
; task uses the result. D1 is restored.

        org     $00ff3f22

animation_value_state          equ     $00ffba18
timing_word                    equ     $00ffb9f4

next_action_animation_value_com42:
        ; Load or initialize the animation value state.
        movem.l   d1,-(a7)
        move.l    animation_value_state.l,d1
        bne.w     next_action_animation_value_com42_update_value
        move.l    #$2a6d365a,d1
next_action_animation_value_com42_update_value:
        ; Calculate the next state and output value.
        move.l    d1,d0
        asl.l     #$2,d1
        add.l     d0,d1
        asl.l     #$3,d1
        add.l     d0,d1
        move.w    d1,d0
        swap      d1
        add.w     d1,d0
        move.w    d0,d1
        swap      d1
        add.w     timing_word.l,d1
        move.l    d1,animation_value_state.l
        movem.l   (a7)+,d1
        rts

next_action_animation_value_com42_end:
        ifne    next_action_animation_value_com42_end-next_action_animation_value_com42-$3a
        fail    "next_action_animation_value_com42 size changed"
        endif
