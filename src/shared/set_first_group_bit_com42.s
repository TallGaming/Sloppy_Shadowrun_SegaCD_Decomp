; Set the current group bit in the first scene flag word.
; COM_42.P +$2190

        org     $00ff2190

script_cursor           equ     $ffba0c
group_id                equ     $ffb232
group_flags             equ     $ffb270

set_first_group_bit_com42:
        subq.l  #2,script_cursor.l
        move.w  group_flags.l,d0
        move.w  group_id.l,d1
        bset    d1,d0
        move.w  d0,group_flags.l
        rts
