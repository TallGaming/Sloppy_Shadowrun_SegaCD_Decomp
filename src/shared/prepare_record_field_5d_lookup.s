; Read actor byte +$5D before the common $11 check.
; A1 identifies the actor. Clear the upper byte of the lookup word.
; The common routine maps the sentinel $11 to zero.
        org     $00ffa68e

normalize_attribute     equ     $00ffa6b6

prepare_record_field_5d_lookup:
        clr.w   d1
        move.b  $5d(a1),d1
        bra.w   normalize_attribute
