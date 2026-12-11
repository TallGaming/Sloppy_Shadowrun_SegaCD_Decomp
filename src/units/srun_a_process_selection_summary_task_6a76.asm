; Display selected-record summary fields.
; SRUN_A.P [0x6A76,0x6AD2); 92 bytes. The matched slot-table path
; supplies the selected record data. Display helpers remain separate.

        org     $00ff6a76

send_selection_event    equ $00ff42dc
wait_task_tick          equ $00ff3250
prepare_slot_table      equ $00ffb924
draw_selection_marker   equ $00ff7e52
draw_selection_value    equ $00ff7de2
end_record_task         equ $00ff320e

srun_a_process_selection_summary_task_6a76:
        move.w  #$8d20,d0
        bsr.w   send_selection_event
        bsr.w   wait_task_tick
        move.w  $ffcff4.l,d0
        bsr.w   prepare_slot_table
        move.w  #$c18c,d5
        bsr.w   draw_selection_marker
        move.w  #$c32e,d5
        move.b  $21ab66.l,d0
        andi.l  #$ff,d0
        move.w  #2,d4
        bsr.w   draw_selection_value
        move.w  #$c42e,d5
        move.b  $21ab67.l,d0
        andi.l  #$ff,d0
        move.w  #2,d4
        bsr.w   draw_selection_value
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
