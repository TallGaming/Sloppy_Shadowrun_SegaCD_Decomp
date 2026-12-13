; Zero-extend the state byte and select an inline scene script pointer.
; COM_23.P +$1C26. Opcode $18 uses the pointer at +$18B8.

        org     $00ff1c26

script_cursor              equ     $00ffb90c

index_script_by_byte_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   d0,a2
        clr.w     d1
        move.b    (a2),d1
        lsl.w     #$2,d1
        move.l    (a0,d1.w),d2
        move.l    d2,script_cursor.l
        rts
