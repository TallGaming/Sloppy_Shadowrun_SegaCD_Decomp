; Queue word $49 for the actor panel transition (leave record category).
; Actor menu call sites: +$6F9E.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff793a

leave_record_category_word     equ     $0049
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_leave_record_category_793a:
        move.w  #leave_record_category_word,d0
        bra.w   append_word_to_16_slot_queue
