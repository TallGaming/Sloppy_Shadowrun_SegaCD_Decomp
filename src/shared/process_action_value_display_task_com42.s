; Advance the selected action-value display in COM_42-style overlays.
; COM_42.P [0x69E2,0x6AD0), callback +0x69EC; six overlays.
; The entry before the callback is an internal loop target. The existing
; action setup supplies the value count, result list, and threshold.

        org     $00ff69e2

wait_task_tick                  equ $00ff36ee
advance_action_value_frames     equ $00ff6ad6
step_action_value_frames        equ $00ff6b14
random_value                    equ $00ff3f22
end_record_task                 equ $00ff36ac
value_count                     equ $00ffc4da
result_list                     equ $00ffc456
result_threshold                equ $00ffc4d1
result_count                    equ $00ffc4d2
button_edges                    equ $00ffb9f9
value_step_table                equ $00ff6ad0

repeat_action_value_frames:
        move.w  #$201,$22(a0)
        bsr.w   wait_task_tick

process_action_value_display_task_com42:
        bsr.w   advance_action_value_frames
        move.b  button_edges.l,d0
        btst    #6,d0
        bne.b   .begin_wait
        rts
.begin_wait:
        move.w  value_count.l,$26(a0)
.wait_frames:
        bsr.w   wait_task_tick
        bsr.w   step_action_value_frames
        tst.w   $26(a0)
        beq.b   .update_list
        rts
.update_list:
        move.w  value_count.l,d4
        subq.w  #1,d4
        lea     value_step_table.l,a3
        lea     result_list.l,a4
        movea.l a0,a2
        adda.l  #$40,a2
.next_value:
        clr.w   d0
        move.b  (a2)+,d0
        move.b  (a2)+,d1
        cmpi.b  #$ff,d0
        beq.b   .skip_result
        lsr.w   #2,d0
        move.b  (a3,d0.w),d1
        add.b   d1,(a4)+
        cmpi.b  #6,d1
        bne.b   .mark_done
        move.b  -$1(a4),d2
        cmp.b   result_threshold.l,d2
        bcc.b   .mark_done
        bsr.w   random_value
        andi.b  #7,d0
        addq.b  #1,d0
        move.b  d0,-$1(a2)
        bra.b   .next_loop
.skip_result:
        addq.l  #1,a4
        bra.b   .next_loop
.mark_done:
        move.w  #$ffff,-$2(a2)
.next_loop:
        dbra    d4,.next_value

; Repeat while any selected entry remains active.
        move.w  value_count.l,d4
        subq.w  #1,d4
        movea.l a0,a2
        adda.l  #$40,a2
.check_value:
        cmpi.w  #$ffff,(a2)+
        bne.b   .repeat
        dbra    d4,.check_value
        bra.b   .count_results
.repeat:
        bra.w   repeat_action_value_frames

; Count result bytes that meet the existing threshold.
.count_results:
        clr.w   d2
        move.w  value_count.l,d4
        subq.w  #1,d4
        lea     result_list.l,a2
        move.b  result_threshold.l,d1
.count_next:
        move.b  (a2)+,d0
        cmpi.b  #1,d0
        beq.b   .count_skip
        cmp.b   d1,d0
        bcs.b   .count_skip
        addq.w  #1,d2
.count_skip:
        dbra    d4,.count_next
        move.w  d2,result_count.l
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task
