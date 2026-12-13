; Queue word $5D for the actor panel transition (single row slot menu).
; Actor menu call sites: +$6D96.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff78f2

single_row_slot_menu_word     equ     $005d
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_single_row_slot_menu_78f2:
        move.w  #single_row_slot_menu_word,d0
        bra.w   append_word_to_16_slot_queue
