; Add the caller selection bit to the paired command index for task field $29.
; COM_42.P +$7824, COM_43.P +$7824, COM_44.P +$7824, COM_53.P +$7824, COM_54.P +$7824, COM_74.P +$7824

        org     $00ff7824

queue_choice_code       equ     $00ff3c7c

queue_choice_field_29_com42:
        clr.w   d1
        move.b  $29(a0),d1
        lsl.w   #1,d1
        addi.w  #14,d1
        add.w   d1,d0
        bra.w   queue_choice_code
