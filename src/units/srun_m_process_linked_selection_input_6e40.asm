; Process input for a linked selection record.
; SRUN_M.PRG [0x6E40,0x6EB0); 112 bytes. The related matched record
; task uses the same input bytes and overlay feedback helper.

        org     $00ff6e40

selection_feedback      equ $00ff6330
end_record_task         equ $00ff52f2

srun_m_process_linked_selection_input_6e40:
        move.b  $ffc3f9.l,d0
        btst    #6,d0
        bne.b   .accept
        btst    #4,d0
        bne.b   .alternate
        move.b  $ffc3fa.l,d0
        btst    #2,d0
        bne.b   .toggle
        btst    #3,d0
        bne.b   .toggle
        rts
.alternate:
        move.w  #3,d0
        bsr.w   selection_feedback
        move.w  #2,$12(a0)
        bra.b   .release
.accept:
        move.w  #2,d0
        bsr.w   selection_feedback
        addq.w  #1,$12(a0)
.release:
        movea.l $30(a0),a1
        move.w  $12(a0),$12(a1)
        bra.w   end_record_task
.toggle:
        move.w  #1,d0
        bsr.w   selection_feedback
        eori.w  #1,$12(a0)
        beq.b   .first_position
        move.w  #$170,$a(a0)
        rts
.first_position:
        move.w  #$130,$a(a0)
        rts
