; Select the Word RAM offset if the unsigned argument byte is greater than the addressed byte.
; COM_42.P +$1CE0

        org     $00ff1ce0

script_cursor           equ     $ffba0c

branch_script_byte_above_com42:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a2
        clr.l   d1
        move.w  (a0)+,d1
        cmp.b   (a2),d0
        beq.b   .continue
        bcs.b   .continue
.take:
        addi.l  #$210000,d1
        move.l  d1,script_cursor.l
        rts
.continue:
        move.l  a0,script_cursor.l
        rts
