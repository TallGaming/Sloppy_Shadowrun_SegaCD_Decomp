; Consume the destination address before applying the script operand in D0.
; COM_42.P +$23E6

        org     $00ff23e6

script_cursor           equ     $ffba0c

scene_operand_subtract_byte_com42:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        sub.b   d0,(a1)
        rts
