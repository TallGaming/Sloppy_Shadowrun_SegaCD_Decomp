; The scene command uses D0 for the operand and the next script longword for the destination.
; COM_10.P +$20CE

        org     $00ff20ce

script_cursor           equ     $ffc40c

script_state_subtract_byte:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        sub.b   d0,(a1)
        rts
