; Copy one word from the split script address to the following destination.
; COM_23.P +$2882. Opcode $2E uses the pointer at +$1910.

        org     $00ff2882

script_cursor              equ     $00ffb90c

copy_script_word_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   (a0)+,a2
        move.l    a0,script_cursor.l
        movea.l   d0,a1
        move.w    (a1),(a2)
        rts
