; Use a state word to select an inline scene script pointer.
; COM_23.P +$1C0A. Opcode $07 uses the pointer at +$1874.

        org     $00ff1c0a

script_cursor              equ     $00ffb90c

index_script_by_word_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   d0,a2
        move.w    (a2),d1
        lsl.w     #$2,d1
        move.l    (a0,d1.w),d2
        move.l    d2,script_cursor.l
        rts
