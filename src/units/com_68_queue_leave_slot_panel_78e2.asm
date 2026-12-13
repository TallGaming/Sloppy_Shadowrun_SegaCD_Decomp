; Queue word $39 for the actor panel transition (leave slot panel).
; Actor menu call sites: +$6DFC.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff78e2

leave_slot_panel_word     equ     $0039
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_leave_slot_panel_78e2:
        move.w  #leave_slot_panel_word,d0
        bra.w   append_word_to_16_slot_queue
