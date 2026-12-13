; BTL_11.D starts the $210290 subscript with $14 to clear the byte at $FFCFC0.
; COM_11.P +$1942

        org     $00ff1942

battle_cursor           equ     $00ffc40c

write_battle_script_byte_com11:
        movea.l battle_cursor.l,a0
        movea.l (a0)+,a1               ; The argument in D0 precedes this address.
        move.l  a0,battle_cursor.l
        move.b  d0,(a1)
        rts
