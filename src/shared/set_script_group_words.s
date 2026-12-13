; Write the argument and three script words to the current eight-byte group record.
; SRUN_M.PRG +$310C

        org     $00ff310c

script_cursor           equ     $ffc40c
group_id                equ     $ffbd34
group_words             equ     $ffbf5e

set_script_group_words:
        move.w  group_id.l,d1
        lsl.w   #3,d1
        lea     group_words.l,a1
        movea.l script_cursor.l,a0
        move.w  d0,(a1,d1.w)
        move.w  (a0)+,2(a1,d1.w)
        move.w  (a0)+,4(a1,d1.w)
        move.w  (a0)+,6(a1,d1.w)
        move.l  a0,script_cursor.l
        rts
