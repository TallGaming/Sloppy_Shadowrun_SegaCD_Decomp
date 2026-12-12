; The choice summary uses this local digit table. Preserve D1 and A3 across the decimal conversion.
; COM_50.P +$723C

        org     $00ff723c

choice_digits           equ     $00ff77a6
draw_decimal_value      equ     $00ff7254

com_50_format_record_choice_723c:
        movem.l d1/a3,-(a7)
        lea     choice_digits.l,a3
        bsr.w   draw_decimal_value
        movem.l (a7)+,d1/a3
        rts
