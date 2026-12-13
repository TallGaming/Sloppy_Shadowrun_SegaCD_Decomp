; Queue actor panel command $47 for the leave option values transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff773e

leave_option_values_word  equ     $0047
append_panel_word   equ     $00ff2f94

com_50_queue_leave_option_values_773e:
        ; The queue handler returns directly to the actor editor.
        move.w  #leave_option_values_word,d0
        bra.w   append_panel_word
