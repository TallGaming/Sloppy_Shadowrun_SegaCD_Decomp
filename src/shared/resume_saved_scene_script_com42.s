; Continue script dispatch at the saved scene cursor.
; COM_42.P +$21C8

        org     $00ff21c8

saved_cursor            equ     $ffc452
script_cursor           equ     $ffba0c

resume_saved_scene_script_com42:
        move.l  saved_cursor.l,d0
        move.l  d0,script_cursor.l
        rts
