; Stop the current fetch loop and start the dialogue completion wait.
; COM_10.P +$2084. Opcode $2C uses the pointer at +$168E.

        org     $00ff2084

stop_fetch                 equ     $00ffc415
dialogue_service           equ     $00ff1156
wait_for_dialogue          equ     $00ff1c70

start_script_dialogue_wait_com10:
        move.b    #$ff,stop_fetch.l
        bsr.w     dialogue_service
        bra.w     wait_for_dialogue
