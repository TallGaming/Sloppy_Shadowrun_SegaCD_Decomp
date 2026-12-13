; Stop the current fetch loop and start the dialogue completion wait.
; COM_68.P +$20E8. Opcode $2C uses the pointer at +$16CE.

        org     $00ff20e8

stop_fetch                 equ     $00ffc415
dialogue_service           equ     $00ff118e
wait_for_dialogue          equ     $00ff1cbe

com_68_start_script_dialogue_wait_20e8:
        move.b    #$ff,stop_fetch.l
        bsr.w     dialogue_service
        bra.w     wait_for_dialogue
