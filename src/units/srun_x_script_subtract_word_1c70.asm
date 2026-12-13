; Subtract the argument word from the state word at the inline address.
; SRUN_X.P +$1C70. Indexed pointer at +$172E.

        org     $00ff1c70

script_cursor              equ     $00ffc40c

srun_x_script_subtract_word_1c70:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        sub.w     d0,(a1)
        rts
