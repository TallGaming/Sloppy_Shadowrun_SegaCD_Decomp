; Queue actor panel command $59 for the two row slot menu transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff76fe

two_row_slot_menu_word  equ     $0059
append_panel_word   equ     $00ff2f94

com_50_queue_two_row_slot_menu_76fe:
        ; The queue handler returns directly to the actor editor.
        move.w  #two_row_slot_menu_word,d0
        bra.w   append_panel_word
