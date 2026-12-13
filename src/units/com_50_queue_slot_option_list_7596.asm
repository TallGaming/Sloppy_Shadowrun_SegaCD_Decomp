; Queue actor panel command $3E for the slot option list transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff7596

slot_option_list_word  equ     $003e
append_panel_word   equ     $00ff2f94

com_50_queue_slot_option_list_7596:
        ; The queue handler returns directly to the actor editor.
        move.w  #slot_option_list_word,d0
        bra.w   append_panel_word
