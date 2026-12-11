; Process the selected-record state and report the result.
; SRUN_A.P [0x67A2,0x6818); 118 bytes. Matched selection paths use
; the same marker and input helpers. The table and helpers stay separate.

        org     $00ff67a2

wait_task_tick          equ $00ff3250
prepare_selection       equ $00ffa522
prepare_selection_state equ $00ff6826
send_selection_event    equ $00ff42dc
update_selection_marker equ $00ffa7f2
read_selection_input    equ $00ffa73e
publish_selection       equ $00ff6852
end_record_task         equ $00ff320e
selection_table         equ $00ff6818

srun_a_process_selection_state_task_67a2:
        bsr.w   wait_task_tick
        move.w  $ffbd22.l,d0
        lsl.w   #1,d0
        lea     selection_table.l,a1
        move.w  (a1,d0.w),d2
        bsr.w   prepare_selection
        bsr.w   prepare_selection_state
        move.w  #$8000,d0
        bsr.w   send_selection_event
        bsr.w   update_selection_marker
        move.w  #0,$44(a0)
        move.w  #1,$46(a0)
        bsr.w   wait_task_tick
        bsr.w   read_selection_input
        tst.b   $2d(a0)
        beq.b   .publish
        move.w  #$ffff,$ffced4.l
        bra.w   .finish
.publish:
        clr.w   $ffced4.l
        bsr.w   publish_selection
.finish:
        move.w  #$8100,d0
        bsr.w   send_selection_event
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
