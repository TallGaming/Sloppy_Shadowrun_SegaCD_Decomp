; Shadowrun Sega CD -- SRUN_A.P input-state sampler at +0x5B44
;
; Canonical [0x5B44,0x5BDA), 150 bytes / 43 M68000 instructions.
; Test input bits in priority order 6, 2, 3, 0, 1. Bit 6 returns C set;
; no selected bit or a rejected state change returns C clear. Other paths
; adjust one byte of the packed state word at A0+$28 and tail-branch to
; the already matched +0x5BDA updater, which stores D0 and clears C.
; Bounds and exceptional packed states are retained exactly; the bytes'
; game/UI meanings are not assigned here.
;
; Sole BSR +0x5A54 belongs to Ghidra entry +0x5966. Its immediate BCS at
; +0x5A58 follows the carry result to a consumer of A0+$26; the matched
; tail updater derives that field from the overlay-local +0x5C0C table
; and calls matched resource selector +0x5C26. This local input/state/table
; path supports inferred game-specific ownership. Later review confirmed
; +0x5966 in dispatch-table slot +0x4F86, consumed at +0x1F8C. Higher-level
; reachability, field/input semantics and runtime behavior remain unknown.
;
; The four external BRA.W transfers end this unit at the separately matched
; +0x5BDA entry. Explicit branch widths retain the canonical instruction
; choices. Bytes and the complete aligned signature each occur once across
; 46 inventory-hash-verified executables. Existing helper bodies are preserved.

        org     $00ff5b44

sampled_input           equ     $00ffc3f9
packed_state_offset     equ     $0028
state_low_byte_offset   equ     $0029
existing_state_update   equ     $00ff5bda

srun_a_input_state_sampler_5b44:
        move.b  sampled_input.l,d0
        btst    #6,d0
        bne.b   srun_a_input_state_sampler_carry_set
        btst    #2,d0
        bne.b   srun_a_input_state_sampler_decrement_high
        btst    #3,d0
        bne.b   srun_a_input_state_sampler_increment_high
        btst    #0,d0
        bne.b   srun_a_input_state_sampler_decrement_low
        btst    #1,d0
        bne.b   srun_a_input_state_sampler_increment_low
        andi.w  #$fffe,sr
        rts

srun_a_input_state_sampler_carry_set:
        ori.w   #1,sr
        rts

srun_a_input_state_sampler_decrement_high:
        move.b  packed_state_offset(a0),d0
        beq.w   srun_a_input_state_sampler_unchanged
        move.w  packed_state_offset(a0),d0
        cmpi.w  #$0104,d0
        beq.w   srun_a_input_state_sampler_unchanged
        subi.w  #$0100,d0
        bra.w   existing_state_update

srun_a_input_state_sampler_increment_high:
        move.b  packed_state_offset(a0),d0
        cmpi.b  #2,d0
        bcc.w   srun_a_input_state_sampler_unchanged
        move.w  packed_state_offset(a0),d0
        addi.w  #$0100,d0
        bra.w   existing_state_update

srun_a_input_state_sampler_decrement_low:
        move.b  state_low_byte_offset(a0),d0
        beq.w   srun_a_input_state_sampler_unchanged
        move.w  packed_state_offset(a0),d0
        subq.w  #1,d0
        bra.w   existing_state_update

srun_a_input_state_sampler_increment_low:
        move.b  state_low_byte_offset(a0),d0
        cmpi.b  #4,d0
        bcc.b   srun_a_input_state_sampler_unchanged
        move.w  packed_state_offset(a0),d0
        cmpi.w  #$0003,d0
        beq.b   srun_a_input_state_sampler_unchanged
        addq.w  #1,d0
        bra.w   existing_state_update

srun_a_input_state_sampler_unchanged:
        andi.w  #$fffe,sr
        rts

srun_a_input_state_sampler_5b44_end:
        ifne    srun_a_input_state_sampler_5b44_end-$00ff5bda
        fail    "SRUN_A input-state sampler size/layout changed"
        endif
