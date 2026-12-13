; Queue word $5C for the actor panel transition (finish exchange prompt).
; Actor menu call sites: +$6EDA.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff791a

finish_exchange_prompt_word     equ     $005c
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_finish_exchange_prompt_791a:
        move.w  #finish_exchange_prompt_word,d0
        bra.w   append_word_to_16_slot_queue
