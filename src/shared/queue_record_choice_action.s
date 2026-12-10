; Queue the selected-record choice action.
; COM_10.P [0x5350,0x535C); 12 bytes in 30 game images.
; Publish mode $8002 and branch to the existing task-mode handler.
; The same mapped selection caller builds the matched record-option list.

        org     $00ff5350

publish_selection_mode         equ     $00ff2f94
publish_task_action            equ     $00ff294c

queue_record_choice_action:
        ; Publish the record-choice action mode.
        move.w    #$8002,d0
        bsr.w     publish_selection_mode
        bra.w     publish_task_action

queue_record_choice_action_end:
        ifne    queue_record_choice_action_end-queue_record_choice_action-$c
        fail    "queue_record_choice_action size changed"
        endif
