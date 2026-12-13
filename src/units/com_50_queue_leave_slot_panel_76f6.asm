; Queue actor panel command $39 for the leave slot panel transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff76f6

leave_slot_panel_word  equ     $0039
append_panel_word   equ     $00ff2f94

com_50_queue_leave_slot_panel_76f6:
        ; The queue handler returns directly to the actor editor.
        move.w  #leave_slot_panel_word,d0
        bra.w   append_panel_word
