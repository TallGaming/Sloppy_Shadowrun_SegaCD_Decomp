; Mask the scene word at the split address with the next script word.
; COM_23.P +$29B4. Opcode $3F uses the pointer at +$1954.

        org     $00ff29b4

script_cursor              equ     $00ffb90c

script_and_word_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   d0,a1
        move.w    (a0)+,d0
        and.w     d0,(a1)+
        move.l    a0,script_cursor.l
        rts
