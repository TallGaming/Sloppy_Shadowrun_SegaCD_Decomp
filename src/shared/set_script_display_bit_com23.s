; Copy the byte at absolute $00FF to the fetch flag and set display bit six.
; COM_23.P +$1EE8. Opcode $12 uses the pointer at +$18A0.

        org     $00ff1ee8

script_cursor              equ     $00ffb90c
stop_fetch                 equ     $00ffb915
display_flags              equ     $00ffb8e1

set_script_display_bit_com23:
        subq.l    #$2,script_cursor.l
        move.b    $ff.w,stop_fetch.l
        ori.b     #$40,display_flags.l
        rts
