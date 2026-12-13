; Queue word $4A for the actor panel transition (enter option details).
; Actor menu call sites: +$6FAA.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff7942

enter_option_details_word     equ     $004a
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_enter_option_details_7942:
        move.w  #enter_option_details_word,d0
        bra.w   append_word_to_16_slot_queue
