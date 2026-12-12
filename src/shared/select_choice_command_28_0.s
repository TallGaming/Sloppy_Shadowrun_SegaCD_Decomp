; Select command 0 of the pair for choice field $28. The tail uses the same relative offset in both layouts.
; COM_23.P +$73EA, COM_24.P +$73EA, COM_42.P +$7800, COM_43.P +$7800, COM_44.P +$7800, COM_53.P +$7800, COM_54.P +$7800, COM_74.P +$7800

        org     $00ff73ea

queue_choice_pair       equ     select_choice_command_28_0+$14

select_choice_command_28_0:
        clr.w   d0
        bra.b   queue_choice_pair
