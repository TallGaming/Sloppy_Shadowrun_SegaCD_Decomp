; Mask the addressed scene byte with the low argument byte.
; COM_23.P +$2870. Opcode $2D uses the pointer at +$190C.

        org     $00ff2870

script_cursor              equ     $00ffb90c

scene_operand_mask_byte_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        and.b     d0,(a1)
        rts
