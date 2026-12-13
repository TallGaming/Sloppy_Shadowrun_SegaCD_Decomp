; Clear the current group bit in the second scene flag word.
; COM_23.P +$2240. Opcode $5F uses the pointer at +$19D4.

        org     $00ff2240

script_cursor              equ     $00ffb90c
second_group_flags         equ     $00ffb2a0
group_id                   equ     $00ffb232

clear_second_group_bit_com23:
        subq.l    #$2,script_cursor.l
        move.w    second_group_flags.l,d0
        move.w    group_id.l,d1
        bclr      d1,d0
        move.w    d0,second_group_flags.l
        rts
