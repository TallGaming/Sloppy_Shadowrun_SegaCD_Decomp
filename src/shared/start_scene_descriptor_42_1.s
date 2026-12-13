; Bind the Word RAM descriptor and initialize the scene task with an eight-count delay.
; Actor table slot $01 at COM_42.P +$8176

        org     $00ff8176

callback                equ     $ff81c4
register_task           equ     $ff3608
descriptor              equ     $ffc6d8
initialize_scene        equ     $ff8208
stop_script             equ     $ffba15
scene_phase             equ     $ffc56c
scene_state             equ     $ffc700
scene_index             equ     $ffc772

start_scene_descriptor_42_1:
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
