; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S record payload expansion
;
; Canonical identity: SRUN_S.PRG [0x167E, 0x1766), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $010000
; Runtime range:      $01167E-$011766
; Entry evidence:     BSR.W at +0x1590 in the matched status record handler
;                     at +0x153C. That caller supplies each non-marker stream
;                     word in D0 and the output base in A3.
;
; Values in [$8000,$9A00) select 28-byte records at $54000. Fourteen row
; encodings are expanded into two four-bit planes, with the bit stream
; controlling literal nibble values. Other values are split into two byte
; indices and expanded from the local tile table at $5C000. Table layouts and
; visual meaning remain unverified.

        org     $0001167e

record_table_00054000          equ $00054000
tile_table_0005c000            equ $0005c000
record_stride                  equ $1c
record_index_mask              equ $7fff
record_row_last                equ $0d
tile_row_last                  equ $0f
bit_loop_last                  equ 7
output_plane_offset            equ $40
tile_stride_shift              equ 4
high_byte_shift                equ 8

srun_s_record_payload_expand:
        cmpi.w  #$8000,d0
        bcs.w   .tile_fallback
        cmpi.w  #$9a00,d0
        bcc.w   .tile_fallback
        andi.l  #record_index_mask,d0
        mulu.w  #record_stride,d0
        lea.l   (record_table_00054000).l,a2
        adda.l  d0,a2
        move.l  #$00000000,output_plane_offset(a3)
        move.l  #$00000000,(a3)+
        move.w  #record_row_last,d7

.record_row:
        move.b  (a2),d0
        lsl.w   #high_byte_shift,d0
        move.b  $e(a2),d0
        addq.l  #1,a2
        clr.l   d3
        clr.l   d4
        clr.b   d5
        move.w  #bit_loop_last,d6

.plane_a_bit:
        lsl.l   #4,d3
        lsl.w   #1,d0
        bcs.b   .plane_a_one
        or.b    d5,d3
        clr.b   d5
        bra.b   .plane_a_next
.plane_a_one:
        move.b  #$01,d5
        ori.b   #$0f,d3
.plane_a_next:
        dbra    d6,.plane_a_bit

        move.w  #bit_loop_last,d6
.plane_b_bit:
        lsl.l   #4,d4
        lsl.w   #1,d0
        bcs.b   .plane_b_one
        or.b    d5,d4
        clr.b   d5
        bra.b   .plane_b_next
.plane_b_one:
        move.b  #$01,d5
        ori.b   #$0f,d4
.plane_b_next:
        dbra    d6,.plane_b_bit

        move.l  d4,output_plane_offset(a3)
        move.l  d3,(a3)+
        dbra    d7,.record_row

        move.l  #$00000000,output_plane_offset(a3)
        move.l  #$00000000,(a3)+
        adda.l  #output_plane_offset,a3
        rts

.tile_fallback:
        movem.l d0,-(a7)
        lsr.w   #high_byte_shift,d0
        bsr.w   .tile_expand
        movem.l (a7)+,d0

.tile_expand:
        andi.l  #$000000ff,d0
        lsl.l   #tile_stride_shift,d0
        lea.l   (tile_table_0005c000).l,a2
        adda.l  d0,a2
        move.w  #tile_row_last,d7

.tile_row:
        move.b  (a2)+,d0
        clr.l   d3
        clr.b   d5
        move.w  #bit_loop_last,d6

.tile_bit:
        lsl.l   #4,d3
        lsl.b   #1,d0
        bcs.b   .tile_one
        or.b    d5,d3
        clr.b   d5
        bra.b   .tile_next
.tile_one:
        move.b  #$01,d5
        ori.b   #$0f,d3
.tile_next:
        dbra    d6,.tile_bit
        move.l  d3,(a3)+
        dbra    d7,.tile_row
        rts

srun_s_record_payload_expand_end:
        ifne    srun_s_record_payload_expand_end-$00011766
        fail    "SRUN_S record payload expansion size/layout changed"
        endif
