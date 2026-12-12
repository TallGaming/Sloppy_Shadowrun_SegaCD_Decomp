; State 4 saves its caller and updates the target frame between two timed waits.
; COM_23.P +$962C, COM_24.P +$962C

        org     $00ff962c

set_record_mode         equ     $00ff6018
wait_task               equ     $00ff314a
prepare_target          equ     $00ff9efa
start_timer             equ     $00ff3132
refresh_frame           equ     $00ff335a
submit_action           equ     $00ff8856

; The initial store reads a longword at the local label.
play_scene_action_four:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  prepare_frame.l,2(a0)
prepare_frame:
        move.b  #2,$3c(a0)
        bsr.w   set_record_mode
        bsr.w   wait_task
        bsr.w   prepare_target
        move.w  #8,d0
        bsr.w   start_timer
        bsr.w   wait_task
        move.b  $31(a0),d0
        addq.b  #1,d0
        move.b  d0,9(a0)
        bsr.w   refresh_frame
        move.b  #$20,d0
        bsr.w   submit_action
        move.w  #8,d0
        bsr.w   start_timer
        bsr.w   wait_task
        movea.l $38(a0),a2
        move.l  a2,2(a0)
        jmp     (a2)
