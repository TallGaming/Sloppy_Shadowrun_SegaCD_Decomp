; Merge the next script word into the word at the split address.
; COM_23.P +$293C. Opcode $3D uses the pointer at +$194C.

        org     $00ff293c

script_cursor              equ     $00ffb90c

script_or_word_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   d0,a1
        move.w    (a0)+,d0
        or.w      d0,(a1)+
        move.l    a0,script_cursor.l
        rts
