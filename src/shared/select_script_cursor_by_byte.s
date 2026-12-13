; Index the inline script pointers with a state byte. The script supplies the table extent.
; COM_10.P +$1996

        org     $00ff1996

script_cursor           equ     $ffc40c

select_script_cursor_by_byte:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a2
        clr.w   d1
        move.b  (a2),d1
        lsl.w   #2,d1
        move.l  (a0,d1.w),d2
        move.l  d2,script_cursor.l
        rts
