; Consume the destination address before applying the script operand in D0.
; COM_42.P +$27F8

        org     $00ff27f8

script_cursor           equ     $ffba0c

scene_operand_merge_word_com42:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        or.w    d0,(a1)
        rts
