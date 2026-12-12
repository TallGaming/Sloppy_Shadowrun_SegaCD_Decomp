; Clear the selector 5 actor state before advancing its local frame sequence.
; COM_11.P +$A608

        org     $00ffa608

advance_sequence        equ     $00ff3e98

com_11_tick_sequence_actor_a608:
        clr.b   $7c(a0)
        bra.w   advance_sequence
