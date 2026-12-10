; Initialize a three-choice record task.
; COM_10.P [0x755E,0x7574); 22 bytes in 31 game images.
; Restore task word +$48 as the selection and set task words +$28 and
; +$2A to the original three-choice mode and count.

        org     $00ff755e

selected_option                equ     $00ffced4

initialize_three_choice_task:
        ; Restore the selection and initialize three choices.
        move.w    $48(a0),selected_option.l
        move.w    #$8,$28(a0)
        move.w    #$3,$2a(a0)
        rts

initialize_three_choice_task_end:
        ifne    initialize_three_choice_task_end-initialize_three_choice_task-$16
        fail    "initialize_three_choice_task size changed"
        endif
