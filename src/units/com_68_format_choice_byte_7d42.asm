; The selected record panel passes only the low byte of D0 to the choice formatter.
; COM_68.P +$7D42

        org     $00ff7d42

choice_byte             equ     $0021ab02
format_choice           equ     $00ff7438

com_68_format_choice_byte_7d42:
        move.b  choice_byte.l,d0
        bra.w   format_choice
