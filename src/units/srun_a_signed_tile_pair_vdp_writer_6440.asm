; Shadowrun Sega CD -- SRUN_A signed tile-pair VDP writer at +0x6440
;
; Canonical [0x6440,0x647E), runtime $00FF6440-$00FF647E. Ghidra records
; one direct incoming call at +0x6412 and a complete 15-instruction body
; ending in RTS. The caller is an unassigned local render block that proceeds
; through the decimal display writer at +0x7DE2 and the tile lookup at +0x7C96.
; This routine selects one of two adjacent word pairs in its local table by
; the sign of D0, then writes the pair to the VDP data port at D5 and D5+$80.
; The local caller and overlay-specific table support inferred game-specific
; ownership; the caller root and tile meanings remain unknown.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files. The VDP control helper
; at +0x4016 is preserved outside this source unit.

        org     $00ff6440

vdp_control_prepare     equ     $00ff4016
vdp_data_port           equ     $00c00000

srun_a_signed_tile_pair_vdp_writer_6440:
        lea.l   $00ff647e,a5
        tst.b   d0
        bpl.s   .positive_selector
        lea.l   $00ff6482,a5
        neg.b   d0

.positive_selector:
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  (a5),vdp_data_port
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  2(a5),vdp_data_port
        andi.w  #$f8ff,sr
        rts
