; Queue actor panel command $42 for the enter exchange panel transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff7716

enter_exchange_panel_word  equ     $0042
append_panel_word   equ     $00ff2f94

com_50_queue_enter_exchange_panel_7716:
        ; The queue handler returns directly to the actor editor.
        move.w  #enter_exchange_panel_word,d0
        bra.w   append_panel_word
