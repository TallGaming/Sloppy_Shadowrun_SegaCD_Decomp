; Select command 1 of the pair for choice field $29. The tail uses the same relative offset in both layouts.
; COM_23.P +$73F8, COM_24.P +$73F8, COM_42.P +$780E, COM_43.P +$780E, COM_44.P +$780E, COM_53.P +$780E, COM_54.P +$780E, COM_74.P +$780E

        org     $00ff73f8

queue_choice_pair       equ     select_choice_command_29_1+$16

select_choice_command_29_1:
        move.w  #1,d0
        bra.b   queue_choice_pair
