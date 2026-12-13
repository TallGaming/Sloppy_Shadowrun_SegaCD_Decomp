; Continue script dispatch at the saved scene cursor.
; COM_42.P +$2432

        org     $00ff2432

saved_cursor            equ     $ffba10
script_cursor           equ     $ffba0c

return_from_scene_script_com42:
        move.l  saved_cursor.l,d0
        move.l  d0,script_cursor.l
        rts
