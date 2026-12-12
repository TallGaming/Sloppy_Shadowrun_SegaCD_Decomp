; Zero-extend the choice record field $5E and enter the shared value calculation.
; COM_68.P +$A724

        org     $00ffa724

normalize_value         equ     $00ffa742

com_68_normalize_record_5e_a724:
        clr.w   d1
        move.b  $5e(a1),d1
        bra.w   normalize_value
