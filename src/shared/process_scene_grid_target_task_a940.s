; Complete the linked scene-grid target task.
 ; COM_42.P [0xA940,0xA95E); 30 bytes in three overlays.
 ; Matched scene-grid setup registers this callback and links its parent.
 ; The action helper remains outside this source.

        org     $00ffa940

run_target_action      equ $00ffa95e
wait_task_tick         equ $00ff36ee
end_record_task        equ $00ff36ac

process_scene_grid_target_task_a940:
        bsr.w   run_target_action
        movea.l $30(a0),a1
        clr.b   $2c(a1)
.wait_parent:
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        tst.b   $2d(a1)
        bne.w   end_record_task
        rts
