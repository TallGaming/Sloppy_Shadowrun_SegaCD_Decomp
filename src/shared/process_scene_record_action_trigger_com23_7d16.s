; Trigger the scene-record action when its state is ready.
 ; COM_23.P [0x7D16,0x7D4C); 54 bytes in two overlays. The installed
 ; continuation enters the matched scene-record update path.
 ; Input state and helper internals remain separate.

        org     $00ff7d16

wait_task_tick          equ $00ff314a
scene_update_entry      equ $00ff4744

process_scene_record_action_trigger_com23_7d16:
        bsr.w   wait_task_tick
        cmpi.w  #1,$ffc5b2.l
        bne.b   .done
        move.b  #$ff,$ffb915.l
        clr.w   $ffc46c.l
        move.w  #1,$ffc440.l
        move.l  #scene_update_entry,$2(a0)
        clr.w   $ffc5b2.l
        rts
.done:
        rts
