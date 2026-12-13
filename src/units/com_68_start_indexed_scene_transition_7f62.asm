; Assign the dialogue slot to a new transition and mark that scene command active.
; COM_68.P +$7F62

        org     $00ff7f62

transition_task            equ     $00ff7faa
allocate_task              equ     $00ff3e1c
dialogue_slot              equ     $00ffcf9a
scene_commands             equ     $00ffc8a0

com_68_start_indexed_scene_transition_7f62:
        lea.l     transition_task.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_task
        rts

initialize_task:
        move.w    #$200,$3a(a1)
        move.b    #$40,$38(a1)
        move.w    dialogue_slot.l,$2c(a1)
        move.w    #$8600,d0
        add.w     dialogue_slot.l,d0
        move.w    d0,$8(a1)
        move.w    dialogue_slot.l,d0
        lea.l     scene_commands.l,a2
        move.b    #$1,(a2,d0.w)
        move.w    $2a(a1),d0
        rts
