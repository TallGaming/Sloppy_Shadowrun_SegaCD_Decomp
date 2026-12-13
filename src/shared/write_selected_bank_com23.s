; Write D0 to the active bank using the group or alternate row and column.
; COM_23.P +$2120

        org     $00ff2120

script_cursor           equ     $ffb90c
current_group           equ     $ffb232
group_banks             equ     $ffb2a4
word_banks              equ     $ffb3a4
extra_bank              equ     $ffb3d4
choice_type             equ     $ffc3a4
bank                    equ     $ffc2b8
column                  equ     $ffc2ba
alternate_column        equ     $ffc2bc
alternate_row           equ     $ffc63c
second_bank             equ     $ffb324

write_selected_bank_com23:
        cmpi.w  #2,choice_type.l
        beq.w   .alternate
        move.w  bank.l,d1
        beq.b   .first
        cmpi.w  #1,d1
        beq.b   .second
        subq.w  #2,d1
        lsl.w   #5,d1
        move.w  column.l,d2
        lsl.w   #1,d2
        add.w   d2,d1
        lea     word_banks.l,a1
        move.w  d0,(a1,d1.w)
        rts
.second:
        lea     second_bank.l,a1
        bra.b   .group
.alternate:
        move.w  alternate_row.l,d1
        lsl.w   #4,d1
        move.w  alternate_column.l,d2
        lsl.w   #1,d2
        add.w   d2,d1
        lea     extra_bank.l,a1
        move.w  d0,(a1,d1.w)
        rts
.first:
        lea     group_banks.l,a1
.group:
        move.w  current_group.l,d1
        lsl.w   #4,d1
        move.w  column.l,d2
        lsl.w   #1,d2
        add.w   d2,d1
        move.w  d0,(a1,d1.w)
        rts
