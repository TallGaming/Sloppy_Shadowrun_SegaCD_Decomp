; Rewind the argument word and stop the current scene script slice.
; COM_23.P +$2EDE. Opcode $72 uses the pointer at +$1A20.

        org     $00ff2ede

script_cursor              equ     $00ffb90c
stop_fetch                 equ     $00ffb915
end_slice                  equ     $00ff7cc6

stop_scene_slice_com23:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        bra.w     end_slice
