; Calculate an action result from the acting record.
; COM_42.P [0x9E20,0x9E48); 40 bytes in 6 overlays.
; Add acting-record byte +$42 to an existing helper result, then call
; the matched two-entry record-table sum and subtract its second value.
; Publish at least one at $FFC4D0. The matched action calculation
; uses the same acting record and result. Helper effects are unproven.

        org     $00ff9e20

acting_record                  equ     $00ffc4ba
action_result                  equ     $00ffc4d0
query_acting_record_value      equ     $00ff9a4a
sum_record_table_values        equ     $00ff9902

calculate_acting_record_action_result:
        ; Combine the acting-record byte and helper result.
        movea.l   acting_record.l,a1
        clr.w     d0
        move.b    $42(a1),d0
        bsr.w     query_acting_record_value
        add.w     d1,d0
        ; Subtract the table sum and enforce a minimum of one.
        bsr.w     sum_record_table_values
        sub.w     d2,d0
        bmi.b     calculate_acting_record_action_result_set_minimum
        bne.b     calculate_acting_record_action_result_publish_result
calculate_acting_record_action_result_set_minimum:
        move.w    #$1,d0
calculate_acting_record_action_result_publish_result:
        move.w    d0,action_result.l
        rts

calculate_acting_record_action_result_end:
        ifne    calculate_acting_record_action_result_end-calculate_acting_record_action_result-$28
        fail    "calculate_acting_record_action_result size changed"
        endif
