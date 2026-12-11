; Process input and a timer for an overlay-local record.
; SRUN_M.PRG [0x4D86,0x4DD6); the matched table initializer supplies
; the record and its countdown fields. Helper internals remain separate.

        org     $00ff4d86

selection_feedback      equ $00ff6330
end_record_task         equ $00ff52f2

srun_m_process_record_value_input_4d86:
        btst.b  #7,$ffc3f9.l
        bne.b   .confirm
        subq.w  #1,$26(a0)
        beq.b   .expired
        subq.b  #1,$22(a0)
        beq.b   .toggle
        rts
.toggle:
        move.b  #8,$22(a0)
        eori.b  #$80,$6(a0)
        rts
.confirm:
        move.w  #2,d0
        bsr.w   selection_feedback
        clr.w   $ffced4.l
        clr.b   $ffc414.l
        bra.w   end_record_task
.expired:
        move.w  #1,$ffced4.l
        clr.b   $ffc414.l
        bra.w   end_record_task
