; Wait for a record state and advance its display sequence.
; COM_30.P [0xA5A8,0xA5FC), primary callback +0xA5AC. The task
; uses the same record state field as matched scene-record callbacks.
; Display tables and helper internals remain separate.

        org     $00ffa5a8

wait_task_tick          equ $00ff3cea
update_record_display   equ $00ff3e3c

com_30_process_record_display_state_repeat_a5a8:
        bsr.w   wait_task_tick
com_30_process_record_display_state_a5ac:
        cmpi.b  #$e,$7c(a0)
        beq.b   .start
        rts
.start:
        clr.b   $7c(a0)
        move.l  #$ffa5fc,$34(a0)
        move.w  #$100,$22(a0)
.wait_first:
        bsr.w   wait_task_tick
        bsr.w   update_record_display
        bcs.b   .wait_flag
        rts
.wait_flag:
        bsr.w   wait_task_tick
        tst.w   $ffcf62.l
        beq.b   .start_second
        rts
.start_second:
        move.l  #$ffa604,$34(a0)
        move.w  #$100,$22(a0)
.wait_second:
        bsr.w   wait_task_tick
        bsr.w   update_record_display
        bcs.b   com_30_process_record_display_state_repeat_a5a8
        rts
