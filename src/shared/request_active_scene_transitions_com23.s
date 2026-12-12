; COM_23.P +$7B9E | 2 mapped copies.
; The dialogue task tests the two active scene bits.
; Set command 2 for each active slot to finish its transition.

        org     $00ff7b9e

scene_flags              equ     $00ffbd9e
first_command            equ     $00ffbda0
second_command           equ     $00ffbda1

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
