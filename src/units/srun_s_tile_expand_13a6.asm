; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S.PRG tile expansion
;
; Canonical identity: SRUN_S.PRG [0x13A6, 0x13F0), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $010000
; Runtime range:      $0113A6-$0113F0
; Entry evidence:      the calls at $011394 and $01139C in the matched
;                      record expander at $0112D2 invoke it.
;
; The routine masks D0 to a byte, indexes 16-byte records at $5C000 (outside
; the 16 KiB module), and expands each of 16 source bytes into eight four-bit
; pixels, storing 16 longwords at A3. Each source bit selects a nibble source
; from $111A0 or $1119E/$111A2. The tile format, palette storage and callers'
; meanings remain unverified.

        org     $0113a6

tile_table              equ     $0005c000
tile_stride             equ     $10
palette_a               equ     $000111a0
palette_b               equ     $0001119e
palette_c               equ     $000111a2
byte_predecrement       equ     $f
bit_predecrement        equ     7

tile_expand:
        andi.l  #$ff,d0
        lsl.l   #4,d0
        lea.l   (tile_table).l,a2
        adda.l  d0,a2
        move.w  #byte_predecrement,d7
.byte_loop:
        move.b  (a2)+,d0
        clr.l   d3
        move.b  (palette_a).l,d5
        move.w  #bit_predecrement,d6
.bit_loop:
        lsl.l   #4,d3
        lsl.b   #1,d0
        bcs.b   .one_nibble
        or.b    d5,d3
        move.b  (palette_a).l,d5
        bra.b   .next_nibble
.one_nibble:
        move.b  (palette_b).l,d5
        or.b    (palette_c).l,d3
.next_nibble:
        dbra    d6,.bit_loop
        move.l  d3,(a3)+
        dbra    d7,.byte_loop
        rts

tile_expand_end:
        ifne    tile_expand_end-$0113f0
        fail    "SRUN_S tile expansion size/layout changed"
        endif
