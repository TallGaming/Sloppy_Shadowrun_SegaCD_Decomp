; Queue the selected-record choice action.
; COM_50.P [0x53A0,0x53AC); 12 bytes.
; Publish mode $8002 and branch to the existing task-mode handler.
; The same mapped selection caller builds the matched record-option list.

        org     $00ff53a0

publish_selection_mode         equ     $00ff2f94
publish_task_action            equ     $00ff294c

com_50_queue_record_choice_action_53a0:
        ; Publish the record-choice action mode.
        move.w    #$8002,d0
        bsr.w     publish_selection_mode
        bra.w     publish_task_action

com_50_queue_record_choice_action_53a0_end:
        ifne    com_50_queue_record_choice_action_53a0_end-com_50_queue_record_choice_action_53a0-$c
        fail    "com_50_queue_record_choice_action_53a0 size changed"
        endif
