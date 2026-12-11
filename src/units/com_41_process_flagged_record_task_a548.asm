; Resume a flagged record when its local state flag clears.
; COM_41.P [0xA548,0xA562); the matched setup registers this callback
; and sets the same flag. The continuation remains separate.

        org     $00ffa548

record_continuation     equ $00ff8ad2

com_41_process_flagged_record_task_a548:
        tst.b   $ffceb1.l
        beq.b   .resume
        rts
.resume:
        move.b  #3,$40(a0)
        move.l  #record_continuation,$2(a0)
        rts
