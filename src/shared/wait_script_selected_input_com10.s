 ; Wait for a script-selected controller input and end the record task.
 ; COM_10.P [0x1820,0x183A); identical in 30 callback copies.
 ; The mapped script opcode producer stores the input mask in record word $2C.

        org     $00ff1820

controller_input        equ $00ffc3f9
input_active            equ $00ffc414
finish_record_task      equ $00ff3ca8

wait_script_selected_input_com10:
        move.b  controller_input.l,d0
        and.b   $2d(a0),d0
        bne.w   .input_seen
        rts
.input_seen:
        clr.b   input_active.l
        bra.w   finish_record_task
