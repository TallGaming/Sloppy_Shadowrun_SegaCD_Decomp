; Add the caller selection bit to the paired command index for task field $28.
; COM_23.P +$73FE, COM_24.P +$73FE

        org     $00ff73fe

queue_choice_code       equ     $00ff36da

queue_choice_field_28_com23:
        clr.w   d1
        move.b  $28(a0),d1
        lsl.w   #1,d1
        addq.w  #8,d1
        add.w   d1,d0
        bra.w   queue_choice_code
