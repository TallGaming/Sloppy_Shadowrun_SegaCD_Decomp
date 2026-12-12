; Zero-extend the choice record field $5F and enter the shared value calculation.
; COM_68.P +$A72E

        org     $00ffa72e

normalize_value         equ     $00ffa742

com_68_normalize_record_5f_a72e:
        clr.w   d1
        move.b  $5f(a1),d1
        bra.w   normalize_value
