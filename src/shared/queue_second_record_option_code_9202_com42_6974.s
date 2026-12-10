; Shadowrun Sega CD -- queue second record option code 9202 com42 6974.
;
; Reference COM_42.P [0x6974,0x6984), 16 bytes.
; All 6 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ff6974

selected_record_option        equ     $00ffc71a
queue_option_code             equ     $00ff3c7c

queue_second_record_option_code_9202_com42_6974:
        ; Combine the selected option with its display command.
        move.w  selected_record_option.l,d0
        lsl.w   #4,d0
        ori.w   #$9202,d0
        bra.w   queue_option_code

queue_second_record_option_code_9202_com42_6974_end:
        ifne    queue_second_record_option_code_9202_com42_6974_end-$00ff6984
        fail    "queue_second_record_option_code_9202_com42_6974 size changed"
        endif
