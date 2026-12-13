; Queue word $44 for the actor panel transition (exchange slot list).
; Actor menu call sites: +$6F02.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff778c

exchange_slot_list_word     equ     $0044
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_exchange_slot_list_778c:
        move.w  #exchange_slot_list_word,d0
        bra.w   append_word_to_16_slot_queue
