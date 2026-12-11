; Advance the linked record to its display position and finish.
 ; COM_68.P [0xA0E0,0xA144); the linked-record setup supplies the parent.
 ; The display table and helpers remain separate.

        org     $00ffa0e0

step_record_motion      equ $00ff3f38
wait_task_tick          equ $00ff3f1e
update_record_display   equ $00ffa2ea
send_record_action      equ $00ff8fb0
end_record_task         equ $00ff3edc

com_68_process_linked_record_display_task_a0e0:
.move:
        bsr.w   step_record_motion
        bsr.w   update_record_display
        move.w  $e(a0),d0
        cmp.w   $20(a0),d0
        bcc.b   .at_target
        rts
.at_target:
        move.w  #$34,d0
        bsr.w   send_record_action
        move.w  #$100,$22(a0)
        move.l  #$ffa360,$34(a0)
.wait_display:
        bsr.w   wait_task_tick
        bsr.w   update_record_display
        bcs.b   .second_display
        rts
.second_display:
        move.w  #$100,$22(a0)
        move.l  #$ffa3ac,$34(a0)
.wait_second_display:
        bsr.w   wait_task_tick
        bsr.w   update_record_display
        bcs.b   .finish
        rts
.finish:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        ori.b   #8,$ffc3ec.l
        bra.w   end_record_task
