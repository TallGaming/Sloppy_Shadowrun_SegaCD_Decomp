; COM_42.P +$7FB4 | 6 mapped copies.
; Read the two active slot bits. Only active slots receive command 2,
; which ends the indexed transition after the reverse phase.

        org     $00ff7fb4

scene_flags              equ     $00ffbe9e
first_command            equ     $00ffbea0
second_command           equ     $00ffbea1

request_active_scene_transitions:
        btst.b  #$0,scene_flags.l
        beq.b   check_second
        move.b  #$2,first_command.l

check_second:
        btst.b  #$1,scene_flags.l
        beq.b   done
        move.b  #$2,second_command.l

done:
        rts
