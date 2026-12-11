; Advance the SRUN_M grid record through its script-selected word data.
; A0 points to the task. The grid-writing helpers remain separate.

        org     $00ff32f2

apply_grid_words        equ $00ff333c
apply_grid_mask         equ $00ff3384
record_active           equ $00ffc414
finish_record_task      equ $00ff52f2

srun_m_process_grid_record_update_32f2:
        subq.b  #1,$22(a0)
        beq.b   .update
        rts
.update:
        movea.l $3c(a0),a2
        movea.l $34(a0),a1
        move.w  $26(a0),d4
        move.w  $28(a0),d5
        bsr.w   apply_grid_words
        move.w  (a1)+,d0
        bmi.b   .finish
        move.b  d0,$22(a0)
        move.l  a1,$34(a0)
        rts
.finish:
        cmpi.w  #$ffff,d0
        beq.b   .done
        movea.l $12(a0),a2
        move.w  $26(a0),d4
        move.w  $28(a0),d5
        bsr.w   apply_grid_mask
.done:
        clr.b   record_active.l
        bra.w   finish_record_task
