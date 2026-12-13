; Clear the current group bit in the first scene flag word.
; COM_23.P +$2278. Opcode $5D uses the pointer at +$19CC.

        org     $00ff2278

script_cursor              equ     $00ffb90c
first_group_flags          equ     $00ffb29e
group_id                   equ     $00ffb232

clear_first_group_bit_com23:
        subq.l    #$2,script_cursor.l
        move.w    first_group_flags.l,d0
        move.w    group_id.l,d1
        bclr      d1,d0
        move.w    d0,first_group_flags.l
        rts
