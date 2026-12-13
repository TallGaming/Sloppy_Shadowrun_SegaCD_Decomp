; Read the state word and use it to select an inline script pointer.
; COM_42.P +$1C06

        org     $00ff1c06

script_cursor           equ     $ffba0c

index_script_by_word_com42:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a2
        move.w  (a2),d1
        lsl.w   #2,d1
        move.l  (a0,d1.w),d2
        move.l  d2,script_cursor.l
        rts
