; Rewind the unused argument and clear the scene choice type.
; COM_53.P +$1ED4. Opcode $19 uses the pointer at +$18E8.

        org     $00ff1ed4

script_cursor              equ     $00ffba0c
choice_type                equ     $00ffc4a4
finish_choice              equ     $00ff80b2

clear_script_choice_type_com53:
        subq.l    #$2,script_cursor.l
        clr.w     choice_type.l
        bra.w     finish_choice
