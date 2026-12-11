; Cycle the scene record panel word while its parent record is active.
; COM_23.P [0x2E54,0x2EA2); 78 bytes in two overlays.
; The adjacent table and display consumer remain outside this unit.

        org     $00ff2e54

scene_panel_words               equ $00ff2ea2
end_record_task                 equ $00ff3108

process_scene_record_panel_task_com23:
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
        move.w  d0,$ffbe0a.l
        move.w  #$ffff,$ffbdac.l
        addq.b  #1,$23(a0)
        rts
