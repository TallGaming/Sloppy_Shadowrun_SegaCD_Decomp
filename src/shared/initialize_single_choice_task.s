; Initialize a one-choice record task.
; COM_10.P [0x75B2,0x75C6); 20 bytes in 31 game images.
; Clear the selection and set task words +$28 and +$2A to the
; original one-choice mode and count. This is adjacent to the matched
; two-choice and three-choice task initializers.

        org     $00ff75b2

selected_option                equ     $00ffced4

initialize_single_choice_task:
        ; Initialize the one-choice task.
        clr.w     selected_option.l
        move.w    #$4c,$28(a0)
        move.w    #$1,$2a(a0)
        rts

initialize_single_choice_task_end:
        ifne    initialize_single_choice_task_end-initialize_single_choice_task-$14
        fail    "initialize_single_choice_task size changed"
        endif
