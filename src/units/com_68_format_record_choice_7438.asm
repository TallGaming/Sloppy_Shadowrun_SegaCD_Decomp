; The choice summary uses this local digit table. Preserve D1 and A3 across the decimal conversion.
; COM_68.P +$7438

        org     $00ff7438

choice_digits           equ     $00ff7992
draw_decimal_value      equ     $00ff7450

com_68_format_record_choice_7438:
        movem.l d1/a3,-(a7)
        lea     choice_digits.l,a3
        bsr.w   draw_decimal_value
        movem.l (a7)+,d1/a3
        rts
