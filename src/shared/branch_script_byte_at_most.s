; Select the Word RAM offset if the unsigned argument byte is at most the addressed byte.
; COM_10.P +$1A7C

        org     $00ff1a7c

script_cursor           equ     $ffc40c

branch_script_byte_at_most:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a2
        clr.l   d1
        move.w  (a0)+,d1
        cmp.b   (a2),d0
        beq.b   .take
        bcc.b   .continue
.take:
        addi.l  #$210000,d1
        move.l  d1,script_cursor.l
        rts
.continue:
        move.l  a0,script_cursor.l
        rts
