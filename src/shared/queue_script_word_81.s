; Build the scene command word from the low byte of the current argument.
; COM_10.P +$1C52

        org     $00ff1c52

queue_word              equ     $ff2f94

queue_script_word_81:
        andi.w  #$ff,d0
        ori.w   #$8100,d0
        bra.w   queue_word
