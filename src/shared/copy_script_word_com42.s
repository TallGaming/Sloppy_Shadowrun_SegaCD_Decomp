; Combine the split source address before copying the word to the next script address.
; COM_42.P +$2624

        org     $00ff2624

script_cursor           equ     $ffba0c

copy_script_word_com42:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l (a0)+,a2
        move.l  a0,script_cursor.l
        movea.l d0,a1
        move.w  (a1),(a2)
        rts
