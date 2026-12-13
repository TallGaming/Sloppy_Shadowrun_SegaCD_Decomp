; Apply the argument mask to the word at the inline scene address.
; COM_23.P +$2A68. Opcode $45 uses the pointer at +$196C.

        org     $00ff2a68

script_cursor              equ     $00ffb90c

scene_operand_mask_word_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        and.w     d0,(a1)
        rts
