; Queue actor panel command $43 for the leave exchange panel transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff771e

leave_exchange_panel_word  equ     $0043
append_panel_word   equ     $00ff2f94

com_50_queue_leave_exchange_panel_771e:
        ; The queue handler returns directly to the actor editor.
        move.w  #leave_exchange_panel_word,d0
        bra.w   append_panel_word
