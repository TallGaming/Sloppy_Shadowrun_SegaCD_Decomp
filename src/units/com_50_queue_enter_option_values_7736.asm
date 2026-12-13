; Queue actor panel command $46 for the enter option values transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff7736

enter_option_values_word  equ     $0046
append_panel_word   equ     $00ff2f94

com_50_queue_enter_option_values_7736:
        ; The queue handler returns directly to the actor editor.
        move.w  #enter_option_values_word,d0
        bra.w   append_panel_word
