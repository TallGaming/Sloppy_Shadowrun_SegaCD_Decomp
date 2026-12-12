; Add the caller selection bit to the paired command index for task field $29.
; COM_23.P +$740E, COM_24.P +$740E

        org     $00ff740e

queue_choice_code       equ     $00ff36da

queue_choice_field_29_com23:
        clr.w   d1
        move.b  $29(a0),d1
        lsl.w   #1,d1
        addi.w  #14,d1
        add.w   d1,d0
        bra.w   queue_choice_code
