; Resume a flagged record when its local state flag clears.
; COM_33.P [0xA512,0xA534); the matched setup registers this callback
; and sets the same flag. Helpers and continuation remain separate.

        org     $00ffa512

prepare_record_state    equ $00ff4e54
update_record_state     equ $00ff91f6
record_continuation     equ $00ff8ad2

com_33_process_flagged_record_task_a512:
        tst.b   $ffceb2.l
        beq.b   .resume
        rts
.resume:
        bsr.w   prepare_record_state
        bsr.w   update_record_state
        move.b  #2,$47(a0)
        move.l  #record_continuation,$2(a0)
        rts
