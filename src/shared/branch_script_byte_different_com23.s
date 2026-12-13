; Branch to the Word RAM script offset if the state byte differs.
; COM_23.P +$1C98. Opcode $3B uses the pointer at +$1944.

        org     $00ff1c98

script_cursor              equ     $00ffb90c

branch_script_byte_different_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a2
        clr.l     d1
        move.w    (a0)+,d1
        cmp.b     (a2),d0
        beq.b     continue_script
        addi.l    #$210000,d1
        move.l    d1,script_cursor.l
        rts

continue_script:
        move.l    a0,script_cursor.l
        rts
