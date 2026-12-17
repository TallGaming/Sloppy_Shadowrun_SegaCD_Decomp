; Complete the scene task and restore the saved continuation.
; COM_11.P [$8cea,$8d32)  |  72 bytes  |  entry evidence +$8ae8

        org      $00ff8cea

set_delay                      equ     $00ff3cd2
yield_record                   equ     $00ff3cea
advance_motion                 equ     $00ff3d04
tick_frame                     equ     $00ff3e98
position_actor                 equ     $00ff4eac
update_facing                  equ     $00ff4ff4
step_speed                     equ     $00ffcff6

finish_scene_grid_task_com11:
        ; Preserve the active callback before the delay replaces it.
        move.l   $2(a0),$38(a0)
        bsr.w    update_facing
        move.b   $41(a0),d0
        cmp.b    $3f(a0),d0
        beq.b    .begin_step
        move.b   d0,$3f(a0)
        move.w   #$100,$22(a0)

        ; Divide one tile by the step speed to get the tick count.
.begin_step:
        moveq    #$10,d0
        divu.w   step_speed.l,d0
        bsr.w    set_delay
        bsr.w    advance_motion
        bsr.w    tick_frame
        bsr.w    yield_record
        bra.w    .finish_step

.finish_step:
        bsr.w    position_actor
        movea.l  $38(a0),a2
        move.l   a2,$2(a0)
        jmp      (a2)
