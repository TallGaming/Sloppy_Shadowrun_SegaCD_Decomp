; BTL_11.D at $2100D8 sets the word tested by $36 at $21012E.
; COM_11.P +$1930

        org     $00ff1930

battle_cursor           equ     $00ffc40c

write_battle_script_word_com11:
        movea.l battle_cursor.l,a0
        movea.l (a0)+,a1               ; The argument in D0 precedes this address.
        move.l  a0,battle_cursor.l
        move.w  d0,(a1)
        rts
