; Replace the scene cursor with the split destination from this command.
; COM_42.P +$1BF4

        org     $00ff1bf4

script_cursor           equ     $ffba0c

jump_scene_script_com42:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0),d0
        move.l  d0,script_cursor.l
        rts
