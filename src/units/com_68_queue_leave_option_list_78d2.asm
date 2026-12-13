; Queue word $2F for the actor panel transition (leave option list).
; Actor menu call sites: +$6D54, +$6D64, +$6E9C, +$6F40, +$6F70.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff78d2

leave_option_list_word     equ     $002f
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_leave_option_list_78d2:
        move.w  #leave_option_list_word,d0
        bra.w   append_word_to_16_slot_queue
