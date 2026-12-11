; Process the compact selected-record list.
; SRUN_A.P [0x651A,0x65D2); 184 bytes. Matched marker and list
; helpers use the same selection state. Their internals remain separate.

        org     $00ff651a

send_selection_event    equ $00ff42dc
wait_task_tick          equ $00ff3250
prepare_selection_a     equ $00ff7dc2
prepare_selection_b     equ $00ff7d7e
build_selection_list    equ $00ff6680
update_selection_marker equ $00ffa7f2
read_selection_input    equ $00ffa73e
end_record_task         equ $00ff320e

srun_a_process_compact_selection_task_651a:
        move.w  #$22,d0
        bsr.w   send_selection_event
        bsr.w   wait_task_tick
        bsr.w   prepare_selection_a
        bsr.w   prepare_selection_b
        bsr.w   build_selection_list
        move.w  d2,$42(a0)
        move.w  #0,$40(a0)
        bsr.w   update_selection_marker
        move.w  #1,$46(a0)
.read_input:
        bsr.w   read_selection_input
        tst.b   $2d(a0)
        beq.b   .publish_selection
        move.w  #$ffff,$ffced4.l
        clr.b   $ffc414.l
        bra.w   end_record_task
.publish_selection:
        move.w  $40(a0),d0
        lsl.w   #1,d0
        lea     $ffcdea.l,a1
        clr.w   d1
        move.b  (a1,d0.w),d1
        move.w  d1,$ffcff4.l
        clr.b   $ffc414.l
        move.b  #$ff,$ffcfe8.l
.wait_result:
        bsr.w   wait_task_tick
        tst.b   $ffcfe8.l
        beq.b   .finish
        cmpi.b  #1,$ffcfe8.l
        beq.b   .retry
        rts
.retry:
        move.b  #$ff,$ffc414.l
        bsr.w   update_selection_marker
        bra.b   .read_input
.finish:
        move.b  #$ff,$ffc414.l
        move.b  #$ff,$2c(a0)
        move.w  #$23,d0
        bsr.w   send_selection_event
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
