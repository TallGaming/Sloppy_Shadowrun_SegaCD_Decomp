 ; Wait for the script input state to clear and end the record task.
 ; COM_10.P [0x18C6,0x18E0); identical in 30 callback copies.
 ; The mapped script opcode producer rewinds the cursor and sets the wait state.

        org     $00ff18c6

input_busy              equ $00ffc3f8
input_active            equ $00ffc414
script_wait_state       equ $00ffce74
finish_record_task      equ $00ff3ca8

wait_script_input_idle_com10:
        tst.b   input_busy.l
        beq.b   .input_idle
        rts
.input_idle:
        clr.b   input_active.l
        clr.w   script_wait_state.l
        bra.w   finish_record_task
