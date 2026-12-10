; Advance a scene record for a counted number of steps. Publish its motion
; words to the same game-state fields used by the matched scene-target
; controller, wait between steps, and restore the previous callback at the
; mapped resume entry.
;
; COM_42.P file+$6128; 72 code bytes.
; Mapped entries and internal branch targets have named labels.
; External helpers and data are not included in this source.

        org     $00ff6128

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_36d6           equ     $00ff36d6
existing_wait_for_timer_or_save_continuation_36ee equ     $00ff36ee
existing_helper_473e           equ     $00ff473e


; Entry.
advance_scene_record_motion_com42:
        movem.l   (a7)+,d1
        move.l    d1,saved_callback(a0)
        move.w    d0,$26(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee

; Resume motion.
advance_scene_record_motion_com42_resume_motion:
        move.w    #$8,d0
        bsr.w     existing_helper_36d6
        move.w    motion_x(a0),$ffc6f8.l
        move.w    motion_y(a0),$ffc6fa.l
        bsr.w     existing_helper_473e
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        subq.w    #$1,$26(a0)
        beq.b     advance_scene_record_motion_com42_restore_task_callback
        move.l    #advance_scene_record_motion_com42_resume_motion,task_callback(a0)
        bra.b     advance_scene_record_motion_com42_resume_motion

; Restore task callback.
advance_scene_record_motion_com42_restore_task_callback:
        move.l    saved_callback(a0),task_callback(a0)
        rts
