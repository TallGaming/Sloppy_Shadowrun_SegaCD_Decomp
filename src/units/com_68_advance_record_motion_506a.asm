; Advance a record for a counted number of steps in COM_68. Publish its motion
; words to the established grid-input state, wait between steps, and restore
; the saved callback.
;
; COM_68.P file+$506a; 72 code bytes.
; Each mapped entry and internal branch target has a named label.
; External helper bodies and data remain separate.

        org     $00ff506a

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
existing_helper_3d62           equ     $00ff3d62
existing_helper_3f06           equ     $00ff3f06
existing_wait_for_timer_or_save_continuation_3f1e equ     $00ff3f1e


; Entry.
advance_record_motion_com68:
        movem.l   (a7)+,d1
        move.l    d1,saved_callback(a0)
        move.w    d0,$26(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e

; Resume motion.
advance_record_motion_com68_resume_motion:
        move.w    #$8,d0
        bsr.w     existing_helper_3f06
        move.w    motion_x(a0),$21abd0.l
        move.w    motion_y(a0),$21abd2.l
        bsr.w     existing_helper_3d62
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e
        subq.w    #$1,$26(a0)
        beq.b     advance_record_motion_com68_restore_task_callback
        move.l    #advance_record_motion_com68_resume_motion,task_callback(a0)
        bra.b     advance_record_motion_com68_resume_motion

; Restore task callback.
advance_record_motion_com68_restore_task_callback:
        move.l    saved_callback(a0),task_callback(a0)
        rts
