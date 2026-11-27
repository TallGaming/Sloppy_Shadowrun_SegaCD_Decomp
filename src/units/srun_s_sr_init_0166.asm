; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S.PRG SR-mode initialization
;
; Canonical identity: SRUN_S.PRG [0x0166, 0x018C), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $010000
; Runtime range:      $010166-$01018C
; Entry evidence:      the SRUN_S startup caller at $01005E invokes it.
; Mapping evidence:    the exact 16 KiB image is observed at Sub Program-RAM
;                      $010000 and executes there. This headerless PRG also
;                      accesses the Sub-CPU gate-array registers $FF8000-$FF81FF
;                      and routines at $5F10/$5F22/$5F3A; the main-CPU modules
;                      use $A1200E and a $00FF0000 relocation header.
;
; The wrapper runs the vector install and clear routine under SR $2200, drops
; to SR $2000, runs two further initializers, then calls the absolute-short
; entry at $005F3A with D0=5 and A0=$00200004. Callee and mode meanings remain
; unverified.

        org     $010166

sr_init:
        move.w  #$2200,sr
        jsr     $010216(pc)
        jsr     $01018c(pc)
        move.w  #$2000,sr
        jsr     $010314(pc)
        jsr     $01029c(pc)
        moveq   #$5,d0
        lea.l   $00200004.l,a0
        jsr     ($005f3a).w
        rts

sr_init_end:
        ifne    sr_init_end-$01018c
        fail    "SRUN_S SR-mode initialization size/layout changed"
        endif
