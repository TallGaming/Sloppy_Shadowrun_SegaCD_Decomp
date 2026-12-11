; Advance the target record action and release its parent.
 ; COM_42.P [0x9304,0x9350); 76 bytes in three overlays.
 ; Matched grid paths use the same target identifier and pending word.
 ; Record fields and helper internals remain separate.

        org     $00ff9304

check_target_action     equ $00ff9350
find_target_record      equ $00ff724e
update_target_action    equ $00ff639e
wait_action_timer       equ $00ff36d6
wait_task_tick          equ $00ff36ee
end_record_task         equ $00ff36ac

process_target_record_action_task_com42:
        move.w  #1,$ffc546.l
        bsr.w   check_target_action
        bcs.b   .finish
        clr.w   $ffc546.l
        move.w  $ffc4c4.l,d0
        bsr.w   find_target_record
        movea.l d0,a1
        move.b  $75(a1),d0
        move.b  $76(a1),d1
        move.b  d0,$75(a0)
        move.b  d1,$76(a0)
        bsr.w   update_target_action
        move.w  #$3c,d0
        bsr.w   wait_action_timer
        bsr.w   wait_task_tick
.finish:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task
