 ; Restore a script cursor when the input bit is set.
 ; SRUN_A.P [0x60BC,0x60D4). The matched script-table handler
 ; installs the callback and supplies the cursor at record offset $3C.

        org     $00ff60bc

controller_input        equ $00ffc3f9
script_cursor           equ $00ffc40c
finish_record_task      equ $00ff320e

srun_a_restore_script_cursor_on_input_60bc:
        btst    #7,controller_input.l
        bne.b   .restore
        rts
.restore:
        move.l  $3c(a0),script_cursor.l
        bra.w   finish_record_task
