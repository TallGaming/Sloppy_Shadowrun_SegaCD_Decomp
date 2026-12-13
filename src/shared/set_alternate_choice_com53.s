; Script slot $42 selects the alternate choice row and sets choice type 2.
; COM_53.P +$27C4

        org     $00ff27c4

alternate_row           equ     $ffc73c
choice_type             equ     $ffc4a4

set_alternate_choice_com53:
        move.w  d0,alternate_row.l
        move.w  #2,choice_type.l
        bra.w   .done

; Preserve all intervening code and data. Only the return belongs here.
        ds.b    22748
.done:
        rts
