; Queue the selected-record choice action.
; COM_68.P [0x5656,0x5662); 12 bytes.
; Publish mode $8002 and branch to the existing task-mode handler.
; The same mapped selection caller builds the matched record-option list.

        org     $00ff5656

publish_selection_mode         equ     $00ff31e8
publish_task_action            equ     $00ff29a8

com_68_queue_record_choice_action_5656:
        ; Publish the record-choice action mode.
        move.w    #$8002,d0
        bsr.w     publish_selection_mode
        bra.w     publish_task_action

com_68_queue_record_choice_action_5656_end:
        ifne    com_68_queue_record_choice_action_5656_end-com_68_queue_record_choice_action_5656-$c
        fail    "com_68_queue_record_choice_action_5656 size changed"
        endif
