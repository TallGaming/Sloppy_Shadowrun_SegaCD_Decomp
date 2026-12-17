; Advance the actor sequence installed by the +$A558 scene task.
; The scene task at +$A558 stores the sequence at $34(A0).

        org     $00ffa588

advance_record_animation   equ     $00ff3e3c

step_local_actor_sequence:
        bsr.w    advance_record_animation
        rts
