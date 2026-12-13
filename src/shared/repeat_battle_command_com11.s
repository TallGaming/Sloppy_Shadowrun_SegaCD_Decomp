; BTL_11.D at $21004A uses $01 to rewind one word and set the script stop flag.
; COM_11.P +$17C6

        org     $00ff17c6

battle_cursor           equ     $00ffc40c

repeat_battle_command_com11:
        subq.l  #2,battle_cursor.l
        move.b  #$ff,$00ffc415.l
        rts
