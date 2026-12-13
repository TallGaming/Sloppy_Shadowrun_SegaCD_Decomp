; Save the new scene ID and positions before taking the record snapshot.
; SRUN_A.P +$2EB8

        org     $00ff2eb8

script_cursor              equ     $00ffc40c
scene_id                   equ     $00ffbd08
scene_x                    equ     $0021ab9f
saved_x                    equ     $00ffc014
scene_y                    equ     $0021aba1
saved_y                    equ     $00ffc015
reset_scene_command        equ     $00ff4d90
wait_tick                  equ     $00ff053a
scene_phase                equ     $00ffc44a
display_flags              equ     $00ffc3e0
snapshot_record_slots      equ     $00ff2754
reset_tasks                equ     $00ff30a6
scene_selector             equ     $00ffc3d6
continue_transition        equ     $00ff4062

srun_a_snapshot_scene_transition_2eb8:
        movea.l   script_cursor.l,a0
        move.w    (a0)+,d1
        move.l    a0,script_cursor.l
        move.w    d1,scene_id.l
        move.b    scene_x.l,saved_x.l
        move.b    scene_y.l,saved_y.l
        movem.l   d0,-(a7)
        bsr.w     reset_scene_command
        bsr.w     wait_tick
        bsr.w     wait_tick
        clr.w     scene_phase.l
        andi.b    #$ef,display_flags.l
        ; Save the record fields before clearing the old tasks.
        bsr.w     snapshot_record_slots
        bsr.w     reset_tasks
        movem.l   (a7)+,d0
        move.w    #$ff,scene_selector.l
        move.w    #$8,d1
        bra.w     continue_transition
