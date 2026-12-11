; Run the matched selection-list slot path.
; SRUN_A.P [0x763C,0x765A); 30 bytes. The registered task sends
; its state, waits and calls the matched game selection helper.

        org     $00ff763c

send_selection_event    equ $00ff42dc
wait_task_tick          equ $00ff3250
update_selection_slots  equ $00ff765a
end_record_task         equ $00ff320e

srun_a_process_selection_slots_task_763c:
        move.w  #$2f,d0
        bsr.w   send_selection_event
        bsr.w   wait_task_tick
        bsr.w   update_selection_slots
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
