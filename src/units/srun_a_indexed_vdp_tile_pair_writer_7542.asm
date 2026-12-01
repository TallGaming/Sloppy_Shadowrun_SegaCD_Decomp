; Shadowrun Sega CD -- SRUN_A indexed VDP tile-pair writer at +0x7542
;
; Canonical [0x7542,0x758C), runtime $00FF7542-$00FF758C. Its sole
; incoming call is at +0x750C in callback block +0x74D8. Local setup at
; +0x748C registers +0x74D8 through preserved helper +0x314E; the callback
; loop supplies destination state and an index into the adjacent table at
; +0x758C. This routine scales the index by four, selects two table words,
; adds $2091 to each and writes them to the VDP data port at D5 and D5+$80.
; It brackets each VDP transfer with the observed SR mask operations and
; calls preserved control helper +0x4016. The local callback/table path
; supports inferred game-specific ownership; table, field and tile meanings
; remain unknown. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files. The table at +0x758C
; and control helper at +0x4016 remain outside this source unit.

        org     $00ff7542

indexed_vdp_table       equ     $00ff758c
vdp_control_prepare     equ     $00ff4016
vdp_data_port           equ     $00c00000

srun_a_indexed_vdp_tile_pair_writer_7542:
        move.w  $002a(a0),d5
        move.w  $0028(a0),d3
        lsl.w   #2,d3
        lea.l   indexed_vdp_table,a3
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  (a3,d3.w),d0
        addi.w  #$2091,d0
        move.w  d0,vdp_data_port
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  $0002(a3,d3.w),d0
        addi.w  #$2091,d0
        move.w  d0,vdp_data_port
        andi.w  #$f8ff,sr
        rts

srun_a_indexed_vdp_tile_pair_writer_7542_end:
        ifne    srun_a_indexed_vdp_tile_pair_writer_7542_end-$00ff758c
        fail    "SRUN_A indexed VDP tile-pair writer size/layout changed"
        endif
