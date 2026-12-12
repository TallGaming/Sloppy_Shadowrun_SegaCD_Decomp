; COM_10.P +$1E6E | 34 mapped copies.
; The high argument byte selects the bit. The low byte supplies its value.
; Skip the value store for $FF. The alternate entry uses caller tables.

        org     $00ff1e6e

group_index              equ     $00ffbd34
group_flags              equ     $00ffbd86
group_values             equ     $00ffbe26

set_indexed_script_flag:
        lea.l   group_values.l,a1
        lea.l   group_flags.l,a2

set_from_tables:
        move.w  d0,d1
        andi.w  #$ff,d1
        lsr.w   #$8,d0
        move.w  group_index.l,d2
        move.w  d2,d3
        cmpi.w  #$ff,d1
        beq.b   mark_bit
        lsl.w   #$3,d3
        add.w   d3,d0
        move.b  d1,0(a1,d0.w)

mark_bit:
        bset.b  d0,0(a2,d2.w)
        rts
