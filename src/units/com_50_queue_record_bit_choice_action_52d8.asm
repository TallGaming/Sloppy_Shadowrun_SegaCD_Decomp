; Queue the selected-record bit-choice action.
; COM_50.P [0x52D8,0x52E4); 12 bytes.
; Publish mode $8001 and branch to the existing task-mode handler.
; The same mapped selection caller builds the matched bit-option list.

        org     $00ff52d8

publish_selection_mode         equ     $00ff2f94
publish_task_action            equ     $00ff294c

com_50_queue_record_bit_choice_action_52d8:
        ; Publish the bit-choice action mode.
        move.w    #$8001,d0
        bsr.w     publish_selection_mode
        bra.w     publish_task_action

com_50_queue_record_bit_choice_action_52d8_end:
        ifne    com_50_queue_record_bit_choice_action_52d8_end-com_50_queue_record_bit_choice_action_52d8-$c
        fail    "com_50_queue_record_bit_choice_action_52d8 size changed"
        endif
