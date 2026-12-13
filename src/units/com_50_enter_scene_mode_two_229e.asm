; Save the scene ID and the script continuation before switching to mode two.
; COM_50.P +$229E. Opcode $26 uses the pointer at +$1676.

        org     $00ff229e

scene_id                   equ     $00ffbd08
script_cursor              equ     $00ffc40c
saved_cursor               equ     $00ffbd04
reset_transitions          equ     $00ff22d0
scene_mode                 equ     $00ffc448
reset_tasks                equ     $00ff3b90
pause_script               equ     $00ffc414
scene_result               equ     $00ffce70

com_50_enter_scene_mode_two_229e:
        move.w    d0,scene_id.l
        move.l    script_cursor.l,d0
        move.l    d0,saved_cursor.l
        bsr.w     reset_transitions
        move.w    #$2,scene_mode.l
        bsr.w     reset_tasks
        move.w    #$ffff,pause_script.l
        clr.w     scene_result.l
        rts
