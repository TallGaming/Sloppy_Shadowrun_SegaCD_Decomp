; Sum three record-helper values and an action adjustment.
; COM_42.P [0x9DFE,0x9E20); 34 bytes in six overlays.
; The mapped action tasks pass the current record in A1 and consume the
; result at $FFC4D0. Helper effects and record bounds remain unproven.

        org     $00ff9dfe

action_adjustment              equ     $00ffc73a
action_result                  equ     $00ffc4d0
query_action_value_a           equ     $00ff99f6
query_action_value_b           equ     $00ff9a0a
query_action_value_c           equ     $00ff9a14

calculate_action_helper_total:
        ; Accumulate the helper results in D2.
        clr.w     d2
        bsr.w     query_action_value_a
        add.w     d1,d2
        bsr.w     query_action_value_b
        add.w     d1,d2
        bsr.w     query_action_value_c
        add.w     d1,d2
        add.w     action_adjustment.l,d2
        move.w    d2,action_result.l
        rts

calculate_action_helper_total_end:
        ifne    calculate_action_helper_total_end-calculate_action_helper_total-$22
        fail    "calculate_action_helper_total size changed"
        endif
