; Queue word $5A for the actor panel transition (finish slot menu).
; Actor menu call sites: +$6DCA.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff78fa

finish_slot_menu_word     equ     $005a
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_finish_slot_menu_78fa:
        move.w  #finish_slot_menu_word,d0
        bra.w   append_word_to_16_slot_queue
