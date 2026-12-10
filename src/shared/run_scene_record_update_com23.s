; Run the COM_23 scene-record update and action sequence. Four mapped entries
; connect record rank, active-record testing and output steps; waits and
; external dispatch paths remain unchanged.
;
; COM_23.P file+$4748; 212 code bytes.
; Mapped entries and internal branch targets have named labels.
; External helpers and data are not included in this source.

        org     $00ff4748

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_wait_for_timer_or_save_continuation_314a equ     $00ff314a
existing_helper_4860           equ     $00ff4860
existing_update_scene_record_rank_com23_4a04 equ     $00ff4a04
existing_test_maximum_scene_record_com23_4a72 equ     $00ff4a72
existing_prepare_selected_record_grid_com23_5522_5522 equ     $00ff5522
existing_helper_5b1e           equ     $00ff5b1e
existing_helper_5bb4           equ     $00ff5bb4
existing_helper_5ddc           equ     $00ff5ddc
existing_helper_6de4           equ     $00ff6de4


; Entry.
run_scene_record_update_com23:
        cmpi.w    #$1,$ffc46e.l
        bne.b     run_scene_record_update_com23_update_scene_record
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        cmpi.w    #$2,$ffc46e.l
        beq.w     $ff48e2
        tst.w     $ffc46e.l
        beq.b     run_scene_record_update_com23_update_scene_record
        rts

; Update scene record.
run_scene_record_update_com23_update_scene_record:
        bsr.w     existing_update_scene_record_rank_com23_4a04
        tst.b     $ffc3b2.l
        beq.w     $ff4852

; Resume scene record.
run_scene_record_update_com23_resume_scene_record:
        cmpi.w    #$1,$ffc46e.l
        bne.b     run_scene_record_update_com23_test_scene_record
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        cmpi.w    #$2,$ffc46e.l
        beq.w     $ff48e2
        tst.w     $ffc46e.l
        beq.b     run_scene_record_update_com23_test_scene_record
        rts

; Test scene record.
run_scene_record_update_com23_test_scene_record:
        bsr.w     existing_test_maximum_scene_record_com23_4a72
        bcs.w     $ff4840
        move.l    a1,$ffc3b4.l
        bsr.w     existing_helper_6de4
        move.w    d0,$ffc3b8.l

; Update scene outputs.
run_scene_record_update_com23_update_scene_outputs:
        bsr.w     existing_helper_5bb4
        bsr.w     existing_prepare_selected_record_grid_com23_5522_5522
        bsr.w     existing_helper_5ddc
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        clr.w     $ffc446.l
        movea.l   $ffc3b4.l,a1
        move.b    #$1,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3b4.l,a1
        tst.b     $7c(a1)
        beq.b     run_scene_record_update_com23_wait_for_output
        rts

; Wait for output.
run_scene_record_update_com23_wait_for_output:
        bsr.w     existing_helper_5b1e
        bsr.w     existing_wait_for_timer_or_save_continuation_314a

; Continue record action.
run_scene_record_update_com23_continue_record_action:
        movea.l   $ffc3b4.l,a1
        move.b    #$2,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3b4.l,a1
        tst.b     $7c(a1)
        beq.b     run_scene_record_update_com23_finish_scene_action
        rts

; Finish scene action.
run_scene_record_update_com23_finish_scene_action:
        move.w    #$ffff,$ffc746.l
        bra.w     existing_helper_4860
