; Queue actor panel command $5A for the finish slot menu transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff770e

finish_slot_menu_word  equ     $005a
append_panel_word   equ     $00ff2f94

com_50_queue_finish_slot_menu_770e:
        ; The queue handler returns directly to the actor editor.
        move.w  #finish_slot_menu_word,d0
        bra.w   append_panel_word
