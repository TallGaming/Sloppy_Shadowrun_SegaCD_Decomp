; Queue actor panel command $38 for the enter slot panel transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff76ee

enter_slot_panel_word  equ     $0038
append_panel_word   equ     $00ff2f94

com_50_queue_enter_slot_panel_76ee:
        ; The queue handler returns directly to the actor editor.
        move.w  #enter_slot_panel_word,d0
        bra.w   append_panel_word
