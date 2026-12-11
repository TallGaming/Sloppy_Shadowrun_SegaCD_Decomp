; Cycle the panel word table while its parent record is active.
; SRUN_M.PRG [0x30A6,0x30FA); 84 bytes.
; The adjacent word table remains outside this code unit.

        org     $00ff30a6

panel_words                     equ $00ff30fa
panel_pending                   equ $00ffc8ac
end_record_task                 equ $00ff52f2

srun_m_process_record_panel_task_30a6:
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
