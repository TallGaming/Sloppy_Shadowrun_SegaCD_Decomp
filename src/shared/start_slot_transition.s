; Start the slot transition at +$7DB0. Its callback consumes marks two
; through five. Write mark one only after a record has been allocated.

        org     $00ff7d68

transition_task     equ $00ff7db0
allocate_task       equ $00ff3be8
dialogue_slot       equ $00ffcf98
slot_marks          equ $00ffc8a0

start_slot_transition:
        lea     transition_task.l,a1
        bsr.w   allocate_task
        bcc.b   .initialize
        rts

.initialize:
        move.w  #$200,$3a(a1)
        move.b  #$40,$38(a1)
        move.w  dialogue_slot.l,$2c(a1)
        move.w  #$8600,d0
        add.w   dialogue_slot.l,d0
        move.w  d0,8(a1)
        move.w  dialogue_slot.l,d0
        lea     slot_marks.l,a2
        move.b  #1,(a2,d0.w)
        move.w  $2a(a1),d0
        rts
