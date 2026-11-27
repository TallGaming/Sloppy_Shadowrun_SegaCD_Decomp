; Shadowrun (Sega CD, Compile, 1996) -- SRUN_M.PRG startup initialization
;
; Canonical identity: SRUN_M.PRG [0x0220, 0x02D8), LBA 90
; Runtime range:      $00FF0220-$00FF02D8 (PRG load base $00FF0000)
; Entry evidence:      the startup root at $FF0030 calls it.
;
; The guard at $FFCE6C selects between the normal initialization and an
; already-initialized path at $FF0278. Both paths finish by storing $0673 in
; the guard and returning. The queue's linear 88-byte extent stopped at the
; first RTS; the beq.w reaches the second path, so the canonical extent is 184
; bytes. Field and callee meanings remain unverified.

        org     $00ff0220

ce6c_value      equ     $00ffce6c
c3d4_value      equ     $00ffc3d4
c3d6_value      equ     $00ffc3d6
ceae_value      equ     $00ffceae
bd00_value      equ     $00ffbd00
cfac_value      equ     $00ffcfac
cffe_value      equ     $00ffcffe
cf96_value      equ     $00ffcf96
c3d2_value      equ     $00ffc3d2

startup_initialize:
        cmpi.w  #$0673,(ce6c_value).l
        beq.w   .already_initialized

        move.w  #$ffff,(c3d4_value).l
        move.w  #$ffff,(c3d6_value).l
        bsr.w   $00ff0310
        jsr     $00ff518a(pc)
        ori.w   #$0700,sr
        jsr     $00ff5796(pc)
        jsr     $00ff581c(pc)
        jsr     $00ff63d0.l
        jsr     $00ff5a48(pc)
        jsr     $00ff0850(pc)
        jsr     $00ff0828(pc)
        andi.w  #$f8ff,sr
        jsr     $00ff5a44(pc)
        bsr.w   $00ff0348
        move.w  #$0673,(ce6c_value).l
        rts

.already_initialized:
        clr.w   (ceae_value).l
        lea.l   (bd00_value).l,a0
        move.w  #$02ff,d0
        moveq   #$0,d1
.clear_bd00:
        move.w  d1,(a0)+
        dbra    d0,.clear_bd00
        bsr.w   $00ff518a
        bsr.w   $00ff0348
        clr.w   (cfac_value).l
        clr.w   (cffe_value).l
        clr.w   (cf96_value).l
        ori.w   #$0700,sr
        move.b  #$ff,(c3d2_value).l
        jsr     $00ff57aa.l
        jsr     $00ff63ee.l
        jsr     $00ff0850(pc)
        jsr     $00ff0828(pc)
        andi.w  #$f8ff,sr
        move.w  #$0673,(ce6c_value).l
        rts

startup_initialize_end:
        ifne    startup_initialize_end-$00ff02d8
        fail    "SRUN_M startup initialization size/layout changed"
        endif
