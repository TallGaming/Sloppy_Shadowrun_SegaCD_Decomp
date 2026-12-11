; Advance the selected-value display task and update its result list.
; COM_50.P [0x5582,0x5646), primary callback +0x558C.
; The earlier internal block is reached by the task loop. The table
; remains outside this source. List and random-number bounds are
; inherited from the existing setup and remain unproved.

        org     $00ff5582

wait_task_tick                  equ $00ff3d3a
advance_selected_value_frames   equ $00ff564c
step_value_frames_with_delay    equ $00ff568a
random_value                    equ $00ff325c
count_selected_record_values    equ $00ff57a4
end_record_task                 equ $00ff3cf8
selected_count                  equ $0021abfa
selected_result_list            equ $0021a800
selected_threshold              equ $0021abf1
button_edges                    equ $00ffc3f9
value_step_table                equ $00ff5646

; Internal branch target before the registered callback.
com_50_process_selected_value_display_task_558c_repeat:
        move.w  #$201,$22(a0)
        bsr.w   wait_task_tick

com_50_process_selected_value_display_task_558c:
        bsr.w   advance_selected_value_frames
        move.b  button_edges.l,d0
        btst    #6,d0
        bne.b   .begin_wait
        rts
.begin_wait:
        move.w  selected_count.l,$26(a0)
.wait_frames:
        bsr.w   wait_task_tick
        bsr.w   step_value_frames_with_delay
        tst.w   $26(a0)
        beq.b   .update_list
        rts

; Walk the selected values and update each corresponding result byte.
.update_list:
        move.w  selected_count.l,d4
        subq.w  #1,d4
        lea     value_step_table.l,a3
        lea     selected_result_list.l,a4
        movea.l a0,a2
        adda.l  #$48,a2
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
        cmp.b   selected_threshold.l,d2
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

; Repeat while a selected value remains active.
        move.w  selected_count.l,d4
        subq.w  #1,d4
        movea.l a0,a2
        adda.l  #$48,a2
.check_value:
        cmpi.w  #$ffff,(a2)+
        bne.b   .repeat
        dbra    d4,.check_value
        bra.b   .finish
.repeat:
        bra.w   com_50_process_selected_value_display_task_558c_repeat
.finish:
        bsr.w   count_selected_record_values
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task
