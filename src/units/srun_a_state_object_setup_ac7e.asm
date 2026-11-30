; Shadowrun Sega CD -- SRUN_A.P state-object setup at +0xAC7E
;
; Canonical [0xAC7E,0xACB0), runtime $00FFAC7E-$00FFACB0. The routine asks
; the overlay allocator at +0x314E to create an object using the local update
; entry at +0xACB0. A clear carry continues with initialization; a set carry
; returns without touching the object. On success, the returned record gets
; the current A0 value at offset +$30, then the overlay descriptor at
; +0xAF20 is registered through +0x47BC with selector 1. The routine writes
; $A000 to $FFCEB8 and submits byte value $29 to the local state helper at
; +0x4D22. Direct callers at +0xAABA and +0xAC38 support this overlay-local
; setup path. Object and descriptor meanings are left unnamed; runtime is
; unobserved.
        org     $00ffac7e

state_object_update_entry_acb0 equ $00ffacb0
state_object_allocate_314e    equ $00ff314e
descriptor_register_47bc      equ $00ff47bc
state_event_helper_4d22       equ $00ff4d22

srun_a_state_object_setup_ac7e:
        lea.l   state_object_update_entry_acb0.l,a1
        bsr.w   state_object_allocate_314e
        bcc.b   .allocated
        rts

.allocated:
        move.l  a0,$0030(a1)
        lea.l   $00ffaf20.l,a2
        move.b  #$01,d0
        bsr.w   descriptor_register_47bc
        move.w  #$a000,$00ffceb8.l
        move.b  #$29,d0
        bsr.w   state_event_helper_4d22
        rts

srun_a_state_object_setup_ac7e_end:
        ifne    srun_a_state_object_setup_ac7e_end-$00ffacb0
        fail    "SRUN_A state-object setup size/layout changed"
        endif
