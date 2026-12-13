; The record panel adds the current selection to a default or caller supplied base.
; COM_50.P +$70A8

        org     $00ff70a8

selection               equ     $ffced4
queue_word              equ     $ff2f94

com_50_queue_selection_word_70a8:
        move.w  #$53,d0
; The second entry keeps D0 from the caller.
.with_base:
        add.w   selection.l,d0
        bra.w   queue_word
