; Resume at the saved scene script cursor and wait for dialogue completion.
; COM_23.P +$2566. Opcode $1E uses the pointer at +$18D0.

        org     $00ff2566

saved_cursor               equ     $00ffc352
script_cursor              equ     $00ffb90c
stop_fetch                 equ     $00ffb915
dialogue_service           equ     $00ff104a
wait_for_dialogue          equ     $00ff1f7e

restore_script_and_wait_com23:
        move.l    saved_cursor.l,script_cursor.l
        move.b    #$ff,stop_fetch.l
        bsr.w     dialogue_service
        bra.w     wait_for_dialogue
