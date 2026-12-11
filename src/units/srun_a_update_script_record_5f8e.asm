; Update the script-selected record registered by SRUN_A +$5F56.
; The record counter controls the two update phases and task completion.

        org     $00ff5f8e

record_counter          equ $00ffc49e
record_base             equ $00ffce8e
record_ready            equ $00ffceb0
update_record           equ $00ff460e
wait_record_task        equ $00ff3250
finish_record_task      equ $00ff320e

srun_a_update_script_record_5f8e:
        subq.w  #1,record_counter.l
        subq.w  #1,$26(a0)
        beq.b   .update
        rts
.update:
        movea.l record_base.l,a2
        clr.b   d0
        move.b  #4,d1
        bsr.w   update_record
        move.w  #$64,$26(a0)
        bsr.w   wait_record_task
        subq.w  #1,record_counter.l
        subq.w  #1,$26(a0)
        beq.b   .finish
        rts
.finish:
        clr.b   record_ready.l
        bra.w   finish_record_task
