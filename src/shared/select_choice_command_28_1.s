; Select command 1 of the pair for choice field $28. The tail uses the same relative offset in both layouts.
; COM_23.P +$73EE, COM_24.P +$73EE, COM_42.P +$7804, COM_43.P +$7804, COM_44.P +$7804, COM_53.P +$7804, COM_54.P +$7804, COM_74.P +$7804

        org     $00ff73ee

queue_choice_pair       equ     select_choice_command_28_1+$10

select_choice_command_28_1:
        move.w  #1,d0
        bra.b   queue_choice_pair
