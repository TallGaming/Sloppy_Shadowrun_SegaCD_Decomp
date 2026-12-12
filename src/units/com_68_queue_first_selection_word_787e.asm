; COM_68.P +$787E | 1 mapped copy.
; The list task allocates two command words per selection.
; Double the index and add the command base at +$28.

        org     $00ff787e

queue_word               equ     $00ff31e8
selection_index          equ     $00ffced8

queue_first_selection_word:
        move.w  selection_index.l,d0
        lsl.w   #$1,d0
        add.w   $28(a0),d0
        bra.w   queue_word
