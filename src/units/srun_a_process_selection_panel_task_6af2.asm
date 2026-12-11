; Run the matched selection-panel state path for the selected record.
 ; SRUN_A.P [0x6AF2,0x6B10); 30 bytes. The registered
 ; task sends its state, waits and calls the matched game helper.

        org     $00ff6af2

send_selection_event    equ $00ff42dc
wait_task_tick          equ $00ff3250
update_selection        equ $00ff70b8
end_record_task         equ $00ff320e

srun_a_process_selection_panel_task_6af2:
        move.w  #$8d1a,d0
        bsr.w   send_selection_event
        bsr.w   wait_task_tick
        bsr.w   update_selection
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
