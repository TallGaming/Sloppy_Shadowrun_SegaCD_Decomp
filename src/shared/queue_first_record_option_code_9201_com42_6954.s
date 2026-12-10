; Shadowrun Sega CD -- queue first record option code 9201 com42 6954.
;
; Reference COM_42.P [0x6954,0x6964), 16 bytes.
; All 6 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ff6954

selected_record_option        equ     $00ffc718
queue_option_code             equ     $00ff3c7c

queue_first_record_option_code_9201_com42_6954:
        ; Combine the selected option with its display command.
        move.w  selected_record_option.l,d0
        lsl.w   #4,d0
        ori.w   #$9201,d0
        bra.w   queue_option_code

queue_first_record_option_code_9201_com42_6954_end:
        ifne    queue_first_record_option_code_9201_com42_6954_end-$00ff6964
        fail    "queue_first_record_option_code_9201_com42_6954 size changed"
        endif
