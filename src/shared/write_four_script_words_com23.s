; Complete the destination address and copy four inline scene script words.
; COM_23.P +$28C0. Opcode $35 uses the pointer at +$192C.

        org     $00ff28c0

script_cursor              equ     $00ffb90c

write_four_script_words_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   d0,a1
        move.w    (a0)+,(a1)+
        move.w    (a0)+,(a1)+
        move.w    (a0)+,(a1)+
        move.w    (a0)+,(a1)+
        move.l    a0,script_cursor.l
        rts
