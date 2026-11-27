; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S.PRG SR-mode initialization
;
; Canonical identity: SRUN_S.PRG [0x0166, 0x018C), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $000000 (headerless PRG)
; Runtime range:      $000166-$00018C
; Entry evidence:      the SRUN_S startup caller at $00005E invokes it.
; Mapping evidence:    this headerless PRG accesses the Sub-CPU gate-array
;                      registers $FF8000-$FF81FF and the Sub-CPU Program-RAM
;                      routines at $5F10/$5F22/$5F3A; the main-CPU modules use
;                      $A1200E and a $00FF0000 relocation header. Runtime
;                      execution of SRUN_S has not been separately observed.
;
; The wrapper runs the vector install and clear routine under SR $2200, drops
; to SR $2000, runs two further initializers, then calls the absolute-short
; entry at $005F3A with D0=5 and A0=$00200004. Callee and mode meanings remain
; unverified.

        org     $000166

sr_init:
        move.w  #$2200,sr
        jsr     $000216(pc)
        jsr     $00018c(pc)
        move.w  #$2000,sr
        jsr     $000314(pc)
        jsr     $00029c(pc)
        moveq   #$5,d0
        lea.l   $00200004.l,a0
        jsr     ($005f3a).w
        rts

sr_init_end:
        ifne    sr_init_end-$00018c
        fail    "SRUN_S SR-mode initialization size/layout changed"
        endif
