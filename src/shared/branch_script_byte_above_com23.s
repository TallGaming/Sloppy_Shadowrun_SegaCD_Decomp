; Select the Word RAM offset if the unsigned argument byte is greater than the addressed byte.
; COM_23.P +$1CE4

        org     $00ff1ce4

script_cursor           equ     $ffb90c

branch_script_byte_above_com23:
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
