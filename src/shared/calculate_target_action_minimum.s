; Calculate a target action value with a minimum of two.
; COM_42.P [0x9CCC,0x9CF2); 38 bytes in six overlays.
; The matched action path uses the target record, the record-table sum
; and the value at $FFC54E. The helper and record bounds remain unproven.

        org     $00ff9ccc

target_action_record           equ     $00ffc4c0
base_action_value              equ     $00ffc54e
action_result                  equ     $00ffc4d0
sum_record_table_values        equ     $00ff9902

calculate_target_action_minimum:
        ; Subtract the target record's table value.
        movea.l   target_action_record.l,a1
        bsr.w     sum_record_table_values
        move.w    base_action_value.l,d0
        sub.w     d1,d0
        ; Publish at least two, including when subtraction is negative.
        bmi.b     calculate_target_action_minimum_set_minimum
        cmpi.w    #$2,d0
        bcc.b     calculate_target_action_minimum_publish
calculate_target_action_minimum_set_minimum:
        move.w    #$2,d0
calculate_target_action_minimum_publish:
        move.w    d0,action_result.l
        rts

calculate_target_action_minimum_end:
        ifne    calculate_target_action_minimum_end-calculate_target_action_minimum-$26
        fail    "calculate_target_action_minimum size changed"
        endif
