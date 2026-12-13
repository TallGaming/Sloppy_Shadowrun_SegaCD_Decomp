; Queue actor panel command $4B for the leave option details transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff775e

leave_option_details_word  equ     $004b
append_panel_word   equ     $00ff2f94

com_50_queue_leave_option_details_775e:
        ; The queue handler returns directly to the actor editor.
        move.w  #leave_option_details_word,d0
        bra.w   append_panel_word
