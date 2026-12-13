; Advance the scene cursor past the address and apply the command argument.
; COM_42.P +$1BBC

        org     $00ff1bbc

script_cursor           equ     $ffba0c

script_write_word_com42:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        move.w  d0,(a1)
        rts
