; Read actor byte +$60 before the common $11 check.
; A1 identifies the actor. Clear the upper byte of the lookup word.
; The common routine maps the sentinel $11 to zero.
        org     $00ffa738

normalize_attribute     equ     $00ffa742

com_68_prepare_last_record_attribute_a738:
        clr.w   d1
        move.b  $60(a1),d1
        bra.w   normalize_attribute
