; Wait for script-selected input or a record timeout in six COM overlays.
; The mapped script producer reads the timeout from the script stream.
; A0 points to the task record; the result distinguishes both exits.

        org     $00ff1b36

controller_input        equ $00ffb9f9
input_active            equ $00ffba14
selection_result        equ $00ffc71c
finish_record_task      equ $00ff36ac

wait_script_input_or_timeout_com42:
        move.b  controller_input.l,d0
        and.b   $2d(a0),d0
        bne.b   .input_seen
        subq.w  #1,$26(a0)
        beq.b   .timeout
        rts
.input_seen:
        clr.w   selection_result.l
        clr.b   input_active.l
        bra.w   finish_record_task
.timeout:
        move.w  #1,selection_result.l
        clr.b   input_active.l
        bra.w   finish_record_task
