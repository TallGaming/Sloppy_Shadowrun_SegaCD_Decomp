; Consume the destination address before applying the script operand in D0.
; COM_42.P +$280A

        org     $00ff280a

script_cursor           equ     $ffba0c

scene_operand_mask_word_com42:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        and.w   d0,(a1)
        rts
