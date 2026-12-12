; Select command 0 of the pair for choice field $29. The tail uses the same relative offset in both layouts.
; COM_23.P +$73F4, COM_24.P +$73F4, COM_42.P +$780A, COM_43.P +$780A, COM_44.P +$780A, COM_53.P +$780A, COM_54.P +$780A, COM_74.P +$780A

        org     $00ff73f4

queue_choice_pair       equ     select_choice_command_29_0+$1a

select_choice_command_29_0:
        clr.w   d0
        bra.b   queue_choice_pair
