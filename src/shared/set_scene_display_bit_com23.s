; Rewind the script argument and set display bit three.
; COM_23.P +$2642. Opcode $26 uses the pointer at +$18F0.

        org     $00ff2642

script_cursor              equ     $00ffb90c
display_flags              equ     $00ffb8ec

set_scene_display_bit_com23:
        subq.l    #$2,script_cursor.l
        ori.b     #$8,display_flags.l
        rts
