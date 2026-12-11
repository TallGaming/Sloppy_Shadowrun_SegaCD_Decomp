; Advance the indexed record-slot resource task.
; SRUN_M.PRG [0x5C8E,0x5CCA); 60 bytes in two overlays.
; The matched setup stores a resource pointer and its current generation.
; The separate resource update helper remains outside this source.

        org     $00ff5c8e

update_slot_resource            equ $00ff5cca
end_record_task                 equ $00ff52f2

process_record_slot_resource_task_srun_m_x:
        move.w  $12(a0),d0
        movea.l $e(a0),a2
        cmp.w   (a2),d0
        bne.w   end_record_task
        addq.w  #1,$26(a0)
        move.w  $28(a0),d0
        cmp.w   $26(a0),d0
        bcs.w   .update
        rts
.update:
        clr.w   $26(a0)
        bsr.w   update_slot_resource
        subq.w  #1,$2a(a0)
        beq.w   .finish
        rts
.finish:
        movea.l $e(a0),a2
        clr.w   (a2)
        bra.w   end_record_task
