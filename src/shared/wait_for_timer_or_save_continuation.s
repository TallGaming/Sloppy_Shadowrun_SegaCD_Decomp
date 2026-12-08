; Shadowrun Sega CD -- wait for a timer or save its continuation
;
; Canonical spans include SRUN_M.PRG [0x5334,0x534E) and
; SRUN_X.P [0x2498,0x24B2). A0 points to the task record. A zero timer,
; or a decrement to zero, saves the BSR return PC at A0+$02. Otherwise the
; helper discards that PC in D0 and returns directly to the outer caller.

        org     $00ff5334

wait_for_timer_or_save_continuation:
        tst.w   $24(a0)
        beq.w   .save_continuation
        subq.w  #1,$24(a0)
        beq.w   .save_continuation
        move.l  (a7)+,d0
        rts

.save_continuation:
        move.l  (a7)+,$02(a0)
        rts

wait_for_timer_or_save_continuation_end:
        ifne    wait_for_timer_or_save_continuation_end-wait_for_timer_or_save_continuation-$1a
        fail    "timer continuation size changed"
        endif
