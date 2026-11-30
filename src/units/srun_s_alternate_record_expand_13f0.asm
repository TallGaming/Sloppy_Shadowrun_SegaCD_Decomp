; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S alternate record expansion
;
; Canonical identity: SRUN_S.PRG [0x13F0, 0x14D0), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $010000
; Runtime range:      $0113F0-$0114D0
; Entry evidence:     a complete distinct CFG follows the RTS at +0x13EE and
;                     ends at +0x14D0. No local direct caller or validated
;                     absolute-pointer-table entry was found. Local ownership
;                     evidence is the mode-specific companion path: this
;                     routine indexes the SRUN_S record table at $54000, uses
;                     its alternate palette byte at $141A2, and falls back to
;                     the adjacent local tile expander at +0x14D0.
;
; For D0 in [$8000,$9A00), the routine selects a 28-byte record, expands its
; 14 row bytes into two four-bit planes, and advances A3 by $80. It writes
; distinct literal fill patterns around the output and toggles a byte mask
; between bits. Out-of-range values are split into two byte indices and passed
; to the adjacent tile expander. The visual effect, caller and runtime use are
; not established.

        org     $000113f0

record_table_00054000          equ $00054000
alternate_palette_000141a2     equ $000141a2
alternate_tile_expand_000114d0 equ $000114d0
record_stride                  equ $1c
record_last_row                equ $0d
bit_loop_last                  equ 7
record_index_mask              equ $7fff
out_of_range_byte_shift        equ 8
output_plane_offset            equ $40
output_advance                 equ $40

srun_s_alternate_record_expand:
        cmpi.w  #$8000,d0
        bcs.w   .out_of_range
        cmpi.w  #$9a00,d0
        bcc.w   .out_of_range
        movem.l d1-d2,-(a7)
        andi.l  #record_index_mask,d0
        mulu.w  #record_stride,d0
        lea.l   (record_table_00054000).l,a2
        adda.l  d0,a2
        move.l  #$80808080,output_plane_offset(a3)
        move.l  #$80808080,(a3)+
        move.b  #$00,d2
        move.b  d2,d1
        move.w  #record_last_row,d7

.record_row:
        move.b  (a2),d0
        lsl.w   #8,d0
        move.b  $e(a2),d0
        addq.l  #1,a2
        clr.l   d3
        clr.l   d4
        move.b  d1,d5
        move.w  #bit_loop_last,d6

.plane_a_bit:
        lsl.l   #4,d3
        lsl.w   #1,d0
        bcs.b   .plane_a_one
        or.b    d5,d3
        eori.b  #8,d1
        move.b  d1,d5
        bra.b   .plane_a_next
.plane_a_one:
        move.b  #$01,d5
        or.b    (alternate_palette_000141a2).l,d3
        eori.b  #8,d1
.plane_a_next:
        dbra    d6,.plane_a_bit

        move.w  #bit_loop_last,d6
.plane_b_bit:
        lsl.l   #4,d4
        lsl.w   #1,d0
        bcs.b   .plane_b_one
        or.b    d5,d4
        eori.b  #8,d1
        move.b  d1,d5
        bra.b   .plane_b_next
.plane_b_one:
        move.b  #$01,d5
        or.b    (alternate_palette_000141a2).l,d4
        eori.b  #8,d1
.plane_b_next:
        dbra    d6,.plane_b_bit

        move.l  d4,output_plane_offset(a3)
        move.l  d3,(a3)+
        eori.b  #8,d2
        move.b  d2,d1
        dbra    d7,.record_row

        move.l  #$08080808,output_plane_offset(a3)
        move.l  #$08080808,(a3)+
        adda.l  #output_advance,a3
        movem.l (a7)+,d1-d2
        rts

.out_of_range:
        movem.l d1-d2,-(a7)
        movem.l d0,-(a7)
        lsr.w   #out_of_range_byte_shift,d0
        bsr.w   alternate_tile_expand_000114d0
        movem.l (a7)+,d0
        bsr.w   alternate_tile_expand_000114d0
        movem.l (a7)+,d1-d2
        rts

srun_s_alternate_record_expand_end:
        ifne    srun_s_alternate_record_expand_end-$000114d0
        fail    "SRUN_S alternate record expansion size/layout changed"
        endif
