; Pass the zero-extended actor state byte to the common state handler.
; COM_11.P [$a45c,$a466)  |  10 bytes  |  entry evidence +$92c4
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ffa45c

handle_actor_state             equ     $00ff64be

dispatch_actor_state_value_com11:
        ; State twelve reaches this tail with A0 still pointing to the actor.
        clr.w    d0
        move.b   $40(a0),d0
        bra.w    handle_actor_state
