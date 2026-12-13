; Copy the byte at absolute $00FF to the fetch flag and clear display bit six.
; COM_23.P +$1F00. Opcode $13 uses the pointer at +$18A4.

        org     $00ff1f00

script_cursor              equ     $00ffb90c
stop_fetch                 equ     $00ffb915
display_flags              equ     $00ffb8e1

clear_script_display_bit_com23:
        subq.l    #$2,script_cursor.l
        move.b    $ff.w,stop_fetch.l
        andi.b    #$bf,display_flags.l
        rts
