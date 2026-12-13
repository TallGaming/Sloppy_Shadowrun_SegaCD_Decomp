; Join the argument and next word to form the longword for the scene write.
; COM_23.P +$1BAA. Opcode $30 uses the pointer at +$1918.

        org     $00ff1baa

script_cursor              equ     $00ffb90c

write_script_long_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        move.l    d0,(a1)
        rts
