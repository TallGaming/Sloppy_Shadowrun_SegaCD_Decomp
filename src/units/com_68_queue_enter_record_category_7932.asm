; Queue word $48 for the actor panel transition (enter record category).
; Actor menu call sites: +$6F78.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff7932

enter_record_category_word     equ     $0048
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_enter_record_category_7932:
        move.w  #enter_record_category_word,d0
        bra.w   append_word_to_16_slot_queue
