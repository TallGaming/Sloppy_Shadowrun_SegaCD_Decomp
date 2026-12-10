; Queue the selected-record bit-choice action.
; COM_10.P [0x5288,0x5294); 12 bytes in 30 game images.
; Publish mode $8001 and branch to the existing task-mode handler.
; The same mapped selection caller builds the matched bit-option list.

        org     $00ff5288

publish_selection_mode         equ     $00ff2f94
publish_task_action            equ     $00ff294c

queue_record_bit_choice_action:
        ; Publish the bit-choice action mode.
        move.w    #$8001,d0
        bsr.w     publish_selection_mode
        bra.w     publish_task_action

queue_record_bit_choice_action_end:
        ifne    queue_record_bit_choice_action_end-queue_record_bit_choice_action-$c
        fail    "queue_record_bit_choice_action size changed"
        endif
