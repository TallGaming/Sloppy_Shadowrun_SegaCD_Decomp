; Run scene record state 4 for the COM_53 layout.
; The caller's return PC is saved in the task record. The task field at +$02
; receives the longword read at the following instruction address. On the
; completion path the saved PC is restored and used for the final jump.
; COM_53.P, COM_54.P, COM_74.P file +$A410; 90 bytes each.

        org     $00ffa410

prepare_record_mode     equ $00ff648a
wait_task_tick          equ $00ff36ee
prepare_scene_action    equ $00ffac8e
signal_scene_event      equ $00ff9656
wait_display_count      equ $00ff36d6
update_record_frame     equ $00ff38fc
check_task_ready        equ $00ff389a

scene_record_state_4_com53:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  scene_record_state_4_com53_resume.l,$02(a0)
scene_record_state_4_com53_resume:
        move.b  #2,$3c(a0)
        bsr.w   prepare_record_mode
        bsr.w   wait_task_tick
        bsr.w   prepare_scene_action
        move.w  #8,d0
        bsr.w   wait_display_count
        bsr.w   wait_task_tick
        move.b  $31(a0),d0
        addq.b  #1,d0
        move.b  d0,$09(a0)
        bsr.w   update_record_frame
        move.b  #$20,d0
        bsr.w   signal_scene_event
        move.w  #8,d0
        bsr.w   wait_display_count
        bsr.w   wait_task_tick
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)
