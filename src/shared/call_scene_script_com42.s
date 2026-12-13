; Save the return cursor after reading the low half of the script address.
; COM_42.P +$241A

        org     $00ff241a

script_cursor           equ     $ffba0c
return_cursor           equ     $ffba10

call_scene_script_com42:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        move.l  a0,return_cursor.l
        move.l  d0,script_cursor.l
        rts
