; Advance the indexed record-slot resource task.
; COM_23.P [0x3A5C,0x3A98); 60 bytes in two overlays.
; The matched setup stores a resource pointer and its current generation.
; The separate resource update helper remains outside this source.

        org     $00ff3a5c

update_slot_resource            equ $00ff3a98
end_record_task                 equ $00ff3108

process_record_slot_resource_task_com23:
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
