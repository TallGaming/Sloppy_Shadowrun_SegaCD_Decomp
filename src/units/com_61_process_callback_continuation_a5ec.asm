; Wait for the record state change and install its continuation.
; COM_61.P [0xA5EC,0xA61E); the matched setup links this callback
; to the record and its payload. Helpers and continuation remain separate.

        org     $00ffa5ec

wait_task_tick          equ $00ff3cea
update_record_state     equ $00ffb64c
record_continuation     equ $00ffb3e8

com_61_process_callback_continuation_a5ec:
        tst.b   $ffceb0.l
        beq.b   .wait
        rts
.wait:
        bsr.w   wait_task_tick
        tst.b   $ffceb0.l
        bne.b   .resume
        rts
.resume:
        clr.w   d0
        move.b  $4e(a0),d0
        bsr.w   update_record_state
        addq.b  #1,$ffceb1.l
        move.l  #record_continuation,$2(a0)
        rts
