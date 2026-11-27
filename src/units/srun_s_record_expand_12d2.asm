; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S.PRG indexed record expansion
;
; Canonical identity: SRUN_S.PRG [0x12D2, 0x13A6), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $010000
; Runtime range:      $0112D2-$0113A6
; Entry evidence:      the caller at $01165C invokes it.
;
; The routine accepts D0 in [$8000,$9A00) and uses it as an index into the
; 28-byte record table at $54000 (outside the 16 KiB module): it clears bit 15
; and multiplies by 28. It expands 14 16-bit values into two 16-longword
; planes at A3 and A3+$40, then advances A3 by $80. The constants at
; $111A0/$1119E/$111A2 supply four-bit nibbles and $111A4/$111A8 fill the
; plane ends. Values outside the range take the cold path at $1138A, which
; shifts D0 right by eight and calls the 16-byte expander at $0113A6 twice.
; The queue's 184-byte extent stopped at that intra-function branch target;
; the complete routine ends before $0113A6.

        org     $0112d2

record_table            equ     $00054000
record_stride           equ     $1c
tile_expander           equ     $0113a6
palette_a               equ     $000111a0
palette_b               equ     $0001119e
palette_c               equ     $000111a2
plane_fill_a            equ     $000111a4
plane_fill_b            equ     $000111a8
valid_min               equ     $8000
valid_max               equ     $9a00
record_predecrement     equ     $d
bit_predecrement        equ     7

record_expand:
        cmpi.w  #valid_min,d0
        bcs.w   .out_of_range
        cmpi.w  #valid_max,d0
        bcc.w   .out_of_range
        movem.l d1-d2,-(a7)
        andi.l  #$7fff,d0
        mulu.w  #record_stride,d0
        lea.l   (record_table).l,a2
        adda.l  d0,a2
        move.l  (plane_fill_a).l,$40(a3)
        move.l  (plane_fill_a).l,(a3)+
        move.w  #record_predecrement,d7
.record_loop:
        move.b  (a2),d0
        lsl.w   #8,d0
        move.b  $e(a2),d0
        addq.l  #1,a2
        clr.l   d3
        clr.l   d4
        move.b  (palette_a).l,d5
        move.w  #bit_predecrement,d6
.plane_a_bit:
        lsl.l   #4,d3
        lsl.w   #1,d0
        bcs.b   .plane_a_one
        or.b    d5,d3
        move.b  (palette_a).l,d5
        bra.b   .plane_a_next
.plane_a_one:
        move.b  (palette_b).l,d5
        or.b    (palette_c).l,d3
.plane_a_next:
        dbra    d6,.plane_a_bit
        move.w  #bit_predecrement,d6
.plane_b_bit:
        lsl.l   #4,d4
        lsl.w   #1,d0
        bcs.b   .plane_b_one
        or.b    d5,d4
        move.b  (palette_a).l,d5
        bra.b   .plane_b_next
.plane_b_one:
        move.b  (palette_b).l,d5
        or.b    (palette_c).l,d4
.plane_b_next:
        dbra    d6,.plane_b_bit
        move.l  d4,$40(a3)
        move.l  d3,(a3)+
        dbra    d7,.record_loop
        move.l  (plane_fill_b).l,$40(a3)
        move.l  (plane_fill_b).l,(a3)+
        adda.l  #$40,a3
        movem.l (a7)+,d1-d2
        rts

.out_of_range:
        movem.l d1-d2,-(a7)
        movem.l d0,-(a7)
        lsr.w   #8,d0
        bsr.w   tile_expander
        movem.l (a7)+,d0
        bsr.w   tile_expander
        movem.l (a7)+,d1-d2
        rts

record_expand_end:
        ifne    record_expand_end-$0113a6
        fail    "SRUN_S record expansion size/layout changed"
        endif
