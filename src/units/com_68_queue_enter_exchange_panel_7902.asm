; Queue word $42 for the actor panel transition (enter exchange panel).
; Actor menu call sites: +$6EA4.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff7902

enter_exchange_panel_word     equ     $0042
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_enter_exchange_panel_7902:
        move.w  #enter_exchange_panel_word,d0
        bra.w   append_word_to_16_slot_queue
