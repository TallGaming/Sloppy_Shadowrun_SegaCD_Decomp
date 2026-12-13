; Use a Word RAM offset if the byte at the script address is nonzero.
; COM_23.P +$1C44

        org     $00ff1c44

script_cursor           equ     $ffb90c

branch_script_byte_nonzero_com23:
; D0 carries the high word of the address from the command fetch.
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        clr.l   d1
        move.w  (a0)+,d1
        movea.l d0,a2
        tst.b   (a2)
        beq.b   .continue
        addi.l  #$210000,d1
        move.l  d1,script_cursor.l
        rts
.continue:
        move.l  a0,script_cursor.l
        rts
