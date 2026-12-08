; Shadowrun Sega CD -- refresh and resume a record continuation
;
; Canonical spans: SRUN_A.P [0x8CE8,0x8CFE), SRUN_M.PRG [0x7122,0x7138).
; The BSR return PC becomes the continuation in A0+$38. The helper immediately
; after this span runs first; then the saved PC is copied to A0+$02 and A2,
; and control resumes at that PC. The helper is outside the authored span.

        org     $00ff8ce8

refresh_then_resume_continuation:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        bsr.w   refresh_then_resume_continuation+$16
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

refresh_then_resume_continuation_end:
        ifne    refresh_then_resume_continuation_end-refresh_then_resume_continuation-$16
        fail    "refresh continuation size changed"
        endif
