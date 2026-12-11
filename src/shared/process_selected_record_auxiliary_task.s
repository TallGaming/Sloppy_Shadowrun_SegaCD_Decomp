; Run the selected record auxiliary task and wait for its completion.
; COM_10.P [0x67B0,0x67CA); 26 bytes in 31 overlays.
; The registration path selects a type-3 record before this callback.
; The separately matched helper starts the corresponding record task.

        org     $00ff67b0

start_record_auxiliary_task     equ $00ff67ca
wait_task_tick                  equ $00ff3cea
end_record_task                 equ $00ff3ca8

process_selected_record_auxiliary_task:
        bsr.w   start_record_auxiliary_task
.wait_completion:
        bsr.w   wait_task_tick
        tst.b   $2c(a0)
        beq.b   .finish
        rts
.finish:
        clr.b   $ffc414.l
        bra.w   end_record_task
