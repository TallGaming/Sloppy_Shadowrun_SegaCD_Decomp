; Advance the target record action and release its parent.
; COM_23.P [0xA75A,0xA7B6); 92 bytes in two overlays. Matched
; grid paths use the same target identifier and pending word.
; Record fields and helper internals remain separate.

        org     $00ffa75a

check_target_action     equ $00ffa7b6
find_target_record      equ $00ff6df0
update_target_action    equ $00ff5f2c
update_parent_action    equ $00ff5f94
wait_action_timer       equ $00ff3132
wait_task_tick          equ $00ff314a
end_record_task         equ $00ff3108

process_target_record_action_task_com23:
        move.w  #1,$ffc446.l
        bsr.w   check_target_action
        bcs.b   .finish
        clr.w   $ffc446.l
        move.w  $ffc3c4.l,d0
        bsr.w   find_target_record
        movea.l d0,a1
        move.b  $75(a1),d0
        move.b  $76(a1),d1
        move.b  d0,$75(a0)
        move.b  d1,$76(a0)
        bsr.w   update_target_action
        movem.l a0,-(a7)
        movea.l $30(a0),a1
        bsr.w   update_parent_action
        movem.l (a7)+,a0
        move.w  #$3c,d0
        bsr.w   wait_action_timer
        bsr.w   wait_task_tick
.finish:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task
