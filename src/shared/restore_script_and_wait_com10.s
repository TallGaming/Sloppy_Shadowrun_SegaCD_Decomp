; Restore the saved cursor and enter the dialogue completion wait.
; COM_10.P +$206A. Opcode $1D uses the pointer at +$1652.

        org     $00ff206a

saved_cursor               equ     $00ffcdfc
script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
dialogue_service           equ     $00ff1156
wait_for_dialogue          equ     $00ff1c70

restore_script_and_wait_com10:
        move.l    saved_cursor.l,script_cursor.l
        move.b    #$ff,stop_fetch.l
        bsr.w     dialogue_service
        bra.w     wait_for_dialogue
