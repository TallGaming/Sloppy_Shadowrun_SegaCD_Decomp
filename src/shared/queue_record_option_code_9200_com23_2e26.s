; Shadowrun Sega CD -- queue a selected-record option display code.
;
; COM_23.P [0x2E26,0x2E3A), 20 bytes in two game images.
; Both occurrences have mapped direct callers. Their option-index word
; is used by a mapped game function that also uses the matched selected
; record and record-option buffer. The queue helper remains separate.

        org     $00ff2e26

record_option_index           equ     $00ffc61c
queue_action_display_code    equ     $00ff36da

queue_record_option_code_9200_com23_2e26:
        ; Combine the selected option and task field with its display code.
        move.w  record_option_index.l,d0
        lsl.w   #4,d0
        or.w    $8(a0),d0
        ori.w   #$9200,d0
        bra.w   queue_action_display_code

queue_record_option_code_9200_com23_2e26_end:
        ifne    queue_record_option_code_9200_com23_2e26_end-$00ff2e3a
        fail    "queue_record_option_code_9200_com23_2e26 size changed"
        endif
