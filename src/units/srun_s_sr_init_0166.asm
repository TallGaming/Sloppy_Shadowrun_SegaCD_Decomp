; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S.PRG SR-mode initialization
;
; Canonical identity: SRUN_S.PRG [0x0166, 0x018C), LBA 82
; Runtime range:      $00FF0166-$00FF018C (PRG load base $00FF0000)
; Entry evidence:      the SRUN_S startup caller at $FF005E invokes it.
;
; The wrapper runs the vector install and clear routine under SR $2200, drops
; to SR $2000, runs two further initializers, then calls the absolute-short
; entry at $005F3A with D0=5 and A0=$00200004. Callee and mode meanings remain
; unverified.

        org     $00ff0166

sr_init:
        move.w  #$2200,sr
        jsr     $00ff0216(pc)
        jsr     $00ff018c(pc)
        move.w  #$2000,sr
        jsr     $00ff0314(pc)
        jsr     $00ff029c(pc)
        moveq   #$5,d0
        lea.l   $00200004.l,a0
        jsr     ($005f3a).w
        rts

sr_init_end:
        ifne    sr_init_end-$00ff018c
        fail    "SRUN_S SR-mode initialization size/layout changed"
        endif
