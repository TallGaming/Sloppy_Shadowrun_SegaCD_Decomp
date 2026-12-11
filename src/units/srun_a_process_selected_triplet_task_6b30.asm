; Run the matched selected-record triplet path for the selected record.
 ; SRUN_A.P [0x6B30,0x6B4E); 30 bytes. The registered
 ; task sends its state, waits and calls the matched game helper.

        org     $00ff6b30

send_selection_event    equ $00ff42dc
wait_task_tick          equ $00ff3250
update_selection        equ $00ff6dd0
end_record_task         equ $00ff320e

srun_a_process_selected_triplet_task_6b30:
        move.w  #$8d1a,d0
        bsr.w   send_selection_event
        bsr.w   wait_task_tick
        bsr.w   update_selection
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
