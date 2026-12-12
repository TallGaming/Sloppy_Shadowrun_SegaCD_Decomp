; Scale the selected action index for the two word-table calculations.
; COM_23.P +$8D7A, COM_24.P +$8D7A

        org     $00ff8d7a

action_index            equ     $00ffc3ca

get_action_word_offset_com23:
        move.w  action_index.l,d1
        lsl.w   #1,d1
        rts
