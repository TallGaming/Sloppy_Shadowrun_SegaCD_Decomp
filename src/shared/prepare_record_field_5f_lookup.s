; Read actor byte +$5F before the common $11 check.
; A1 identifies the actor. Clear the upper byte of the lookup word.
; The common routine maps the sentinel $11 to zero.
        org     $00ffa6ac

normalize_attribute     equ     $00ffa6b6

prepare_record_field_5f_lookup:
        clr.w   d1
        move.b  $5f(a1),d1
        bra.w   normalize_attribute
