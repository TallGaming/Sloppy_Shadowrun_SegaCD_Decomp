; COM_10.P +$802A | 30 mapped copies.
; Build 112 pairs for the script record effect. Each sample uses a second
; phase displaced by $80. Advance the starting phase for the next tick.

        org     $00ff802a

sample_phase             equ     $00ff35be
phase_pairs              equ     $00ffc49c

fill_script_phase_pairs:
        lea.l   phase_pairs.l,a1
        move.b  $38(a0),d0
        move.w  $3a(a0),d1
        addq.w  #$1,d1
        move.w  #$6f,d3

next_pair:
        bsr.w   sample_phase
        swap    d2
        move.w  d2,(a1)+
        addq.l  #$2,a1
        movem.l d0,-(a7)
        addi.b  #$80,d0
        bsr.w   sample_phase
        swap    d2
        move.w  d2,(a1)+
        addq.l  #$2,a1
        movem.l (a7)+,d0
        add.w   $26(a0),d0
        dbra    d3,next_pair
        move.b  $39(a0),d0
        add.b   d0,$38(a0)
        rts
