; Prepare action counts from the target record.
; COM_42.P [0x9FC2,0x9FF6); 52 bytes in 6 overlays.
; Use the selector at $FFC724 to choose target-record byte +$40 or
; +$45. Publish the selected byte, zero and their sum at $FFC4DC,
; $FFC4DE and $FFC4DA. The matched action task consumes these counts.
; Record bounds remain unproven.

        org     $00ff9fc2

target_action_record           equ     $00ffc4c0
target_field_selector          equ     $00ffc724
first_action_count             equ     $00ffc4dc
second_action_count            equ     $00ffc4de
total_action_count             equ     $00ffc4da

prepare_target_record_action_counts:
        ; Choose the target-record field.
        clr.w     d0
        movea.l   target_action_record.l,a2
        tst.w     target_field_selector.l
        beq.b     prepare_target_record_action_counts_select_field_45
        move.b    $40(a2),d0
        bra.b     prepare_target_record_action_counts_publish_counts
prepare_target_record_action_counts_select_field_45:
        move.b    $45(a2),d0
prepare_target_record_action_counts_publish_counts:
        ; Publish the selected count and its total.
        move.w    #$0,d1
        move.w    d0,first_action_count.l
        move.w    d1,second_action_count.l
        add.w     d1,d0
        move.w    d0,total_action_count.l
        rts

prepare_target_record_action_counts_end:
        ifne    prepare_target_record_action_counts_end-prepare_target_record_action_counts-$34
        fail    "prepare_target_record_action_counts size changed"
        endif
