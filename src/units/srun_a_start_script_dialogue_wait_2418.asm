; Stop the current fetch loop and start the dialogue completion wait.
; SRUN_A.P +$2418. Opcode $2C uses the pointer at +$1A22.

        org     $00ff2418

stop_fetch                 equ     $00ffc415
dialogue_service           equ     $00ff0a14
wait_for_dialogue          equ     $00ff2004

srun_a_start_script_dialogue_wait_2418:
        move.b    #$ff,stop_fetch.l
        bsr.w     dialogue_service
        bra.w     wait_for_dialogue
