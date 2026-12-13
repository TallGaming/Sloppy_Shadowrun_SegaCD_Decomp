; Queue actor panel command $4A for the enter option details transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff7756

enter_option_details_word  equ     $004a
append_panel_word   equ     $00ff2f94

com_50_queue_enter_option_details_7756:
        ; The queue handler returns directly to the actor editor.
        move.w  #enter_option_details_word,d0
        bra.w   append_panel_word
