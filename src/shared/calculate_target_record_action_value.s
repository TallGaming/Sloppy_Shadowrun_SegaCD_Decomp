; Calculate an action value from the target record.
; COM_42.P [0x9F3A,0x9F70); 54 bytes in 6 overlays.
; Use the preset word at $FFC732 when nonzero; otherwise select target
; record byte +$40 or +$45 according to $FFC724. Add the result from
; the existing acting-record helper and publish it at $FFC4D0. The
; matched action-value path uses the same records and result location.

        org     $00ff9f3a

preset_action_value            equ     $00ffc732
target_action_record           equ     $00ffc4c0
target_field_selector          equ     $00ffc724
acting_record                  equ     $00ffc4ba
action_result                  equ     $00ffc4d0
query_acting_record_value      equ     $00ff9a14

calculate_target_record_action_value:
        ; Choose the preset value or the selected target record field.
        move.w    preset_action_value.l,d0
        bne.b     calculate_target_record_action_value_add_acting_record_value
        movea.l   target_action_record.l,a2
        clr.w     d0
        tst.w     target_field_selector.l
        beq.b     calculate_target_record_action_value_select_field_45
        move.b    $40(a2),d0
        bra.b     calculate_target_record_action_value_add_acting_record_value
calculate_target_record_action_value_select_field_45:
        move.b    $45(a2),d0
calculate_target_record_action_value_add_acting_record_value:
        ; Add the acting-record helper result and publish the value.
        movea.l   acting_record.l,a1
        bsr.w     query_acting_record_value
        add.w     d1,d0
        move.w    d0,action_result.l
        rts

calculate_target_record_action_value_end:
        ifne    calculate_target_record_action_value_end-calculate_target_record_action_value-$36
        fail    "calculate_target_record_action_value size changed"
        endif
