; Queue the selected-record bit-choice action.
; COM_68.P [0x558E,0x559A); 12 bytes.
; Publish mode $8001 and branch to the existing task-mode handler.
; The same mapped selection caller builds the matched bit-option list.

        org     $00ff558e

publish_selection_mode         equ     $00ff31e8
publish_task_action            equ     $00ff29a8

com_68_queue_record_bit_choice_action_558e:
        ; Publish the bit-choice action mode.
        move.w    #$8001,d0
        bsr.w     publish_selection_mode
        bra.w     publish_task_action

com_68_queue_record_bit_choice_action_558e_end:
        ifne    com_68_queue_record_bit_choice_action_558e_end-com_68_queue_record_bit_choice_action_558e-$c
        fail    "com_68_queue_record_bit_choice_action_558e size changed"
        endif
