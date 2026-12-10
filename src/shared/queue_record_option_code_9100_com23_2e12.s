; Shadowrun Sega CD -- queue a selected-record option display code.
;
; COM_23.P [0x2E12,0x2E26), 20 bytes in two game images.
; Both occurrences have mapped direct callers. Their option-index word
; is used by a mapped game function that also uses the matched selected
; record and record-option buffer. The queue helper remains separate.

        org     $00ff2e12

record_option_index           equ     $00ffc61c
queue_action_display_code    equ     $00ff36da

queue_record_option_code_9100_com23_2e12:
        ; Combine the selected option and task field with its display code.
        move.w  record_option_index.l,d0
        lsl.w   #4,d0
        or.w    $8(a0),d0
        ori.w   #$9100,d0
        bra.w   queue_action_display_code

queue_record_option_code_9100_com23_2e12_end:
        ifne    queue_record_option_code_9100_com23_2e12_end-$00ff2e26
        fail    "queue_record_option_code_9100_com23_2e12 size changed"
        endif
