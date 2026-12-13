; Restore the saved cursor and enter the dialogue completion wait.
; SRUN_A.P +$23FE. Opcode $1D uses the pointer at +$19E6.

        org     $00ff23fe

saved_cursor               equ     $00ffcdfc
script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
dialogue_service           equ     $00ff0a14
wait_for_dialogue          equ     $00ff2004

srun_a_restore_script_and_wait_23fe:
        move.l    saved_cursor.l,script_cursor.l
        move.b    #$ff,stop_fetch.l
        bsr.w     dialogue_service
        bra.w     wait_for_dialogue
