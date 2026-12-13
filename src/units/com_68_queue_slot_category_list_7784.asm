; Queue word $3F for the actor panel transition (slot category list).
; Actor menu call sites: +$6E5A.
; D0.W selects the command. The queue routine returns to the panel controller.

        org     $00ff7784

slot_category_list_word     equ     $003f
append_word_to_16_slot_queue     equ     $00ff31e8

com_68_queue_slot_category_list_7784:
        move.w  #slot_category_list_word,d0
        bra.w   append_word_to_16_slot_queue
