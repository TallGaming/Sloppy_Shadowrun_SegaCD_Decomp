; Rewind the script argument and clear display bit three.
; COM_23.P +$2652. Opcode $27 uses the pointer at +$18F4.

        org     $00ff2652

script_cursor              equ     $00ffb90c
display_flags              equ     $00ffb8ec

clear_scene_display_bit_com23:
        subq.l    #$2,script_cursor.l
        andi.b    #$f7,display_flags.l
        rts
