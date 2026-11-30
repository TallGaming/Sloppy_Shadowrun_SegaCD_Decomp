; Shadowrun Sega CD -- SRUN_A.P two-row VDP pattern-run writer at +0x73CA
;
; Canonical [0x73CA,0x7400), runtime $00FF73CA-$00FF7400. Ghidra identifies
; a complete 13-instruction body with BSR callers at +0x7366 and +0x7370.
; The local caller reads two byte counts from consecutive A1 fields, then
; advances A1 by $40 and D5 by $100 in its record loop. This helper repeats
; tile word $20D5 at the D5 row address and $20DB at D5+$80, then advances
; D5 by another $80. The local record/render path and overlay-specific tile
; words support inferred game-specific ownership; the caller root and tile
; meanings remain unknown.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff73ca

vdp_control_prepare     equ     $00ff4016
vdp_data_port           equ     $00c00000

srun_a_two_row_vdp_pattern_run_writer_73ca:
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        subq.w  #1,d0
        move.w  d0,d4

.first_row:
        move.w  #$20d5,vdp_data_port
        dbra    d4,.first_row

        addi.w  #$0080,d5
        bsr.w   vdp_control_prepare

.second_row:
        move.w  #$20db,vdp_data_port
        dbra    d0,.second_row

        addi.w  #$0080,d5
        andi.w  #$f8ff,sr
        rts

srun_a_two_row_vdp_pattern_run_writer_73ca_end:
        ifne    srun_a_two_row_vdp_pattern_run_writer_73ca_end-$00ff7400
        fail    "SRUN_A two-row VDP pattern-run writer size/layout changed"
        endif
