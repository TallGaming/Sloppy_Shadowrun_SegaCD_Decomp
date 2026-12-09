; Prepare action counts from the target record and helper.
; COM_42.P [0x9D38,0x9D66); 46 bytes in 6 overlays.
; Add target-record byte +$40 to the existing helper result. Publish
; that value, target-record byte +$6F and their sum at $FFC4DC,
; $FFC4DE and $FFC4DA. The matched action task consumes these counts.
; Record bounds and helper effects remain unproven.

        org     $00ff9d38

target_action_record           equ     $00ffc4c0
first_action_count             equ     $00ffc4dc
second_action_count            equ     $00ffc4de
total_action_count             equ     $00ffc4da
query_target_record_value      equ     $00ff9a3c

prepare_target_record_value_counts:
        ; Combine the target record byte and helper result.
        movea.l   target_action_record.l,a1
        clr.w     d0
        move.b    $40(a1),d0
        bsr.w     query_target_record_value
        add.w     d1,d0
        clr.w     d1
        move.b    $6f(a1),d1
        ; Publish the two counts and their sum.
        move.w    d0,first_action_count.l
        move.w    d1,second_action_count.l
        add.w     d1,d0
        move.w    d0,total_action_count.l
        rts

prepare_target_record_value_counts_end:
        ifne    prepare_target_record_value_counts_end-prepare_target_record_value_counts-$2e
        fail    "prepare_target_record_value_counts size changed"
        endif
