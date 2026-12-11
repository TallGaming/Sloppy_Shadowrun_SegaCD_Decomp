; Wait for the script-selected controller input in six COM overlays.
; The mapped script producer registers this task and supplies its mask.
; A0 points to the record; the task ends when a selected input is set.

        org     $00ff1ae6

controller_input        equ $00ffb9f9
input_active            equ $00ffba14
finish_record_task      equ $00ff36ac

wait_script_selected_input_com42:
        move.b  controller_input.l,d0
        and.b   $2d(a0),d0
        bne.w   .input_seen
        rts
.input_seen:
        clr.b   input_active.l
        bra.w   finish_record_task
