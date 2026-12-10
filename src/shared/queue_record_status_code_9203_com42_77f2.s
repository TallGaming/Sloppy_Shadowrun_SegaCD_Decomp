; Shadowrun Sega CD -- queue a selected-record status display code.
;
; COM_42.P [0x77F2,0x7800), 14 bytes in six game images.
; Each occurrence has mapped direct callers in a mapped game function
; that reads the matched selected-record pointer. The queue helper is separate.

        org     $00ff77f2

queue_status_display_code     equ     $00ff3c7c

queue_record_status_code_9203_com42_77f2:
        ; Combine the task value with its selected-record status code.
        move.w  $1c(a0),d0
        lsl.w   #4,d0
        ori.w   #$9203,d0
        bra.w   queue_status_display_code

queue_record_status_code_9203_com42_77f2_end:
        ifne    queue_record_status_code_9203_com42_77f2_end-$00ff7800
        fail    "queue_record_status_code_9203_com42_77f2 size changed"
        endif
