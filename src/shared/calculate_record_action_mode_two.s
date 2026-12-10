; Calculate a record action value in mode two.
; COM_23.P [0x8C60,0x8C72); 18 bytes in 8 game images.
; Set mode two and call the existing action-value helper. Restore D2,
; D3 and A2 before returning. Matched record-action calculations call
; this wrapper.

        org     $00ff8c60

calculate_record_action_value  equ     $00ff8ce2

calculate_record_action_mode_two:
        ; Call the record-action helper with mode two.
        movem.l   d2-d3/a2,-(a7)
        move.b    #$2,d1
        bsr.w     calculate_record_action_value
        movem.l   (a7)+,d2-d3/a2
        rts

calculate_record_action_mode_two_end:
        ifne    calculate_record_action_mode_two_end-calculate_record_action_mode_two-$12
        fail    "calculate_record_action_mode_two size changed"
        endif
