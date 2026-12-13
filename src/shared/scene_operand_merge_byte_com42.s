; Consume the destination address before applying the script operand in D0.
; COM_42.P +$2600

        org     $00ff2600

script_cursor           equ     $ffba0c

scene_operand_merge_byte_com42:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        or.b    d0,(a1)
        rts
