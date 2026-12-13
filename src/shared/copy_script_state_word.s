; Copy the word between the two addresses encoded in the scene command.
; COM_10.P +$243C

        org     $00ff243c

script_cursor           equ     $ffc40c

copy_script_state_word:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l (a0)+,a2
        move.l  a0,script_cursor.l
        movea.l d0,a1
        move.w  (a1),(a2)
        rts
