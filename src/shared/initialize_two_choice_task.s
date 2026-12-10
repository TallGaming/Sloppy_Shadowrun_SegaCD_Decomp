; Initialize a two-choice record task.
; COM_10.P [0x759C,0x75B2); 22 bytes in 31 game images.
; Restore task word +$4C as the selection and set task words +$28 and
; +$2A to the original two-choice mode and count.

        org     $00ff759c

selected_option                equ     $00ffced4

initialize_two_choice_task:
        ; Restore the selection and initialize two choices.
        move.w    $4c(a0),selected_option.l
        move.w    #$3a,$28(a0)
        move.w    #$2,$2a(a0)
        rts

initialize_two_choice_task_end:
        ifne    initialize_two_choice_task_end-initialize_two_choice_task-$16
        fail    "initialize_two_choice_task size changed"
        endif
