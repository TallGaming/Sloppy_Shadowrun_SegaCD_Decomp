; Queue actor panel command $48 for the enter record category transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff7746

enter_record_category_word  equ     $0048
append_panel_word   equ     $00ff2f94

com_50_queue_enter_record_category_7746:
        ; The queue handler returns directly to the actor editor.
        move.w  #enter_record_category_word,d0
        bra.w   append_panel_word
