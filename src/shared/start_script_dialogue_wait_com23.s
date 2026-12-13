; Stop the scene script and wait for the dialogue task to finish.
; COM_23.P +$2580. Opcode $2F uses the pointer at +$1914.

        org     $00ff2580

stop_fetch                 equ     $00ffb915
dialogue_service           equ     $00ff104a
wait_for_dialogue          equ     $00ff1f7e

start_script_dialogue_wait_com23:
        move.b    #$ff,stop_fetch.l
        bsr.w     dialogue_service
        bra.w     wait_for_dialogue
