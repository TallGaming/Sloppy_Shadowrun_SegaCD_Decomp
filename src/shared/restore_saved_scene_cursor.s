; Continue the scene script at the stored Word RAM cursor.
; COM_10.P +$1DB2

        org     $00ff1db2

script_cursor           equ     $ffc40c
saved_cursor            equ     $ffcdfc

restore_saved_scene_cursor:
        move.l  saved_cursor.l,d0
        move.l  d0,script_cursor.l
        rts
