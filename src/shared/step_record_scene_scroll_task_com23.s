; Step the record scene-scroll task for COM_23.
; COM_23.P [0x5CB6,0x5CFE); 72 bytes in 2 game images.
; Save the caller continuation and publish the record motion words used
; by the matched scene-scroll path. The labeled resume entry is stored
; in the task record and has a mapped in-body branch in both copies.
; Task and grid bounds remain unproven.

        org     $00ff5cb6

motion_x                       equ     $00ffc5f8
motion_y                       equ     $00ffc5fa
wait_record_task               equ     $00ff314a
publish_scroll_mode            equ     $00ff3132
update_record_scene_scroll     equ     $00ff41de

step_record_scene_scroll_task_com23:
        ; Save the continuation and prepare the scroll task.
        movem.l   (a7)+,d1
        move.l    d1,$38(a0)
        move.w    d0,$26(a0)
        bsr.w     wait_record_task
step_record_scene_scroll_task_com23_resume_scroll_entry:
        ; Mapped resume entry: publish the record motion state.
        move.w    #$8,d0
        bsr.w     publish_scroll_mode
        move.w    $12(a0),motion_x.l
        move.w    $16(a0),motion_y.l
        bsr.w     update_record_scene_scroll
        bsr.w     wait_record_task
        subq.w    #$1,$26(a0)
        beq.b     step_record_scene_scroll_task_com23_finish_scroll_task
        move.l    #step_record_scene_scroll_task_com23_resume_scroll_entry,$2(a0)
        bra.b     step_record_scene_scroll_task_com23_resume_scroll_entry
step_record_scene_scroll_task_com23_finish_scroll_task:
        ; Restore the saved task continuation.
        move.l    $38(a0),$2(a0)
        rts

step_record_scene_scroll_task_com23_end:
        ifne    step_record_scene_scroll_task_com23_end-step_record_scene_scroll_task_com23-$48
        fail    "step_record_scene_scroll_task_com23 size changed"
        endif
