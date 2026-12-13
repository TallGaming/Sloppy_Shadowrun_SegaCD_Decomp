; Store the primary row and select choice type one.
; COM_42.P +$2792. Opcode $40 uses the pointer at +$1984.

        org     $00ff2792

primary_row                equ     $00ffc49e
choice_type                equ     $00ffc4a4
finish_choice              equ     $00ff8172

set_primary_choice_com42:
        move.w    d0,primary_row.l
        move.w    #$1,choice_type.l
        bra.w     finish_choice
