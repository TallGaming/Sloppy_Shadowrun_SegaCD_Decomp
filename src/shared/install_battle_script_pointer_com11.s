; BTL_11.D at $2102A0 uses $2D to install $21559C in the first slot at $21AB82.
; COM_11.P +$191A

        org     $00ff191a

battle_cursor           equ     $00ffc40c

install_battle_script_pointer_com11:
        movea.l battle_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0               ; Complete the pointer from two script words.
        movea.l (a0)+,a1
        move.l  a0,battle_cursor.l
        move.l  d0,(a1)
        rts
