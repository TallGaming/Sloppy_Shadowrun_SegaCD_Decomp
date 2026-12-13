; Store the primary row and select choice type one.
; COM_23.P +$29F0. Opcode $40 uses the pointer at +$1958.

        org     $00ff29f0

primary_row                equ     $00ffc39e
choice_type                equ     $00ffc3a4
start_choice               equ     $00ff8226

start_primary_choice_com23:
        move.w    d0,primary_row.l
        move.w    #$1,choice_type.l
        bra.w     start_choice
