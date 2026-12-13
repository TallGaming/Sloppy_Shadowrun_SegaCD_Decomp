; Stop the scene script and wait for the dialogue task to finish.
; COM_42.P +$237E. Opcode $2F uses the pointer at +$1940.

        org     $00ff237e

stop_fetch                 equ     $00ffba15
dialogue_service           equ     $00ff1028
wait_for_dialogue          equ     $00ff1f0a

start_script_dialogue_wait_com42:
        move.b    #$ff,stop_fetch.l
        bsr.w     dialogue_service
        bra.w     wait_for_dialogue
