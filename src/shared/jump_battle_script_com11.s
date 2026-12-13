; BTL_11.D at $210086 uses $06 to continue at $2100C4.
; COM_11.P +$1968

        org     $00ff1968

battle_cursor           equ     $00ffc40c

jump_battle_script_com11:
        movea.l battle_cursor.l,a0
        swap    d0
        move.w  (a0),d0                ; Replace the cursor with the full destination.
        move.l  d0,battle_cursor.l
        rts
