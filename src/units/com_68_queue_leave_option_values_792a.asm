; Queue word $47 for the actor panel transition (leave option values).
; Actor menu call sites: +$6F64.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff792a

leave_option_values_word     equ     $0047
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_leave_option_values_792a:
        move.w  #leave_option_values_word,d0
        bra.w   append_word_to_16_slot_queue
