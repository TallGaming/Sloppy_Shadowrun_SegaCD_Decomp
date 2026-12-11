; Cycle the scene record panel word while its parent record is active.
; SRUN_X.P [0x2162,0x21B0); 78 bytes.
; The adjacent word table and display consumer stay outside this unit.

        org     $00ff2162

scene_panel_words               equ $00ff21b0
end_record_task                 equ $00ff2456

srun_x_process_scene_record_panel_task_2162:
        movea.l $30(a0),a1
        tst.b   $2c(a1)
        beq.b   .tick
        bra.w   end_record_task
.tick:
        subq.b  #1,$22(a0)
        beq.b   .update
        rts
.update:
        move.b  #8,$22(a0)
        lea     scene_panel_words.l,a2
.next_word:
        clr.w   d1
        move.b  $23(a0),d1
        lsl.w   #1,d1
        move.w  (a2,d1.w),d0
        cmpi.w  #$ffff,d0
        bne.b   .publish
        clr.b   $23(a0)
        bra.b   .next_word
.publish:
        move.w  d0,$ffc90a.l
        move.w  #$ffff,$ffc8ac.l
        addq.b  #1,$23(a0)
        rts
