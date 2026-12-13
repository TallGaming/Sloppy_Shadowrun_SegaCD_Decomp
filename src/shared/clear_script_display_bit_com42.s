; Copy the byte at absolute $00FF to the fetch flag and clear display bit six.
; COM_42.P +$1EA4. Opcode $13 uses the pointer at +$18D0.

        org     $00ff1ea4

script_cursor              equ     $00ffba0c
stop_fetch                 equ     $00ffba15
display_flags              equ     $00ffb9e1

clear_script_display_bit_com42:
        subq.l    #$2,script_cursor.l
        move.b    $ff.w,stop_fetch.l
        andi.b    #$bf,display_flags.l
        rts
