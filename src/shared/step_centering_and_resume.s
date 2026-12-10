; Step a task's position and resume its saved continuation.
; COM_10.P [0x4D58,0x4DA0); 72 bytes in 30 overlays.
; Entry +$00 saves the return PC and count. Entry +$10 resumes a prior step.
; The helper effects, task bounds and saved continuation remain unproven.

        org     $00ff4d58

position_x             equ     $0021abd0
position_y             equ     $0021abd2

step_centering_and_resume:
        movem.l (a7)+,d1
        move.l  d1,$38(a0)
        move.w  d0,$26(a0)
        bsr.w   step_centering_and_resume-$106e
        ; Alternate entry +$10: the task record already holds the count.
step_centering_and_resume_step:
        move.w  #8,d0
        bsr.w   step_centering_and_resume-$1086
        move.w  $12(a0),position_x.l
        move.w  $16(a0),position_y.l
        bsr.w   step_centering_and_resume-$122a
        bsr.w   step_centering_and_resume-$106e
        subq.w  #1,$26(a0)
        beq.b   .resume
        move.l  #step_centering_and_resume_step,$02(a0)
        bra.b   step_centering_and_resume_step
.resume:
        move.l  $38(a0),$02(a0)
        rts

step_centering_and_resume_end:
        ifne    step_centering_and_resume_step-step_centering_and_resume-$10
        fail    "centering alternate entry changed"
        endif
        ifne    step_centering_and_resume_end-step_centering_and_resume-$48
        fail    "step_centering_and_resume size changed"
        endif
