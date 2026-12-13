; Index the flag array relative to the current group and store the low script byte.
; COM_10.P +$1D90

        org     $00ff1d90

script_cursor           equ     $ffc40c
group_flags             equ     $ffbd66
group_id                equ     $ffbd34

write_group_flag_byte:
        lea     group_flags.l,a1
        add.w   group_id.l,d0
        movea.l script_cursor.l,a0
        move.w  (a0)+,d1
        move.l  a0,script_cursor.l
        move.b  d1,(a1,d0.w)
        rts
