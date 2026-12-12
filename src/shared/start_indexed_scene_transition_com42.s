; COM_42.P +$14E0 | 6 mapped copies.
; Register the scene callback and seed the phase with $200.
; Publish command 1 for the dialogue slot and return the task identifier.

        org     $00ff14e0

step_transition          equ     $00ff1528
create_task              equ     $00ff3608
scene_commands           equ     $00ffbea0
dialogue_slot            equ     $00ffc7a8

start_indexed_scene_transition:
        lea.l   step_transition.l,a1
        bsr.w   create_task
        bcc.b   initialize_slot
        rts

initialize_slot:
        move.w  #$200,$3a(a1)
        move.b  #$40,$38(a1)
        move.w  dialogue_slot.l,$2c(a1)
        move.w  #$8600,d0
        add.w   dialogue_slot.l,d0
        move.w  d0,$8(a1)
        move.w  dialogue_slot.l,d0
        lea.l   scene_commands.l,a2
        move.b  #$1,0(a2,d0.w)
        move.w  $2a(a1),d0
        rts
