; Merge the argument bits into the word at the inline scene address.
; COM_23.P +$2A56. Opcode $44 uses the pointer at +$1968.

        org     $00ff2a56

script_cursor              equ     $00ffb90c

scene_operand_merge_word_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        or.w      d0,(a1)
        rts
