; Queue word $4B for the actor panel transition (leave option details).
; Actor menu call sites: +$6FC6.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff794a

leave_option_details_word     equ     $004b
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_leave_option_details_794a:
        move.w  #leave_option_details_word,d0
        bra.w   append_word_to_16_slot_queue
