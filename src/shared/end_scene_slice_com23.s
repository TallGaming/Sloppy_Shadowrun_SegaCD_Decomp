; Stop this scene slice and rewind the unused argument word.
; COM_23.P +$1A80. Opcode $01 uses the pointer at +$185C.

        org     $00ff1a80

script_cursor              equ     $00ffb90c
stop_fetch                 equ     $00ffb915

end_scene_slice_com23:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        rts
