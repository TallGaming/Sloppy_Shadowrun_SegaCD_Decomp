; Process input for the overlay-local selection record.
; SRUN_M.PRG [0x4E36,0x4EF8); 194 bytes. The matched initializer
; supplies record state and the position word at $FFCF4C. Input bounds
; and helper internals remain outside this unit.

        org     $00ff4e36

update_selection_input  equ $00ff4f0a
selection_feedback      equ $00ff6330
prepare_selection_move  equ $00ff4ef8
end_record_task         equ $00ff52f2
selection_position      equ $00ffcf4c

srun_m_process_selection_record_input_4e36:
        bsr.w   update_selection_input
        btst.b  #6,$ffc3f9.l
        bne.b   .finish
        tst.b   $2c(a0)
        beq.b   .read_direction
        rts
.read_direction:
        move.b  $ffc3fa.l,d0
        btst    #0,d0
        bne.b   .move_first
        btst    #1,d0
        bne.b   .move_second
        rts
.finish:
        move.w  #2,d0
        bsr.w   selection_feedback
        clr.b   $ffc414.l
        bra.w   end_record_task
.move_first:
        move.w  #1,d0
        bsr.w   selection_feedback
        bsr.w   prepare_selection_move
        tst.b   $2c(a0)
        bne.b   .toggle_first
        tst.w   selection_position.l
        bne.b   .decrement
        move.w  #3,selection_position.l
.decrement:
        subq.w  #1,selection_position.l
        bra.w   .update_position
.toggle_first:
        eori.w  #2,selection_position.l
        bra.w   .update_position
.move_second:
        move.w  #1,d0
        bsr.w   selection_feedback
        bsr.w   prepare_selection_move
        tst.b   $2c(a0)
        bne.b   .toggle_second
        cmpi.w  #2,selection_position.l
        bne.b   .increment
        clr.w   selection_position.l
        bra.w   .update_position
.increment:
        addq.w  #1,selection_position.l
        bra.w   .update_position
.toggle_second:
        eori.w  #2,selection_position.l
        bra.w   .update_position
.update_position:
        move.w  #$f,d0
        sub.w   selection_position.l,d0
        lsl.w   #1,d0
        move.w  d0,$a(a0)
        rts
