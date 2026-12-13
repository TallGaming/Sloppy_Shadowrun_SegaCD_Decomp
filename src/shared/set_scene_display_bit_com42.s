; Set display bit 3 and back up the scene cursor one word.
; COM_42.P +$2440

        org     $00ff2440

script_cursor           equ     $ffba0c
display_bits            equ     $ffb9ec

set_scene_display_bit_com42:
        subq.l  #2,script_cursor.l
        ori.b   #8,display_bits.l
        rts
