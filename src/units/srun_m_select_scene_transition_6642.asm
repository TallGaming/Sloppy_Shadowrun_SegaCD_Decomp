; Script slot $0A chooses a scene callback and controls row rotation.
; SRUN_M.PRG +$6642

        org     $00ff6642

first                   equ     $ffcf50
second                  equ     $ffcf52
phase                   equ     $ffcf54
stop_script             equ     $ffc415
wait_task               equ     $ffc414
start_task              equ     $ff5232
release_record          equ     $ff52f2
start_row_rotation      equ     $ff8066
negative_one            equ     $ff679e
negative_other          equ     $ff67da
one_to_two              equ     $ff67bc
two_to_two              equ     $ff67fa
two_to_one              equ     $ff681a
default_task            equ     $ff684a
fallback_task           equ     $ff6a94
task_three              equ     $ff6ad4
task_four               equ     $ff6ba6
task_two                equ     $ff6c40

srun_m_select_scene_transition_6642:
        lea     default_task.l,a1
        bsr.w   start_task
        bcc.b   .choose
        rts
.choose:
        tst.w   d0
        beq.b   .by_scene
        cmpi.w  #2,d0
        beq.w   .mode_two
        cmpi.w  #3,d0
        beq.w   .mode_three
        cmpi.w  #4,d0
        beq.w   .mode_four
        move.l  #fallback_task,2(a1)
        move.b  #$ff,stop_script.l
        move.b  #$ff,wait_task.l
        rts

; A negative second selector permits only the two alternate paths.
.by_scene:
        tst.w   second.l
        bpl.b   .nonnegative
        clr.w   phase.l
        cmpi.w  #0,first.l
        beq.b   .release
        cmpi.w  #3,first.l
        beq.b   .release
        move.l  #negative_one,2(a1)
        cmpi.w  #1,first.l
        beq.b   .rotate
        move.l  #negative_other,2(a1)
.rotate:
        bsr.w   start_row_rotation
        move.b  #$ff,stop_script.l
        move.b  #$ff,wait_task.l
        rts
.release:
        movea.l a1,a0
        bra.w   release_record

; Select a callback for the pair. Release the record for invalid pairs.
.nonnegative:
        cmpi.w  #0,first.l
        bne.b   .one
        clr.w   phase.l
        cmpi.w  #1,second.l
        bne.b   .release
        move.l  #default_task,2(a1)
        bra.b   .rotate
.one:
        cmpi.w  #1,first.l
        bne.b   .two
        clr.w   phase.l
        move.l  #one_to_two,2(a1)
        cmpi.w  #2,second.l
        beq.b   .rotate
        move.l  #default_task,2(a1)
        bra.b   .rotate
.two:
        cmpi.w  #2,first.l
        bne.b   .other
        move.l  #two_to_two,2(a1)
        cmpi.w  #2,second.l
        beq.w   .rotate
        move.w  #1,phase.l
        move.l  #two_to_one,2(a1)
        cmpi.w  #1,second.l
        beq.w   .rotate
        bra.w   .release
.other:
        move.w  #1,phase.l
        cmpi.w  #0,second.l
        beq.w   .release
        clr.w   phase.l
        cmpi.w  #1,second.l
        bne.w   .release
        move.l  #default_task,2(a1)
        bra.w   .rotate

; Keep each callback body in its original gap.
        ds.b    796
.mode_three:
        move.l  #task_three,2(a1)
        move.b  #$ff,stop_script.l
        move.b  #$ff,wait_task.l
        rts

        ds.b    184
.mode_four:
        move.l  #task_four,2(a1)
        move.b  #$ff,stop_script.l
        move.b  #$ff,wait_task.l
        rts

        ds.b    128
.mode_two:
        move.l  #task_two,2(a1)
        move.b  #$ff,stop_script.l
        move.b  #$ff,wait_task.l
        rts
