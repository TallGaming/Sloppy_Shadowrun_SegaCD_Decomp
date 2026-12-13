; Restore the saved mode one script cursor after leaving the active scene.
; COM_10.P +$2312

        org     $00ff26a6

script_cursor           equ     $ffc40c
scene_mode              equ     $ffc448
scene_phase             equ     $ffc44a
saved_cursor            equ     $ffbd04
script_wait             equ     $ffc414
reset_scene_tasks       equ     $ff30a6
grid_x                  equ     $21ab9f
grid_y                  equ     $21aba1
saved_x                 equ     $ffc014
saved_y                 equ     $ffc015
save_scene              equ     $ff2754

srun_a_return_to_scene_mode_one_26a6:
        cmpi.w  #3,scene_mode.l
        beq.b   .from_three
        move.b  grid_x.l,saved_x.l
        move.b  grid_y.l,saved_y.l
        bsr.w   save_scene
        bra.b   .restore
.from_three:
        bsr.w   reset_scene_tasks
.restore:
        move.l  saved_cursor.l,d0
        move.l  d0,script_cursor.l
        clr.w   scene_phase.l
        move.w  #1,scene_mode.l
        move.w  #$ffff,script_wait.l
        rts
