; Queue actor panel command $49 for the leave record category transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff774e

leave_record_category_word  equ     $0049
append_panel_word   equ     $00ff2f94

com_50_queue_leave_record_category_774e:
        ; The queue handler returns directly to the actor editor.
        move.w  #leave_record_category_word,d0
        bra.w   append_panel_word
