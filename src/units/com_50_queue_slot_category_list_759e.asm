; Queue actor panel command $3F for the slot category list transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff759e

slot_category_list_word  equ     $003f
append_panel_word   equ     $00ff2f94

com_50_queue_slot_category_list_759e:
        ; The queue handler returns directly to the actor editor.
        move.w  #slot_category_list_word,d0
        bra.w   append_panel_word
