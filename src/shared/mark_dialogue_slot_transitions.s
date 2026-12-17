; Mark each active dialogue slot for the second transition phase.
; The two slots are independent. Leave inactive marks unchanged.

        org     $00ff7f5e

active_slots        equ $00ffc89e
first_mark          equ $00ffc8a0
second_mark         equ $00ffc8a1

mark_dialogue_slot_transitions:
        btst    #0,active_slots.l
        beq.b   .second
        move.b  #2,first_mark.l
.second:
        btst    #1,active_slots.l
        beq.b   .done
        move.b  #2,second_mark.l
.done:
        rts
