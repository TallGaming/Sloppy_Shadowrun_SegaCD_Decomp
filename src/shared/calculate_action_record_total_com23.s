; Calculate the COM_23 action-record total.
; COM_23.P [0x92BA,0x92F0); 54 bytes in 2 game images.
; Select the action record from the shared state, call the existing
; record-value helper, and publish the result. Matched action display
; routines use the same record and result fields. Bounds remain unproven.

        org     $00ff92ba

action_selection_state         equ     $00ffc632
action_mode                    equ     $00ffc624
target_record                  equ     $00ffc3c0
acting_record                  equ     $00ffc3ba
action_result                  equ     $00ffc3d0
calculate_record_action_value  equ     $00ff8d84

calculate_action_record_total_com23:
        ; Select the action-record input.
        move.w    action_selection_state.l,d0
        bne.b     calculate_action_record_total_com23_calculate_total
        movea.l   target_record.l,a2
        clr.w     d0
        tst.w     action_mode.l
        beq.b     calculate_action_record_total_com23_use_record_value
        move.b    $40(a2),d0
        bra.b     calculate_action_record_total_com23_calculate_total
calculate_action_record_total_com23_use_record_value:
        move.b    $45(a2),d0
calculate_action_record_total_com23_calculate_total:
        ; Calculate and publish the action total.
        movea.l   acting_record.l,a1
        bsr.w     calculate_record_action_value
        add.w     d1,d0
        move.w    d0,action_result.l
        rts

calculate_action_record_total_com23_end:
        ifne    calculate_action_record_total_com23_end-calculate_action_record_total_com23-$36
        fail    "calculate_action_record_total_com23 size changed"
        endif
