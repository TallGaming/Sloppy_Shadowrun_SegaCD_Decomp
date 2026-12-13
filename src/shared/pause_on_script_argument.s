; Leave the argument at the script cursor and set both wait bytes.
; COM_10.P +$17B6

        org     $00ff17b6

script_cursor           equ     $ffc40c
script_wait             equ     $ffc414

pause_on_script_argument:
        subq.l  #2,script_cursor.l
        move.w  #$ffff,script_wait.l
        rts
