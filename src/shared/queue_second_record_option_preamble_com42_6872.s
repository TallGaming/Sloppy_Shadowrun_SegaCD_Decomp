; Shadowrun Sega CD -- queue a selected-record option preamble.
;
; COM_42.P [0x6872,0x687E), 12 bytes in six game images.
; Each occurrence has mapped direct callers and tail-branches to the
; matched selected-record option-code routine. The queue helper is separate.

        org     $00ff6872

queue_option_preamble         equ     $00ff3c7c
queue_record_option_code      equ     $00ff6964

queue_second_record_option_preamble_com42_6872:
        ; Queue the preamble, then publish the selected-record option code.
        move.w  #$8002,d0
        bsr.w   queue_option_preamble
        bra.w   queue_record_option_code

queue_second_record_option_preamble_com42_6872_end:
        ifne    queue_second_record_option_preamble_com42_6872_end-$00ff687e
        fail    "queue_second_record_option_preamble_com42_6872 size changed"
        endif
