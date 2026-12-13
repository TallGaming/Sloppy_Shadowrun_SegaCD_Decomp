; Queue word $46 for the actor panel transition (enter option values).
; Actor menu call sites: +$6F48.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff7922

enter_option_values_word     equ     $0046
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_enter_option_values_7922:
        move.w  #enter_option_values_word,d0
        bra.w   append_word_to_16_slot_queue
