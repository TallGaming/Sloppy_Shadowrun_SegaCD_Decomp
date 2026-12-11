; Cycle the panel word table while its parent record is active.
; SRUN_A.P [0x2D38,0x2D8C); 84 bytes.
; The adjacent word table remains outside this code unit.

        org     $00ff2d38

panel_words                     equ $00ff2d8c
panel_pending                   equ $00ffc8ac
end_record_task                 equ $00ff320e

srun_a_process_record_panel_task_2d38:
        movea.l $30(a0),a1
        tst.b   $2c(a1)
        beq.b   .tick
        clr.w   $ffcff2.l
        bra.w   end_record_task
.tick:
        subq.b  #1,$22(a0)
        beq.b   .update
        rts
.update:
        move.b  #8,$22(a0)
        lea     panel_words.l,a2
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
        movea.l $34(a0),a1
        move.w  d0,(a1)
        move.w  #$ffff,panel_pending.l
        addq.b  #1,$23(a0)
        rts
