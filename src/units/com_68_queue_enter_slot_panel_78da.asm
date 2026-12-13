; Queue word $38 for the actor panel transition (enter slot panel).
; Actor menu call sites: +$6D6C.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff78da

enter_slot_panel_word     equ     $0038
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_enter_slot_panel_78da:
        move.w  #enter_slot_panel_word,d0
        bra.w   append_word_to_16_slot_queue
