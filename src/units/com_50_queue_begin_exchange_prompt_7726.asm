; Queue actor panel command $5B for the begin exchange prompt transition.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff7726

begin_exchange_prompt_word  equ     $005b
append_panel_word   equ     $00ff2f94

com_50_queue_begin_exchange_prompt_7726:
        ; The queue handler returns directly to the actor editor.
        move.w  #begin_exchange_prompt_word,d0
        bra.w   append_panel_word
