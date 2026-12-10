; Run and resume the scene-record update sequence. The mapped entries use the
; matched scene-value update and active-record lookup, wait for record state
; changes, and return to existing scene dispatch.
;
; COM_42.P file+$4ca8; 180 code bytes.
; Mapped entries and internal branch targets have named labels.
; External helpers and data are not included in this source.

        org     $00ff4ca8

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_wait_for_timer_or_save_continuation_36ee equ     $00ff36ee
existing_helper_4d92           equ     $00ff4d92
existing_update_scene_record_values_com42_4ea0 equ     $00ff4ea0
existing_find_active_scene_record_by_key_4f0e equ     $00ff4f0e
existing_prepare_selected_record_scene_grid_5994 equ     $00ff5994
existing_helper_5f90           equ     $00ff5f90
existing_helper_6026           equ     $00ff6026
existing_helper_624e           equ     $00ff624e
existing_helper_7242           equ     $00ff7242


; Entry.
run_scene_record_update_com42:
        cmpi.w    #$1,$ffc56e.l
        bne.b     run_scene_record_update_com42_update_scene_record
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        tst.w     $ffc56e.l
        beq.b     run_scene_record_update_com42_update_scene_record
        rts

; Update scene record.
run_scene_record_update_com42_update_scene_record:
        bsr.w     existing_update_scene_record_values_com42_4ea0
        tst.b     $ffc4b2.l
        beq.w     $ff4d84

; Resume scene record.
run_scene_record_update_com42_resume_scene_record:
        cmpi.w    #$1,$ffc56e.l
        bne.b     run_scene_record_update_com42_find_scene_record
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        tst.w     $ffc56e.l
        beq.b     run_scene_record_update_com42_find_scene_record
        rts

; Find scene record.
run_scene_record_update_com42_find_scene_record:
        bsr.w     existing_find_active_scene_record_by_key_4f0e
        bcs.w     $ff4d76
        move.l    a1,$ffc4b4.l
        bsr.w     existing_helper_7242
        move.w    d0,$ffc4b8.l
        bsr.w     existing_helper_6026
        bsr.w     existing_prepare_selected_record_scene_grid_5994
        bsr.w     existing_helper_624e
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        clr.w     $ffc546.l
        movea.l   $ffc4b4.l,a1
        move.b    #$1,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4b4.l,a1
        tst.b     $7c(a1)
        beq.b     run_scene_record_update_com42_update_scene_output
        rts

; Update scene output.
run_scene_record_update_com42_update_scene_output:
        bsr.w     existing_helper_5f90
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4b4.l,a1
        move.b    #$2,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4b4.l,a1
        tst.b     $7c(a1)
        beq.b     run_scene_record_update_com42_continue_scene_dispatch
        rts

; Continue scene dispatch.
run_scene_record_update_com42_continue_scene_dispatch:
        bra.w     existing_helper_4d92
