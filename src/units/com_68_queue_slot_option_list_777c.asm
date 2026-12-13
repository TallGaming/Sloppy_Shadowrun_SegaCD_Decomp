; Queue word $3E for the actor panel transition (slot option list).
; Actor menu call sites: +$6E16.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff777c

slot_option_list_word     equ     $003e
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_slot_option_list_777c:
        move.w  #slot_option_list_word,d0
        bra.w   append_word_to_16_slot_queue
