; The record panel adds the current selection to a default or caller supplied base.
; COM_68.P +$72A4

        org     $00ff72a4

selection               equ     $ffced8
queue_word              equ     $ff31e8

com_68_queue_selection_word_72a4:
        move.w  #$53,d0
; The second entry keeps D0 from the caller.
.with_base:
        add.w   selection.l,d0
        bra.w   queue_word
