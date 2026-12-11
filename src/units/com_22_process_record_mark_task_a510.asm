; Mark eligible game records until the scan reports completion.
; COM_22.P [0xA508,0xA53A), primary callback +0xA510. The matched
; record scan selects the first record with the required fields.
; Event and timer helpers remain outside this source.

        org     $00ffa508

wait_timer              equ $00ff3cd2
wait_task_tick          equ $00ff3cea
mark_next_record        equ $00ffa53a
send_record_action      equ $00ff8f96
end_record_task         equ $00ff3ca8

com_22_process_record_mark_task_repeat_a508:
        bsr.w   wait_timer
        bsr.w   wait_task_tick
com_22_process_record_mark_task_a510:
        bsr.w   mark_next_record
        bcs.b   .finish
        move.b  #$20,d0
        bsr.w   send_record_action
        move.w  #$10,d0
        bra.b   com_22_process_record_mark_task_repeat_a508
.finish:
        move.w  #$3c,d0
        bsr.w   wait_timer
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
