; Combine the argument and next word to replace the scene script cursor.
; COM_23.P +$1BF8. Opcode $06 uses the pointer at +$1870.

        org     $00ff1bf8

script_cursor              equ     $00ffb90c

jump_scene_script_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0),d0
        move.l    d0,script_cursor.l
        rts
