; Call three helpers and resume a saved task continuation.
; COM_10.P [0x5B60,0x5B82); 34 bytes in 30 overlays.
; Selected-record display paths call this routine. The BSR return PC is
; removed from the stack, saved at A0+$38 and published at A0+$02 before
; the final jump. Helper effects and task bounds remain unproven.

        org     $00ff5b60

call_helpers_and_resume_record:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.w  #$1c,d0
        bsr.w   call_helpers_and_resume_record-$2bcc
        bsr.w   call_helpers_and_resume_record-$59a0
        bsr.w   call_helpers_and_resume_record-$1e76
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

call_helpers_and_resume_record_end:
        ifne    call_helpers_and_resume_record_end-call_helpers_and_resume_record-$22
        fail    "call_helpers_and_resume_record size changed"
        endif
