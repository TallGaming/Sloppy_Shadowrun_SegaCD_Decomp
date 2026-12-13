; Stop dispatch with the argument at the head of the next script slice.
; COM_42.P +$1A7C

        org     $00ff1a7c

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15

end_scene_slice_com42:
        subq.l  #2,script_cursor.l
        move.b  #$ff,stop_script.l
        rts
