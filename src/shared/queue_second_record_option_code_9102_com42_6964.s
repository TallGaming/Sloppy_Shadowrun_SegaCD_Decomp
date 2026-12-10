; Shadowrun Sega CD -- queue second record option code 9102 com42 6964.
;
; Reference COM_42.P [0x6964,0x6974), 16 bytes.
; All 6 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ff6964

selected_record_option        equ     $00ffc71a
queue_option_code             equ     $00ff3c7c

queue_second_record_option_code_9102_com42_6964:
        ; Combine the selected option with its display command.
        move.w  selected_record_option.l,d0
        lsl.w   #4,d0
        ori.w   #$9102,d0
        bra.w   queue_option_code

queue_second_record_option_code_9102_com42_6964_end:
        ifne    queue_second_record_option_code_9102_com42_6964_end-$00ff6974
        fail    "queue_second_record_option_code_9102_com42_6964 size changed"
        endif
