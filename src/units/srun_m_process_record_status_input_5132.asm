; Process input for the overlay-local record status task.
; SRUN_M.PRG [0x5132,0x5184); the matched table initializer supplies
; the record and clears its result word. Input meaning remains unproved.

        org     $00ff5132

end_record_task         equ $00ff52f2

srun_m_process_record_status_input_5132:
        move.b  $ffc3f9.l,d0
        btst    #6,d0
        bne.b   .finish
        btst    #4,d0
        bne.b   .alternate
        move.b  $ffc3fa.l,d0
        btst    #2,d0
        bne.b   .toggle
        btst    #3,d0
        bne.b   .toggle
        rts
.alternate:
        move.w  #2,$ffced4.l
.finish:
        clr.b   $ffc414.l
        bra.w   end_record_task
.toggle:
        eori.w  #1,$ffced4.l
        beq.b   .first_position
        move.w  #$12c,$a(a0)
        rts
.first_position:
        move.w  #$b8,$a(a0)
        rts
