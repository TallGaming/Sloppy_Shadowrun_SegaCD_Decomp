; Shadowrun Sega CD -- SRUN_M.PRG sequence callback step at +0x470A
;
; Canonical [0x470A,0x4764), runtime $00FF470A-$00FF4764 (90 bytes).
; The local script body at +0x465C and +0x469E calls this step after setting
; its record cursor at A0+$34 to the local records at +0x4784 and initializing
; the local countdown at A0+$22. This routine captures each BSR continuation
; in A0+$38. Its countdown path returns through the outer scheduler; when the
; current interval expires, it advances the local record cursor, queues two
; resource transfers through preserved helper +0x561A, and resumes the saved
; continuation with an indirect jump. Preserved helper +0x5334 performs the
; surrounding callback tick/yield. Table records and scheduler helpers remain
; outside this enrollment; resource, display, and script meanings are not
; assigned. Runtime behavior is unobserved.
;
; Both aligned BSR call sites are in the same local sequence at +0x465C and
; +0x469E. The complete CFG ends at +0x4764; that following address begins
; adjacent local table/data and is not part of this function.
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff470a

sequence_callback_record_cursor    equ     $34
sequence_callback_resume           equ     $38
sequence_callback_next_source      equ     $3c
sequence_callback_interval         equ     $22
sequence_callback_tick_helper      equ     $00ff5334
sequence_callback_transfer_helper  equ     $00ff561a

srun_m_sequence_callback_step_470a:
        movem.l (a7)+,d0
        move.l  d0,sequence_callback_resume(a0)
        bsr.w   sequence_callback_tick_helper
        subq.w  #1,sequence_callback_interval(a0)
        beq.s   srun_m_sequence_callback_interval_complete
        rts

srun_m_sequence_callback_interval_complete:
        movea.l sequence_callback_record_cursor(a0),a2
        movea.l (a2)+,a1
        move.l  a1,sequence_callback_next_source(a0)
        move.w  (a2)+,sequence_callback_interval(a0)
        move.l  a2,sequence_callback_record_cursor(a0)
        move.w  #$4c60,d0
        move.w  #$0ce0,d1
        bsr.w   sequence_callback_transfer_helper
        bsr.w   sequence_callback_tick_helper
        movea.l sequence_callback_next_source(a0),a1
        adda.l  #$19c0,a1
        move.w  #$6620,d0
        move.w  #$0cf0,d1
        bsr.w   sequence_callback_transfer_helper
        bsr.w   sequence_callback_tick_helper
        movea.l sequence_callback_resume(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

srun_m_sequence_callback_step_470a_end:
        ifne    srun_m_sequence_callback_step_470a_end-$00ff4764
        fail    "SRUN_M sequence callback step size/layout changed"
        endif
