; Advance the scene cursor past the address and apply the command argument.
; COM_42.P +$23C2

        org     $00ff23c2

script_cursor           equ     $ffba0c

script_subtract_word_com42:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        sub.w   d0,(a1)
        rts
