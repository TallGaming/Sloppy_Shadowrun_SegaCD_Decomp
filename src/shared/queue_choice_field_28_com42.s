; Add the caller selection bit to the paired command index for task field $28.
; COM_42.P +$7814, COM_43.P +$7814, COM_44.P +$7814, COM_53.P +$7814, COM_54.P +$7814, COM_74.P +$7814

        org     $00ff7814

queue_choice_code       equ     $00ff3c7c

queue_choice_field_28_com42:
        clr.w   d1
        move.b  $28(a0),d1
        lsl.w   #1,d1
        addq.w  #8,d1
        add.w   d1,d0
        bra.w   queue_choice_code
