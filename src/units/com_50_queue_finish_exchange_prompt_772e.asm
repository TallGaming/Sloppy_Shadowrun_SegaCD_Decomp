; Queue actor panel command $5C for the finish exchange prompt transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff772e

finish_exchange_prompt_word  equ     $005c
append_panel_word   equ     $00ff2f94

com_50_queue_finish_exchange_prompt_772e:
        ; The queue handler returns directly to the actor editor.
        move.w  #finish_exchange_prompt_word,d0
        bra.w   append_panel_word
