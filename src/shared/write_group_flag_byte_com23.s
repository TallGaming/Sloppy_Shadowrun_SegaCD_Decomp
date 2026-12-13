; Index the flag array relative to the current group and store the low script byte.
; COM_23.P +$2100

        org     $00ff2100

script_cursor           equ     $ffb90c
group_flags             equ     $ffb264
group_id                equ     $ffb232

write_group_flag_byte_com23:
        lea     group_flags.l,a1
        add.w   group_id.l,d0
        movea.l script_cursor.l,a0
        move.w  (a0)+,d1
        move.l  a0,script_cursor.l
        move.b  d1,(a1,d0.w)
        rts
