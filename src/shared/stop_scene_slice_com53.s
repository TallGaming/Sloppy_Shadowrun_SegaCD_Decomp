; Return the argument to the scene stream and stop the current fetch loop.
; COM_53.P +$2EDA. Opcode $74 uses the pointer at +$1A54.

        org     $00ff2eda

script_cursor              equ     $00ffba0c
stop_fetch                 equ     $00ffba15
end_slice                  equ     $00ff80b4

stop_scene_slice_com53:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        bra.w     end_slice
