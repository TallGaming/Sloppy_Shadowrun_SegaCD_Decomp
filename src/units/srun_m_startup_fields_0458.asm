; Shadowrun (Sega CD, Compile, 1996) -- SRUN_M.PRG startup field initialization
;
; Canonical identity: SRUN_M.PRG [0x0458, 0x04F2), LBA 90
; Runtime range:      $00FF0458-$00FF04F2 (PRG load base $00FF0000)
; Entry evidence:      the startup initializer calls it at $FF0056 and $FF005E.
;
; The block writes character/attribute fields, clears two long counters and a
; word, adjusts flag bytes, initializes timing fields, then tail-jumps to the
; routine at $FF1C7E. The queue's linear 208-byte extent continued past the
; bra.w at $FF04EE into a separate routine at $FF04F2; the reviewed canonical
; extent is 154 bytes. Field and callee meanings remain unverified.

        org     $00ff0458

c3b8_value      equ     $00ffc3b8
c3ba_value      equ     $00ffc3ba
c3bc_value      equ     $00ffc3bc
c3be_value      equ     $00ffc3be
c3c2_value      equ     $00ffc3c2
ceb2_value      equ     $00ffceb2
c49c_value      equ     $00ffc49c
c44c_value      equ     $00ffc44c
c44a_value      equ     $00ffc44a
c3eb_value      equ     $00ffc3eb
c3e1_value      equ     $00ffc3e1
c3e0_value      equ     $00ffc3e0
c354_value      equ     $00ffc354
c356_value      equ     $00ffc356
c358_value      equ     $00ffc358
c352_value      equ     $00ffc352
c422_value      equ     $00ffc422

startup_field_init:
        move.b  #$01,(c3b8_value).l
        move.b  #$0d,(c3ba_value).l
        move.b  #$0f,(c3bc_value).l
        move.l  #$d0d0d0d0,(c3be_value).l
        move.l  #$0d0d0d0d,(c3c2_value).l
        move.w  #$ffff,(ceb2_value).l
        clr.l   (c49c_value).l
        clr.l   (c44c_value).l
        move.w  #$0000,(c44a_value).l
        andi.b  #$fc,(c3eb_value).l
        andi.b  #$bf,(c3e1_value).l
        andi.b  #$ef,(c3e0_value).l
        move.w  #$012c,(c354_value).l
        move.w  #$0000,(c356_value).l
        move.l  #$00090000,(c358_value).l
        bset.b  #$0,(c352_value).l
        move.w  #$ffff,(c422_value).l
        bsr.w   $00ff05f6
        bsr.w   $00ff58d2
        bsr.w   $00ff01fc
        bra.w   $00ff1c7e

startup_field_init_end:
        ifne    startup_field_init_end-$00ff04f2
        fail    "SRUN_M startup field initialization size/layout changed"
        endif
