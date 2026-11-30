; Shadowrun Sega CD -- SRUN_A.P input-state tail handler at +0x5BDA
;
; Canonical [0x5BDA,0x5C0C), runtime $00FF5BDA-$00FF5C0C. Several input
; branches in the local status sampler at +0x5B44 tail-branch here after
; computing the next state in D0. This handler preserves that value while
; calling the adjacent +0x5C1C path, stores it in A0+$28, derives an index
; from its low byte and A0+$29, then reads the overlay-local table at +0x5C0C
; into A0+$26. It calls the existing resource selector at +0x5C26 and clears
; the SR carry bit before returning to the sampler's caller. The local input
; tests, selector table and object-state consumers support game-specific
; ownership; the table values and states remain unnamed. Runtime is unobserved.
        org     $00ff5bda

state_asset_index_table equ $00ff5c0c
state_update_path_5c1c  equ $00ff5c1c
state_resource_load_5c26 equ $00ff5c26

srun_a_input_state_tail_handler_5bda:
        movem.l d0,-(sp)
        bsr.w   state_update_path_5c1c
        movem.l (sp)+,d0
        move.w  d0,$0028(a0)
        andi.w  #$00ff,d0
        lsl.w   #1,d0
        add.b   $0029(a0),d0
        add.b   $0028(a0),d0
        clr.w   d1
        move.b  state_asset_index_table(pc,d0.w),d1
        move.w  d1,$0026(a0)
        bsr.w   state_resource_load_5c26
        andi.w  #$fffe,sr
        rts

srun_a_input_state_tail_handler_5bda_end:
        ifne    srun_a_input_state_tail_handler_5bda_end-$00ff5c0c
        fail    "SRUN_A input-state tail handler size/layout changed"
        endif
