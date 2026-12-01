; Shadowrun Sega CD -- SRUN_A byte-indexed VDP tile-pair writer at +0x7E62
;
; Canonical [0x7E62,0x7E9C), runtime $00FF7E62-$00FF7E9C. Four incoming
; references include the matched panel-field renderer at +0x719C, a local
; selection/render block at +0x7C96, and a compact local table loop at
; +0x7E52. The +0x719C/+0x7C96 callers load values through the local table
; at +0x72E6. This routine maps the low byte of D0 to a pair of consecutive
; words beginning at $21E1 + 2*value, writes both to the VDP data port, and
; advances D5 by one row between writes. The local table and display paths
; support inferred game-specific ownership; tile meanings and runtime are
; unobserved. The +0x69D2 caller's containing function root remains unknown.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across 46 hash-verified executable-bearing files. The VDP control helper at
; +0x4016 is preserved outside this source unit.

        org     $00ff7e62

vdp_control_prepare     equ     $00ff4016
vdp_data_port           equ     $00c00000

srun_a_byte_indexed_vdp_tile_pair_writer_7e62:
        andi.w  #$00ff,d0
        lsl.w   #1,d0
        addi.w  #$21e1,d0
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  d0,vdp_data_port
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        addq.w  #1,d0
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  d0,vdp_data_port
        andi.w  #$f8ff,sr
        subi.w  #$007e,d5
        rts

srun_a_byte_indexed_vdp_tile_pair_writer_7e62_end:
        ifne    srun_a_byte_indexed_vdp_tile_pair_writer_7e62_end-$00ff7e9c
        fail    "SRUN_A byte-indexed VDP tile-pair writer size/layout changed"
        endif
