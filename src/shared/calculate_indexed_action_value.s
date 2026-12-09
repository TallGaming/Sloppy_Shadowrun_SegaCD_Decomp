; Calculate an indexed action value from the acting record.
; COM_42.P [0xA056,0xA07C); 38 bytes in six overlays.
; Add the selected byte at record +$5E to the action adjustment, then
; publish the result. Record and index bounds remain unproven.

        org     $00ffa056

acting_record                  equ     $00ffc4ba
record_field_index             equ     $00ffc722
action_adjustment              equ     $00ffc72c
action_result                  equ     $00ffc4d0

calculate_indexed_action_value:
        ; Select the indexed field and add the adjustment.
        movea.l   acting_record.l,a1
        adda.l    #$5e,a1
        move.w    record_field_index.l,d0
        clr.w     d1
        move.b    (a1,d0.w),d1
        add.w     action_adjustment.l,d1
        move.w    d1,action_result.l
        rts

calculate_indexed_action_value_end:
        ifne    calculate_indexed_action_value_end-calculate_indexed_action_value-$26
        fail    "calculate_indexed_action_value size changed"
        endif
