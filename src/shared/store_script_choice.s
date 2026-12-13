; The script condition at +$22CE saves D0 in the selected choice bank.
; COM_42.P +$2054, COM_43.P +$2054, COM_44.P +$2054, COM_53.P +$2054, COM_54.P +$2054, COM_74.P +$2054

        org     $00ff2054

choice_type             equ     $00ffc4a4
choice_bank             equ     $00ffc3b8
choice_index            equ     $00ffc3ba
alternate_index         equ     $00ffc3bc
alternate_row           equ     $00ffc73c
current_row             equ     $00ffb232

store_script_choice:
        cmpi.w  #2,choice_type.l
        beq.w   .alternate
        move.w  choice_bank.l,d1
        beq.b   .first
        cmpi.w  #1,d1
        beq.b   .second

        ; Banks two and above have sixteen words per row.
        subq.w  #2,d1
        lsl.w   #5,d1
        move.w  choice_index.l,d2
        lsl.w   #1,d2
        add.w   d2,d1
        lea     $00ffb478.l,a1
        move.w  d0,(a1,d1.w)
        rts
.second:
        lea     $00ffb378.l,a1
        bra.b   .current
.alternate:
        move.w  alternate_row.l,d1
        lsl.w   #4,d1
        move.w  alternate_index.l,d2
        lsl.w   #1,d2
        add.w   d2,d1
        lea     $00ffb4f8.l,a1
        move.w  d0,(a1,d1.w)
        rts
.first:
        lea     $00ffb278.l,a1
.current:
        ; Both low banks use the current row and eight words per row.
        move.w  current_row.l,d1
        lsl.w   #4,d1
        move.w  choice_index.l,d2
        lsl.w   #1,d2
        add.w   d2,d1
        move.w  d0,(a1,d1.w)
        rts
