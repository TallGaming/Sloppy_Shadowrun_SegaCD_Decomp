; Queue actor panel command $5D for the single row slot menu transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff7706

single_row_slot_menu_word  equ     $005d
append_panel_word   equ     $00ff2f94

com_50_queue_single_row_slot_menu_7706:
        ; The queue handler returns directly to the actor editor.
        move.w  #single_row_slot_menu_word,d0
        bra.w   append_panel_word
