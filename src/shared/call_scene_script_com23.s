; Save the return cursor and enter the scene script at the combined address.
; COM_23.P +$261C. Opcode $24 uses the pointer at +$18E8.

        org     $00ff261c

script_cursor              equ     $00ffb90c
return_cursor              equ     $00ffb910

call_scene_script_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        move.l    a0,return_cursor.l
        move.l    d0,script_cursor.l
        rts
