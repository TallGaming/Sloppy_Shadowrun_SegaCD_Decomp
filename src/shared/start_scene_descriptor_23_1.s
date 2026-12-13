; Bind the Word RAM descriptor and initialize the scene task with an eight-count delay.
; Actor table slot $01 at COM_23.P +$7CC8

        org     $00ff7cc8

callback                equ     $ff7d16
register_task           equ     $ff3064
descriptor              equ     $ffc5d8
initialize_scene        equ     $ff7d4c
stop_script             equ     $ffb915
scene_phase             equ     $ffc46c
scene_state             equ     $ffc600
scene_index             equ     $ffc6d8

start_scene_descriptor_23_1:
        lea     callback.l,a1
        bsr.w   register_task
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        move.l  d0,descriptor.l
        movea.l a1,a0
        move.w  #8,$24(a0)

        movem.l a0,-(a7)
        bsr.w   initialize_scene
        movem.l (a7)+,a0
        move.b  #$ff,stop_script.l
        clr.w   scene_phase.l
        move.w  #$ffff,scene_state.l
        clr.w   scene_index.l
        rts
