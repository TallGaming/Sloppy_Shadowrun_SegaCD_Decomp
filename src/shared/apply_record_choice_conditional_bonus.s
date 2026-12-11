; Add two to D0 when this choice has type two and the game flag is set.
; The matched choice-value routine supplies the record in A2.
; COM_10.P [0xACA0,0xACB4); 20 bytes in 30 verified copies.

        org     $00ffaca0

choice_bonus_flag       equ     $00ffbd16

apply_record_choice_conditional_bonus:
        cmpi.b  #2,$44(a2)
        bne.b   .done
        tst.b   choice_bonus_flag.l
        beq.b   .done
        addq.w  #2,d0
.done:
        rts

apply_record_choice_conditional_bonus_end:
        ifne    apply_record_choice_conditional_bonus_end-apply_record_choice_conditional_bonus-$14
        fail    "apply_record_choice_conditional_bonus size changed"
        endif
