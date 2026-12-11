; Complete the linked scene-grid target task.
 ; COM_23.P [0x9ACC,0x9AEA); 30 bytes in two overlays.
 ; Matched scene-grid setup registers this callback and links its parent.
 ; The action helper remains outside this source.

        org     $00ff9acc

run_target_action      equ $00ff9aea
wait_task_tick         equ $00ff314a
end_record_task        equ $00ff3108

process_scene_grid_target_task_com23_9acc:
        bsr.w   run_target_action
        movea.l $30(a0),a1
        clr.b   $2c(a1)
.wait_parent:
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        tst.b   $2d(a1)
        bne.w   end_record_task
        rts
