; Enter mode three and retain the grid position or the mode one script cursor.
; COM_10.P +$235E

        org     $00ff2a60

script_cursor           equ     $ffc40c
scene_mode              equ     $ffc448
scene_phase             equ     $ffc44a
saved_cursor            equ     $ffbd04
script_wait             equ     $ffc414
reset_scene_tasks       equ     $ff518a
grid_x                  equ     $21ab9f
grid_y                  equ     $21aba1
saved_x                 equ     $ffc014
saved_y                 equ     $ffc015
save_scene              equ     $ff2ac2
scene_argument          equ     $ffbd12

srun_m_enter_scene_mode_three_2a60:
        move.w  d0,scene_argument.l
        cmpi.w  #1,scene_mode.l
        beq.b   .from_one
        move.b  grid_x.l,saved_x.l
        move.b  grid_y.l,saved_y.l
        bsr.w   save_scene
        clr.w   scene_phase.l
        move.w  #3,scene_mode.l
        move.w  #$ffff,script_wait.l
        rts
.from_one:
        move.l  script_cursor.l,d0
        move.l  d0,saved_cursor.l
        move.w  #3,scene_mode.l
        bsr.w   reset_scene_tasks
        move.w  #$ffff,script_wait.l
        rts
