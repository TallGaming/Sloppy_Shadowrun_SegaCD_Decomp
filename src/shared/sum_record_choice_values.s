; Get the two values for the indexed record choice and store their sum.
; A1 points to the game record. The existing helper returns D0 and D1.

        org     $00ffac2c

record_choice_index     equ $0021aae4
record_choice_total     equ $0021abfa
record_choice_value_a   equ $0021abfc
record_choice_value_b   equ $0021abfe
existing_choice_helper  equ $00ffaca0

sum_record_choice_values:
        move.w  record_choice_index.l,d1
        addi.w  #$67,d1
        clr.w   d0
        move.b  (a1,d1.w),d0
        clr.w   d1
        move.b  $73(a1),d1
        bsr.w   existing_choice_helper
        move.w  d0,record_choice_value_a.l
        move.w  d1,record_choice_value_b.l
        add.w   d1,d0
        move.w  d0,record_choice_total.l
        rts
