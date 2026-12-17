; Clear the sequence word before entering the existing action loop.
; COM_11 only. The action selector reached this entry in the victory replay.

        org     $00ff44a0

action_sequence            equ     $0021ac18
enter_action_loop          equ     $00ff44b2

reset_action_sequence:
        clr.w    action_sequence.l
        bra.w    enter_action_loop
