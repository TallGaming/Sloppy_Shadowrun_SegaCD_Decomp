; Shadowrun Sega CD -- sum values in the action-result buffer.
;
; Reference COM_23.P [0x5ED2,0x5EE6), 20 bytes; 2 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing sum_record_pool_bytes path.
; Relative helper targets are verified at each mapped occurrence.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5ed2

action_result_buffer                    equ     $00ffc356

sum_action_result_values_com_23_5ed2:
        ; Start at the record pool with a zero sum.
        lea.l     action_result_buffer.l,a2
        clr.w     d0
sum_action_result_values_com_23_5ed2_next_byte:
        ; Accumulate one byte unless it is the terminator.
        cmpi.b    #$ff,(a2)
        beq.b     sum_action_result_values_com_23_5ed2_done
        add.b     (a2)+,d0
        bra.b     sum_action_result_values_com_23_5ed2_next_byte
sum_action_result_values_com_23_5ed2_done:
        rts

sum_action_result_values_com_23_5ed2_end:
        ifne    sum_action_result_values_com_23_5ed2_end-sum_action_result_values_com_23_5ed2-$14
        fail    "sum_action_result_values_com_23_5ed2 size changed"
        endif
