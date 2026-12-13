; Queue word $59 for the actor panel transition (two row slot menu).
; Actor menu call sites: +$6DB2.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff78ea

two_row_slot_menu_word     equ     $0059
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_two_row_slot_menu_78ea:
        move.w  #two_row_slot_menu_word,d0
        bra.w   append_word_to_16_slot_queue
