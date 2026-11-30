; Shadowrun Sega CD -- SRUN_A state-gated resource stager at +0x56BE
;
; Canonical [0x56BE,0x5710), runtime $00FF56BE-$00FF5710. Seven local
; callers at +0x5096, +0x5160, +0x522E, +0x5288, +0x52DA, +0x533A and
; +0x5D66 reach this helper from overlay display/state sequences. Selector
; $FFCEAA values zero and values above two request the preserved +0x42DC
; helper with D0=1. Value one uses the pointer table at +0xCE86 and index
; $FFCEAC to write two $00204404-based addresses, separated by $480, into
; the selected record, then calls +0x42DC with D0=2. Value two returns
; directly. The repeated local callsites, private selector and table, and
; resource staging flow support inferred game-specific ownership. Selector
; and record meanings remain unassigned; helper bodies remain outside this
; source. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff56be

display_state_selector  equ     $00ffceaa
display_record_table    equ     $00ffce86
display_record_index    equ     $00ffceac
resource_address_base   equ     $00204404
display_state_helper    equ     $00ff42dc

srun_a_state_gated_resource_stager_56be:
        cmpi.w  #$0001,display_state_selector.l
        beq.s   srun_a_state_gated_resource_stager_one
        cmpi.w  #$0002,display_state_selector.l
        beq.w   srun_a_state_gated_resource_stager_two
        move.w  #$0001,d0
        bra.w   display_state_helper

srun_a_state_gated_resource_stager_one:
        move.w  #$0002,d0
        move.w  d0,d1
        lsl.w   #$02,d1
        movea.l display_record_table.l,a1
        movea.l (a1,d1.w),a3
        move.l  #resource_address_base,d1
        add.w   display_record_index.l,d1
        move.l  d1,$0000(a3)
        addi.l  #$00000480,d1
        move.l  d1,$0c(a3)
        bsr.w   display_state_helper
        rts

srun_a_state_gated_resource_stager_two:
        rts

srun_a_state_gated_resource_stager_56be_end:
        ifne    srun_a_state_gated_resource_stager_56be_end-$00ff5710
        fail    "SRUN_A state-gated resource stager size/layout changed"
        endif
