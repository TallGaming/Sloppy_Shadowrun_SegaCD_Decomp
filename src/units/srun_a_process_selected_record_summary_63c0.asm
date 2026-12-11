; Display fields from the selected record.
; SRUN_A.P [0x63C0,0x6440); 128 bytes. Matched label and selection
; helpers use the same record fields. Display helpers remain separate.

        org     $00ff63c0

send_selection_event    equ $00ff42dc
wait_task_tick          equ $00ff3250
prepare_selection       equ $00ffb936
draw_selection_title    equ $00ff7e56
draw_selection_value    equ $00ff7de2
draw_record_label       equ $00ff7c96
read_record_field       equ $00ff6440
end_record_task         equ $00ff320e

srun_a_process_selected_record_summary_63c0:
        move.w  #$8d24,d0
        bsr.w   send_selection_event
        bsr.w   wait_task_tick
        move.w  $ffcff4.l,d0
        bsr.w   prepare_selection
        move.w  #$c38c,d5
        move.w  #9,d7
        bsr.w   draw_selection_title
        move.w  #$c51e,d5
        clr.l   d0
        move.b  $21ab52.l,d0
        move.w  #2,d4
        bsr.w   draw_selection_value
        move.w  #$c61e,d5
        clr.w   d0
        move.b  $21ab53.l,d0
        bsr.w   draw_record_label
        move.w  #$c71c,d5
        clr.l   d0
        move.b  $21ab56.l,d0
        bsr.w   read_record_field
        move.w  #$c71e,d5
        move.w  #1,d4
        bsr.w   draw_selection_value
        move.w  #$c81e,d5
        clr.w   d0
        move.b  $21ab57.l,d0
        bsr.w   draw_record_label
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
