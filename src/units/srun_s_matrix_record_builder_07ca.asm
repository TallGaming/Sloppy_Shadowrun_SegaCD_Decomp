; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S matrix record builder
;
; Canonical identity: SRUN_S.PRG [0x07CA, 0x0856), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $010000
; Runtime range:      $0107CA-$010856
; Entry evidence:      direct BSR.W callers at file offsets +0x067E and +0x06C8.
;                      They pass output bases $82000 and $AC000 in A1. The
;                      routine selects one 16-byte parameter row using the
;                      mode word at $10570 and emits records to the supplied
;                      output buffer. The callers then consume those records
;                      while preparing the matching hardware parameter block.
;
; The routine combines two lookup/scaling results with signed matrix terms and
; per-row offsets. It stores two 16-bit transformed values and one 32-bit
; companion value per row. The mathematical coordinate system and record
; semantics are not established; all parameter names below describe observed
; access patterns.

        org     $000107ca

mode_word_00010570             equ $00010570
sample_word_00010572           equ $00010572
scale_word_00010574            equ $00010574
matrix_parameter_table_0001074a equ $0001074a
mode_reader_00010856           equ $00010856
coordinate_scaler_000108a6     equ $000108a6
angle_lookup_000108ba          equ $000108ba
phase_lookup_000108be          equ $000108be
parameter_index_shift          equ 4
output_sample_shift            equ 5
phase_offset                   equ $40

srun_s_matrix_record_builder:
        movem.l a1,-(a7)
        moveq   #0,d0
        move.w  (mode_word_00010570).l,d0
        lsl.w   #parameter_index_shift,d0
        lea.l   (matrix_parameter_table_0001074a).l,a1
        adda.l  d0,a1
        move.w  (sample_word_00010572).l,d0
        andi.w  #$00ff,d0
        move.w  #1,d1
        bsr.w   phase_lookup_000108be
        bsr.w   coordinate_scaler_000108a6
        move.l  d2,d5
        lsl.w   #3,d2
        move.w  d2,d4
        swap    d4
        bsr.w   angle_lookup_000108ba
        bsr.w   coordinate_scaler_000108a6
        move.l  d2,d6
        lsl.w   #3,d2
        move.w  d2,d4

        move.l  d5,d0
        muls.w  $0(a1),d0
        move.l  d6,d1
        muls.w  $2(a1),d1
        sub.l   d0,d1
        add.l   $4(a1),d1
        bsr.w   mode_reader_00010856

        move.l  d6,d0
        muls.w  $0(a1),d0
        move.l  d5,d2
        muls.w  $2(a1),d2
        add.l   d0,d2
        neg.l   d2
        add.l   $8(a1),d2
        move.w  $c(a1),d0
        movem.l (a7)+,a1

.write_sample:
        move.l  d1,d3
        asr.l   #output_sample_shift,d3
        move.w  d3,(a1)+
        move.l  d2,d3
        asr.l   #output_sample_shift,d3
        move.w  d3,(a1)+
        move.l  d4,(a1)+
        sub.l   d6,d1
        add.l   d5,d2
        dbra    d0,.write_sample
        rts

srun_s_matrix_record_builder_end:
        ifne    srun_s_matrix_record_builder_end-$00010856
        fail    "SRUN_S matrix record builder size/layout changed"
        endif
