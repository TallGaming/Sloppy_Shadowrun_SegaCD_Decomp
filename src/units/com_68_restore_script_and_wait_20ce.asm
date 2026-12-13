; Restore the saved cursor and enter the dialogue completion wait.
; COM_68.P +$20CE. Opcode $1D uses the pointer at +$1692.

        org     $00ff20ce

saved_cursor               equ     $00ffcdfc
script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
dialogue_service           equ     $00ff118e
wait_for_dialogue          equ     $00ff1cbe

com_68_restore_script_and_wait_20ce:
        move.l    saved_cursor.l,script_cursor.l
        move.b    #$ff,stop_fetch.l
        bsr.w     dialogue_service
        bra.w     wait_for_dialogue
