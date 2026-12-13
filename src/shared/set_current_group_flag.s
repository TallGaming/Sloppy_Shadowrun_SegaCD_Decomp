; Set the script bit in the current group flag byte.
; COM_10.P +$1EB8

        org     $00ff1eb8

group_flags             equ     $ffbd66
group_id                equ     $ffbd34

set_current_group_flag:
        lea     group_flags.l,a1
        move.w  group_id.l,d1
        bset    d0,(a1,d1.w)
        rts
