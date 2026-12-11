; Advance the script-selected record registered by SRUN_A +$5FCE.
; A0 points to the record. The buffer update helper remains separate.

        org     $00ff601a

record_buffer           equ $00ffc49c
record_buffer_next      equ $00ffc49e
record_flags            equ $00ffc3eb
record_cursor           equ $00ffc44c
record_mode             equ $00ffc44a
record_active           equ $00ffc414
update_buffer           equ $00ff607e
wait_record_task        equ $00ff3250
finish_record_task      equ $00ff320e

srun_a_advance_script_record_601a:
        move.w  $28(a0),d0
        subq.w  #4,d0
        bmi.b   .wait_for_buffer
        move.w  d0,$28(a0)
        lea.l   record_buffer.l,a1
        move.w  #1,(a1,d0.w)
        bsr.w   update_buffer
        rts
.wait_for_buffer:
        bsr.w   update_buffer
        cmpi.w  #$140,record_buffer.l
        bcc.b   .finish
        rts
.finish:
        andi.b  #$fc,record_flags.l
        move.w  #$140,record_buffer.l
        clr.w   record_buffer_next.l
        move.l  #0,record_cursor.l
        move.w  #1,record_mode.l
        bsr.w   wait_record_task
        clr.b   record_active.l
        bra.w   finish_record_task
