; Shadowrun Sega CD -- queue first record option code 9101 com42 6944.
;
; Reference COM_42.P [0x6944,0x6954), 16 bytes.
; All 6 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ff6944

selected_record_option        equ     $00ffc718
queue_option_code             equ     $00ff3c7c

queue_first_record_option_code_9101_com42_6944:
        ; Combine the selected option with its display command.
        move.w  selected_record_option.l,d0
        lsl.w   #4,d0
        ori.w   #$9101,d0
        bra.w   queue_option_code

queue_first_record_option_code_9101_com42_6944_end:
        ifne    queue_first_record_option_code_9101_com42_6944_end-$00ff6954
        fail    "queue_first_record_option_code_9101_com42_6944 size changed"
        endif
