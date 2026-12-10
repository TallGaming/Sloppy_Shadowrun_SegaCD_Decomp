; Shadowrun Sega CD -- queue a selected-record option preamble.
;
; COM_42.P [0x679E,0x67AA), 12 bytes in six game images.
; Each occurrence has mapped direct callers and tail-branches to the
; matched selected-record option-code routine. The queue helper is separate.

        org     $00ff679e

queue_option_preamble         equ     $00ff3c7c
queue_record_option_code      equ     $00ff6944

queue_first_record_option_preamble_com42_679e:
        ; Queue the preamble, then publish the selected-record option code.
        move.w  #$8001,d0
        bsr.w   queue_option_preamble
        bra.w   queue_record_option_code

queue_first_record_option_preamble_com42_679e_end:
        ifne    queue_first_record_option_preamble_com42_679e_end-$00ff67aa
        fail    "queue_first_record_option_preamble_com42_679e size changed"
        endif
