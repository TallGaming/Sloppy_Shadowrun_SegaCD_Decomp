; COM_68 publishes the active turn option directly as a full word.
; COM_68.P +$9F8A

        org     $00ff9f8a

turn_option             equ     $0021aae4
option_word             equ     $00ffc3a0
option_flags            equ     $00ffc353

com_68_publish_turn_option_9f8a:
        move.w  turn_option.l,d0
        move.w  d0,option_word.l
        bset    #4,option_flags.l
        rts
