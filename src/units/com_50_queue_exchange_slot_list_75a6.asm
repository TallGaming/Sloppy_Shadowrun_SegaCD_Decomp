; Queue actor panel command $44 for the exchange slot list transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff75a6

exchange_slot_list_word  equ     $0044
append_panel_word   equ     $00ff2f94

com_50_queue_exchange_slot_list_75a6:
        ; The queue handler returns directly to the actor editor.
        move.w  #exchange_slot_list_word,d0
        bra.w   append_panel_word
