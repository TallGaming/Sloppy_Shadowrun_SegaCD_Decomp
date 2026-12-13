; BTL_11.D at $21007E uses $1E to increment $FFBD24 on the selected path.
; COM_11.P +$2094

        org     $00ff2094

battle_cursor           equ     $00ffc40c

add_battle_script_word_com11:
        movea.l battle_cursor.l,a0
        movea.l (a0)+,a1               ; The argument in D0 precedes this address.
        move.l  a0,battle_cursor.l
        add.w   d0,(a1)
        rts
