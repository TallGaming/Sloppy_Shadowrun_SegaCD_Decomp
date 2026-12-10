; Advance a record for a counted number of steps. Publish its motion words to
; the game-state fields used by the matched grid-input controller, wait
; between steps, and restore the saved callback.
;
; COM_50.P file+$4da8; 72 code bytes.
; Each mapped entry and internal branch target has a named label.
; External helper bodies and data remain separate.

        org     $00ff4da8

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
existing_helper_3b7e           equ     $00ff3b7e
existing_helper_3d22           equ     $00ff3d22
existing_wait_for_timer_or_save_continuation_3d3a equ     $00ff3d3a


; Entry.
advance_record_motion_com50:
        movem.l   (a7)+,d1
        move.l    d1,saved_callback(a0)
        move.w    d0,$26(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_3d3a

; Resume motion.
advance_record_motion_com50_resume_motion:
        move.w    #$8,d0
        bsr.w     existing_helper_3d22
        move.w    motion_x(a0),$21abd0.l
        move.w    motion_y(a0),$21abd2.l
        bsr.w     existing_helper_3b7e
        bsr.w     existing_wait_for_timer_or_save_continuation_3d3a
        subq.w    #$1,$26(a0)
        beq.b     advance_record_motion_com50_restore_task_callback
        move.l    #advance_record_motion_com50_resume_motion,task_callback(a0)
        bra.b     advance_record_motion_com50_resume_motion

; Restore task callback.
advance_record_motion_com50_restore_task_callback:
        move.l    saved_callback(a0),task_callback(a0)
        rts
