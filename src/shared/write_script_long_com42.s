; Join the two halves of the value and write it to the following script address.
; COM_42.P +$1BA6

        org     $00ff1ba6

script_cursor           equ     $ffba0c

write_script_long_com42:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        move.l  d0,(a1)
        rts
