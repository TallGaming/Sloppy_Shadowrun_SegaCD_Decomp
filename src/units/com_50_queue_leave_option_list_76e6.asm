; Queue actor panel command $2F for the leave option list transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff76e6

leave_option_list_word  equ     $002f
append_panel_word   equ     $00ff2f94

com_50_queue_leave_option_list_76e6:
        ; The queue handler returns directly to the actor editor.
        move.w  #leave_option_list_word,d0
        bra.w   append_panel_word
