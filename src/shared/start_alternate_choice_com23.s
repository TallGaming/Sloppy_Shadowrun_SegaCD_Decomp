; Select the alternate row and start choice type two.
; COM_23.P +$2A22. Opcode $42 uses the pointer at +$1960.

        org     $00ff2a22

alternate_row              equ     $00ffc63c
choice_type                equ     $00ffc3a4
start_choice               equ     $00ff8226

start_alternate_choice_com23:
        move.w    d0,alternate_row.l
        move.w    #$2,choice_type.l
        bra.w     start_choice
