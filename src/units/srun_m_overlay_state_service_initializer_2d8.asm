; Shadowrun Sega CD -- SRUN_M.PRG overlay state/service initializer at +0x02D8
;
; Canonical [0x02D8,0x0310), runtime $00FF02D8-$00FF0310. It clears the
; overlay selector at $FFCEAE, calls local clear/setup helpers +0x0310,
; +0x0348 and +0x518A, raises the interrupt mask, writes $FF to $FFC3D2,
; calls local service entries +0x57AA and +0x63EE, restores the SR mask, and
; sets $FFCE6C to $0673. The main overlay path at +0x0220 tests this same
; $FFCE6C value and selects its corresponding reset path. These local state
; and service references support inferred SRUN_M ownership. A bounded CFG
; walk and literal absolute-address scan found no direct incoming reference
; to +0x02D8, so indirect/runtime reachability remains unobserved. Helper
; bodies stay outside this source; service and state meanings are unassigned.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff02d8

overlay_selector_word   equ     $00ffceae
overlay_state_clear     equ     $00ff0310
overlay_state_setup     equ     $00ff0348
overlay_mode_helper     equ     $00ff518a
overlay_interrupt_flag  equ     $00ffc3d2
overlay_service_0       equ     $00ff57aa
overlay_service_1       equ     $00ff63ee
overlay_dispatch_word   equ     $00ffce6c

srun_m_overlay_state_service_initializer_2d8:
        clr.w   overlay_selector_word.l
        bsr.w   overlay_state_clear
        bsr.w   overlay_state_setup
        bsr.w   overlay_mode_helper
        ori.w   #$0700,sr
        move.b  #$ff,overlay_interrupt_flag.l
        jsr     overlay_service_0.l
        jsr     overlay_service_1.l
        andi.w  #$f8ff,sr
        move.w  #$0673,overlay_dispatch_word.l
        rts

srun_m_overlay_state_service_initializer_2d8_end:
        ifne    srun_m_overlay_state_service_initializer_2d8_end-$00ff0310
        fail    "SRUN_M overlay state/service initializer size/layout changed"
        endif
