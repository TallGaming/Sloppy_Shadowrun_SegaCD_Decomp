; Queue word $5B for the actor panel transition (begin exchange prompt).
; Actor menu call sites: +$6EA8.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff7912

begin_exchange_prompt_word     equ     $005b
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_begin_exchange_prompt_7912:
        move.w  #begin_exchange_prompt_word,d0
        bra.w   append_word_to_16_slot_queue
