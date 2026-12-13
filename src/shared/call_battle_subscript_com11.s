; BTL_11.D opens with $21 at $210028. Save $21002E before the jump to $210290.
; COM_11.P +$2102

        org     $00ff2102

battle_cursor           equ     $00ffc40c

call_battle_subscript_com11:
        movea.l battle_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        move.l  a0,$00ffc410.l         ; One return slot for command $22.
        move.l  d0,battle_cursor.l
        rts
