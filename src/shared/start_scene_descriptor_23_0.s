; Bind the Word RAM descriptor and initialize the scene task with an eight-count delay.
; Actor table slot $00 at COM_23.P +$46F0

        org     $00ff46f0

callback                equ     $ff4744
register_task           equ     $ff3064
descriptor              equ     $ffc5d8
initialize_scene        equ     $ff4924
stop_script             equ     $ffb915
scene_phase             equ     $ffc46c
first_offset            equ     $ffc430
second_offset           equ     $ffc432
scene_state             equ     $ffc440

start_scene_descriptor_23_0:
        lea     callback.l,a1
        bsr.w   register_task
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        move.l  d0,descriptor.l
        movea.l a1,a0
        move.w  #8,$24(a0)
        clr.w   first_offset.l
        clr.w   second_offset.l
        movem.l a0,-(a7)
        bsr.w   initialize_scene
        movem.l (a7)+,a0
        move.b  #$ff,stop_script.l
        clr.w   scene_phase.l
        move.w  #1,scene_state.l
        rts
