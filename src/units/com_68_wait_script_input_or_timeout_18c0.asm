 ; Wait for script-selected input or a record timeout.
 ; COM_68.P [0x18C0,0x18F6); overlay-local callback.
 ; Its mapped script producer reads the timeout from the game stream.
 ; Matched option-panel code uses the same input and result fields.

        org     $00ff18c0

controller_input        equ $00ffc3f9
input_active            equ $00ffc414
selection_result        equ $00ffced8
finish_record_task      equ $00ff3edc

com_68_wait_script_input_or_timeout_18c0:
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
