; Queue word $43 for the actor panel transition (leave exchange panel).
; Actor menu call sites: +$6EE8.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff790a

leave_exchange_panel_word     equ     $0043
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_leave_exchange_panel_790a:
        move.w  #leave_exchange_panel_word,d0
        bra.w   append_word_to_16_slot_queue
