; Advance the scene cursor past the address and apply the command argument.
; COM_42.P +$1BCE

        org     $00ff1bce

script_cursor           equ     $ffba0c

script_write_byte_com42:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        move.b  d0,(a1)
        rts
