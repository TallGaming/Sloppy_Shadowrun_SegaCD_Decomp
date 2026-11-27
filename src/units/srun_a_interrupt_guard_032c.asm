; Shadowrun (Sega CD, Compile, 1996) -- SRUN_A.P interrupt guard
;
; Canonical identity: SRUN_A.P [0x032C, 0x034A), LBA 3682
; Runtime range:      $00FF032C-$00FF034A (overlay load base $00FF0000)
; Entry evidence:      accepted controller pilot BSR.W at file offset $0030.
;
; This bounded routine raises the processor interrupt mask, marks one overlay
; byte, invokes two internal overlay services, clears the interrupt-mask bits
; to level zero, and returns.  The service and byte meanings are unverified.

        org     $00ff032c

interrupt_guard_flag    equ     $00ffc3d2
routine_ff4de0          equ     $00ff4de0
routine_ff419c          equ     $00ff419c

interrupt_guard:
        ori.w   #$0700,sr
        move.b  #$ff,(interrupt_guard_flag).l
        jsr     routine_ff4de0
        jsr     routine_ff419c
        andi.w  #$f8ff,sr
        rts

interrupt_guard_end:
        ifne    interrupt_guard_end-$00ff034a
        fail    "SRUN_A interrupt guard size/layout changed"
        endif
