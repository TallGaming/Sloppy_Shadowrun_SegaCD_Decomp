; The scene command uses D0 for the operand and the next script longword for the destination.
; COM_10.P +$2460

        org     $00ff2460

script_cursor           equ     $ffc40c

script_state_merge_word:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        or.w    d0,(a1)
        rts
