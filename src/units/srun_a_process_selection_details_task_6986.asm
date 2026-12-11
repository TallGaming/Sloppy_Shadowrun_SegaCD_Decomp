; Display details for the selected record.
; SRUN_A.P [0x6986,0x69E4); 94 bytes. Matched selection paths use
; the same record display helpers. Data tables stay outside this unit.

        org     $00ff6986

send_selection_event    equ $00ff42dc
wait_task_tick          equ $00ff3250
prepare_selection       equ $00ffb900
draw_selection_marker   equ $00ff7e52
draw_selection_value    equ $00ff7de2
draw_selection_label    equ $00ff7e62
end_record_task         equ $00ff320e
selection_label_table   equ $00ff72e6

srun_a_process_selection_details_task_6986:
        move.w  #$8d1c,d0
        bsr.w   send_selection_event
        bsr.w   wait_task_tick
        move.w  $ffcff4.l,d0
        bsr.w   prepare_selection
        move.w  #$c18c,d5
        bsr.w   draw_selection_marker
        move.w  #$c32e,d5
        move.b  $21ab02.l,d0
        andi.l  #$ff,d0
        move.w  #2,d4
        bsr.w   draw_selection_value
        move.w  #$c42e,d5
        clr.w   d0
        move.b  $21ab03.l,d0
        lea     selection_label_table.l,a1
        move.b  (a1,d0.w),d0
        bsr.w   draw_selection_label
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
