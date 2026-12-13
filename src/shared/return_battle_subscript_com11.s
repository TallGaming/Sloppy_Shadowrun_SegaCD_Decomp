; BTL_11.D at $21033A uses $22 to resume the opening sequence at $21002E.
; COM_11.P +$211A

        org     $00ff211a

battle_cursor           equ     $00ffc40c

return_battle_subscript_com11:
        move.l  $00ffc410.l,d0
        move.l  d0,battle_cursor.l
        rts
