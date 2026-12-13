; Scene choice 5 waits for the task byte to clear before resuming the record.
; COM_23.P +$4898

        org     $00ff4898

update_choice_timer        equ     $00ff6e3a
wait_task_tick             equ     $00ff314a
continue_record            equ     $00ff47f2

wait_scene_choice_timer_com23:
        bsr.w     update_choice_timer
        bsr.w     wait_task_tick
        tst.b     $2c(a0)
        beq.b     resume_record
        rts

resume_record:
        move.l    #continue_record,$2(a0)
        bra.w     continue_record
