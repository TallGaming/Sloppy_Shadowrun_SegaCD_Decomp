; Clear display bit 3 and back up the scene cursor one word.
; COM_42.P +$2450

        org     $00ff2450

script_cursor           equ     $ffba0c
display_bits            equ     $ffb9ec

clear_scene_display_bit_com42:
        subq.l  #2,script_cursor.l
        andi.b  #$f7,display_bits.l
        rts
